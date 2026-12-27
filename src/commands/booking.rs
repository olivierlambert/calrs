use crate::web::host_alerts;
use anyhow::{bail, Result};
use chrono::{Datelike, Duration, NaiveDate, NaiveDateTime, NaiveTime, Utc};
use chrono_tz::Tz;
use clap::Subcommand;
use colored::Colorize;
use sqlx::SqlitePool;
use tabled::{Table, Tabled};
use uuid::Uuid;

use std::io::{self, Write};

use crate::utils::{convert_event_to_tz, parse_ical_datetime, prompt};

#[derive(Debug, Subcommand)]
pub enum BookingCommands {
    /// Book a slot on an event type
    Create {
        /// Event type slug
        slug: String,
        /// Date (YYYY-MM-DD)
        #[arg(long)]
        date: Option<String>,
        /// Start time (HH:MM)
        #[arg(long)]
        time: Option<String>,
        /// Guest name
        #[arg(long)]
        name: Option<String>,
        /// Guest email
        #[arg(long)]
        email: Option<String>,
        /// Guest timezone
        #[arg(long, default_value = "UTC")]
        timezone: String,
        /// Notes
        #[arg(long)]
        notes: Option<String>,
    },
    /// List bookings
    List {
        /// Show only upcoming bookings
        #[arg(long)]
        upcoming: bool,
    },
    /// Cancel a booking
    Cancel {
        /// Booking ID (prefix match)
        id: String,
    },
}

#[derive(Tabled)]
struct BookingRow {
    #[tabled(rename = "ID")]
    id: String,
    #[tabled(rename = "Guest")]
    guest: String,
    #[tabled(rename = "Event Type")]
    event_type: String,
    #[tabled(rename = "When")]
    when: String,
    #[tabled(rename = "Status")]
    status: String,
}

/// The event type's own date limits, as `calrs booking create` reports them.
fn describe_window(window: &crate::booking_window::BookingWindow) -> String {
    let mut parts = Vec::new();
    if let Some(from) = window.bookable_from {
        parts.push(format!("from {from}"));
    }
    if let Some(until) = window.bookable_until {
        parts.push(format!("until {until}"));
    }
    if let Some(days) = window.horizon_days {
        parts.push(format!("at most {days} days ahead"));
    }
    parts.join(", ")
}

pub async fn run(pool: &SqlitePool, key: &[u8; 32], cmd: BookingCommands) -> Result<()> {
    match cmd {
        BookingCommands::Create {
            slug,
            date,
            time,
            name,
            email,
            timezone,
            notes,
        } => {
            // Look up event type
            let et: Option<(String, String, i32, i32, i32, i32)> = sqlx::query_as(
                "SELECT id, title, duration_min, buffer_before, buffer_after, min_notice_min
                 FROM event_types WHERE slug = ? AND enabled = 1",
            )
            .bind(&slug)
            .fetch_optional(pool)
            .await?;

            let (et_id, et_title, duration, buffer_before, buffer_after, min_notice) = match et {
                Some(e) => e,
                None => {
                    bail!("No active event type with slug '{}'", slug);
                }
            };

            super::event_type::check_buffers(buffer_before, buffer_after)?;

            // Get date and time (prompt if not provided)
            let date_str = date.unwrap_or_else(|| prompt("Date (YYYY-MM-DD)"));
            let time_str = time.unwrap_or_else(|| prompt("Start time (HH:MM)"));
            let guest_name = name.unwrap_or_else(|| prompt("Guest name"));
            let guest_email = email.unwrap_or_else(|| prompt("Guest email"));

            let date = NaiveDate::parse_from_str(&date_str, "%Y-%m-%d")?;
            let start_time = NaiveTime::parse_from_str(&time_str, "%H:%M")?;
            let guest_tz: Tz = timezone
                .parse()
                .map_err(|_| anyhow::anyhow!("Invalid IANA timezone: {timezone}"))?;
            let host_tz = crate::booking_time::event_timezone(pool, &et_id).await?;
            let (start_at, end_at) =
                crate::booking_time::encode(date.and_time(start_time), guest_tz, duration)
                    .ok_or_else(|| {
                        anyhow::anyhow!(
                            "This local time is ambiguous or does not exist in {timezone}"
                        )
                    })?;
            let slot_start = crate::booking_time::local(&start_at, host_tz, host_tz).unwrap();
            let slot_end = crate::booking_time::local(&end_at, host_tz, host_tz).unwrap();
            let guest_end = crate::booking_time::local(&end_at, guest_tz, guest_tz).unwrap();

            let (check_start, check_end) =
                crate::booking_time::busy_range(&start_at, &end_at, host_tz).unwrap();

            // Validate: minimum notice
            let now = Utc::now();
            let min_start = now + Duration::minutes(min_notice as i64);
            if chrono::DateTime::parse_from_rfc3339(&start_at)? < min_start {
                bail!(
                    "Slot is too soon. Minimum notice is {} minutes (earliest: {})",
                    min_notice,
                    min_start.with_timezone(&host_tz).format("%Y-%m-%d %H:%M")
                );
            }

            // Validate: within the booking horizon and the bookable date
            // range, the same window the web booking pages enforce.
            let (horizon_days, bookable_from, bookable_until): (
                Option<i32>,
                Option<String>,
                Option<String>,
            ) = sqlx::query_as(
                "SELECT booking_horizon_days, bookable_from, bookable_until FROM event_types WHERE id = ?",
            )
            .bind(&et_id)
            .fetch_one(pool)
            .await?;
            let window = crate::booking_window::BookingWindow {
                horizon_days,
                bookable_from: crate::booking_window::parse_optional_date(bookable_from.as_deref()),
                bookable_until: crate::booking_window::parse_optional_date(
                    bookable_until.as_deref(),
                ),
            };
            let today = crate::booking_window::today_in(host_tz);
            if !window.allows(slot_start.date(), today) {
                bail!(
                    "{} is outside the dates '{}' can be booked ({})",
                    slot_start.date(),
                    slug,
                    describe_window(&window)
                );
            }

            // Validate: within availability rules
            let weekday = slot_start.date().weekday().num_days_from_sunday() as i32;
            let weekly: Vec<(String, String)> = sqlx::query_as(
                "SELECT start_time, end_time FROM availability_rules
                 WHERE event_type_id = ? AND day_of_week = ?",
            )
            .bind(&et_id)
            .bind(weekday)
            .fetch_all(pool)
            .await?;
            // Date overrides, as on the booking page: a blocked date offers
            // nothing, custom hours replace the weekly rules.
            let overrides: Vec<crate::availability_rules::DayOverride> = sqlx::query_as(
                "SELECT start_time, end_time, is_blocked FROM availability_overrides
                 WHERE event_type_id = ? AND date = ?",
            )
            .bind(&et_id)
            .bind(slot_start.date().format("%Y-%m-%d").to_string())
            .fetch_all(pool)
            .await?;
            if overrides.iter().any(|(_, _, blocked)| *blocked != 0) {
                bail!("{} is marked unavailable for '{}'", slot_start.date(), slug);
            }
            let start_hm = slot_start.time().format("%H:%M").to_string();
            let end_hm = slot_end.time().format("%H:%M").to_string();
            let fits = crate::availability_rules::effective_windows_for_day(&weekly, &overrides)
                .iter()
                .any(|(s, e)| *s <= start_hm && *e >= end_hm);

            if !fits {
                bail!(
                    "Slot {} {} – {} is outside availability windows",
                    date_str,
                    time_str,
                    guest_end.time().format("%H:%M")
                );
            }

            // Validate: no conflicts with existing events
            let (buf_start, buf_end) = crate::booking_time::buffered_busy_range(
                &start_at,
                &end_at,
                host_tz,
                buffer_before.into(),
                buffer_after.into(),
            )
            .unwrap();

            #[allow(clippy::type_complexity)]
            let conflicts: Vec<(
                String,
                String,
                Option<String>,
                Option<String>,
                Option<String>,
                Option<String>,
                bool,
            )> = sqlx::query_as(
                "SELECT e.start_at, e.end_at, e.summary, e.timezone, e.rrule, e.raw_ical, e.rdate = 1 FROM events e
                 JOIN calendars c ON c.id = e.calendar_id
                 JOIN caldav_sources cs ON cs.id = c.source_id
                 JOIN accounts a ON a.id = cs.account_id
                 WHERE a.user_id = (SELECT ha.user_id FROM event_types het
                                    JOIN accounts ha ON ha.id = het.account_id WHERE het.id = ?)
                   AND c.sync_enabled = 1
                   AND ((c.is_busy = 1 AND NOT EXISTS (SELECT 1 FROM event_type_calendars etc JOIN calendars sc ON sc.id = etc.calendar_id WHERE etc.event_type_id = ? AND sc.sync_enabled = 1))
                        OR c.id IN (SELECT calendar_id FROM event_type_calendars WHERE event_type_id = ?))
                   AND (e.status IS NULL OR e.status != 'CANCELLED')
                   AND (e.transp IS NULL OR e.transp != 'TRANSPARENT')",
            )
            .bind(&et_id).bind(&et_id).bind(&et_id)
            .fetch_all(pool)
            .await?;

            for (bs, be, summary, event_tz, rrule, raw_ical, rdate) in &conflicts {
                // A recurring event blocks through its occurrences, as on
                // the web path (#376), not only through its first one.
                let rule = rrule.as_deref().unwrap_or_default();
                let busy: Vec<(NaiveDateTime, NaiveDateTime)> = if *rdate || !rule.trim().is_empty()
                {
                    crate::rrule::occurrences_in(
                        bs,
                        be,
                        rule,
                        raw_ical.as_deref(),
                        event_tz.as_deref(),
                        buf_start,
                        buf_end,
                        host_tz,
                    )
                } else {
                    parse_ical_datetime(bs)
                        .zip(parse_ical_datetime(be))
                        .map(|(s, e)| {
                            (
                                convert_event_to_tz(s, event_tz.as_deref(), host_tz),
                                convert_event_to_tz(e, event_tz.as_deref(), host_tz),
                            )
                        })
                        .into_iter()
                        .collect()
                };
                for (s, e) in busy {
                    if s < buf_end && e > buf_start {
                        bail!(
                            "Conflict with '{}' ({} – {})",
                            summary.as_deref().unwrap_or("(no title)"),
                            s.format("%H:%M"),
                            e.format("%H:%M")
                        );
                    }
                }
            }

            // The hosts' Microsoft calendars must have been read for this
            // time: not before their first snapshot, nor past what the last
            // one covered (the web path and `event-type slots` treat both as
            // busy). Every host the event type needs, as on the web.
            let gaps = crate::commands::event_type::host_microsoft_gaps(
                pool, &et_id, buf_start, buf_end, host_tz,
            )
            .await?;
            for (s, e, gap) in gaps {
                if s < buf_end && e > buf_start {
                    match gap {
                        crate::commands::sync::CoverageGap::NotYetSynced => bail!(
                            "A host's Microsoft calendar has not finished its first sync; \
                             its busy times are unknown. Run `calrs sync` and try again"
                        ),
                        crate::commands::sync::CoverageGap::BeyondWindow(horizon) => bail!(
                            "This time is past {}, the end of what a host's Microsoft calendar \
                             was last synced for, so its conflicts cannot be checked",
                            horizon.format("%Y-%m-%d")
                        ),
                    }
                }
            }

            // Validate: no conflicts with existing bookings
            // Only the host's own busy bookings, same rule as the web path.
            let booking_conflicts = crate::commands::event_type::host_busy_bookings(
                pool,
                &et_id,
                &buf_start.format("%Y-%m-%dT%H:%M:%S").to_string(),
                &buf_end.format("%Y-%m-%dT%H:%M:%S").to_string(),
                host_tz,
            )
            .await?;

            // Each range includes that booking's own buffers (#422).
            for (s, e) in &booking_conflicts {
                if *s < buf_end && *e > buf_start {
                    bail!(
                        "Conflict with an existing booking or its buffer at {} – {}",
                        s.format("%H:%M"),
                        e.format("%H:%M")
                    );
                }
            }

            // Time off (#46) of the host, or of every collective member, as
            // the web booking check counts it.
            // A read failure is reported as such ("could not read the time
            // off"), never as a free host.
            let time_off = crate::commands::event_type::host_time_off(
                pool, &et_id, buf_start, buf_end, host_tz,
            )
            .await?;
            if time_off.iter().any(|(s, e)| *s < buf_end && *e > buf_start) {
                bail!("A host has time off at that time");
            }

            // Required shared resources: same check and lock discipline as
            // the web booking handlers, so a CLI booking cannot double-book
            // a resource and records its round-robin assignment.
            let resource_ids: Vec<String> =
                crate::resources::resources_for_event_type(pool, &et_id)
                    .await
                    .into_iter()
                    .map(|r| r.id)
                    .collect();
            let resource_guard = if resource_ids.is_empty() {
                None
            } else {
                crate::resources::sync_if_stale(pool, &resource_ids).await;
                Some(crate::resources::booking_lock().await)
            };
            let assigned_resource_id = match crate::resources::check_and_pick(
                pool,
                &et_id,
                check_start,
                check_end,
                host_tz,
                None,
            )
            .await?
            {
                crate::resources::ResourceCheck::Busy => {
                    println!("{} A required resource is busy at that time.", "✗".red());
                    return Ok(());
                }
                crate::resources::ResourceCheck::Free { assigned } => assigned,
                crate::resources::ResourceCheck::NoResources => None,
            };

            // All good — create the booking
            let id = Uuid::new_v4().to_string();
            let uid = format!("{}@calrs", Uuid::new_v4());
            let cancel_token = Uuid::new_v4().to_string();
            let reschedule_token = Uuid::new_v4().to_string();

            if crate::booking_time::legacy_slot_taken(pool, &et_id, None, &start_at, "").await? {
                bail!("This slot already has a booking awaiting confirmation");
            }
            sqlx::query(
                "INSERT INTO bookings (time_version, id, event_type_id, uid, guest_name, guest_email, guest_timezone, notes, start_at, end_at, cancel_token, reschedule_token, assigned_resource_id)
                 VALUES (1, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
            )
            .bind(&id)
            .bind(&et_id)
            .bind(&uid)
            .bind(&guest_name)
            .bind(&guest_email)
            .bind(&timezone)
            .bind(&notes)
            .bind(&start_at)
            .bind(&end_at)
            .bind(&cancel_token)
            .bind(&reschedule_token)
            .bind(&assigned_resource_id)
            .execute(pool)
            .await?;
            drop(resource_guard);
            // Queued for `calrs serve`, which delivers it (#168).
            crate::web::webhooks::enqueue(
                pool,
                &id,
                crate::web::webhooks::Event::Created,
                crate::web::webhooks::Context::default(),
            )
            .await;

            println!();
            println!("{} Booking confirmed!", "✓".green());
            println!("  {} {}", "Event:".bold(), et_title);
            println!(
                "  {} {} {} – {}",
                "When:".bold(),
                date_str,
                time_str,
                guest_end.time().format("%H:%M")
            );
            println!("  {} {} <{}>", "Guest:".bold(), guest_name, guest_email);
            println!("  {} {}", "ID:".bold(), &id[..8]);

            host_alerts::send_sms(pool, key, &id, host_alerts::Event::Confirmed, Some(0)).await;
            // Send email notifications if SMTP is configured
            if let Some(smtp_config) = crate::email::load_smtp_config(pool, key).await? {
                // Fetch host info (name, booking email, timezone)
                let host: Option<(String, String, String, Option<String>, Option<String>)> = sqlx::query_as(
                    "SELECT u.id, u.name, COALESCE(u.booking_email, u.email), u.timezone, u.language FROM users u JOIN accounts a ON a.user_id = u.id WHERE a.id = (SELECT account_id FROM event_types WHERE id = ?)",
                )
                .bind(&et_id)
                .fetch_optional(pool)
                .await?;

                if let Some((host_id, host_name, host_email, host_timezone, host_language)) = host {
                    let details = crate::email::BookingDetails {
                        utc_times: crate::booking_time::ics_times(&start_at, &end_at),
                        event_title: et_title.clone(),
                        date: date_str.clone(),
                        start_time: time_str.clone(),
                        end_time: crate::booking_time::local(&end_at, guest_tz, guest_tz)
                            .unwrap()
                            .time()
                            .format("%H:%M")
                            .to_string(),
                        guest_name: guest_name.clone(),
                        guest_email: guest_email.clone(),
                        guest_timezone: timezone.clone(),
                        host_name,
                        host_email,
                        invitation_description: crate::email::invitation_description(pool, &uid)
                            .await,
                        uid: uid.clone(),
                        notes: notes.clone(),
                        location: None,
                        reminder_minutes: None,
                        additional_attendees: vec![],
                        host_language: crate::email::supported_language(host_language),
                        host_timezone: host_timezone.unwrap_or_default(),
                        guest_footer: crate::email::guest_footer(pool, &et_id).await,
                        // The host books from the CLI: no booking questions.
                        answers: Vec::new(),
                        ..Default::default()
                    };

                    print!(
                        "  {} Sending confirmation to {}… ",
                        "…".dimmed(),
                        guest_email
                    );
                    io::stdout().flush().unwrap();
                    match crate::email::send_guest_confirmation(&smtp_config, &details, None).await
                    {
                        Ok(_) => println!("{}", "sent".green()),
                        Err(e) => println!("{} {}", "failed:".red(), e),
                    }

                    if host_alerts::email_enabled(
                        pool,
                        Some(&host_id),
                        host_alerts::Event::Confirmed,
                    )
                    .await
                    {
                        print!(
                            "  {} Sending notification to {}… ",
                            "…".dimmed(),
                            details.host_email
                        );
                        io::stdout().flush().unwrap();
                        match crate::email::send_host_notification(&smtp_config, &details).await {
                            Ok(_) => println!("{}", "sent".green()),
                            Err(e) => println!("{} {}", "failed:".red(), e),
                        }
                    }
                }
            }
        }
        BookingCommands::List { upcoming } => {
            let query = if upcoming {
                "SELECT b.id, b.guest_name, b.guest_email, et.title, CASE b.time_version WHEN 1 THEN b.start_at ELSE rtrim(b.start_at, 'Z') END AS start_at, CASE b.time_version WHEN 1 THEN b.end_at ELSE rtrim(b.end_at, 'Z') END AS end_at, b.status
                 FROM bookings b
                 JOIN event_types et ON b.event_type_id = et.id
                 WHERE datetime(b.start_at) >= datetime('now')
                 ORDER BY b.start_at"
            } else {
                "SELECT b.id, b.guest_name, b.guest_email, et.title, CASE b.time_version WHEN 1 THEN b.start_at ELSE rtrim(b.start_at, 'Z') END AS start_at, CASE b.time_version WHEN 1 THEN b.end_at ELSE rtrim(b.end_at, 'Z') END AS end_at, b.status
                 FROM bookings b
                 JOIN event_types et ON b.event_type_id = et.id
                 ORDER BY b.start_at DESC"
            };

            let bookings: Vec<(String, String, String, String, String, String, String)> =
                sqlx::query_as(query).fetch_all(pool).await?;

            if bookings.is_empty() {
                println!("No bookings found.");
                return Ok(());
            }

            let rows: Vec<BookingRow> = bookings
                .into_iter()
                .map(|(id, guest_name, guest_email, title, start, end, status)| {
                    let time = if start.contains('T') {
                        let date = &start[..10];
                        let start_time = &start[11..16];
                        let end_time = if end.len() > 16 { &end[11..16] } else { &end };
                        format!(
                            "{} {} – {}{}",
                            date,
                            start_time,
                            end_time,
                            if start.ends_with('Z') { " UTC" } else { "" }
                        )
                    } else {
                        start
                    };

                    BookingRow {
                        id: id[..8].to_string(),
                        guest: format!("{} <{}>", guest_name, guest_email),
                        event_type: title,
                        when: time,
                        status,
                    }
                })
                .collect();

            println!("{}", Table::new(rows));
        }
        BookingCommands::Cancel { id } => {
            let sql = format!(
                "SELECT id FROM bookings WHERE {} AND status = 'confirmed'",
                crate::utils::id_prefix_condition("id")
            );
            let ids: Vec<String> = sqlx::query_scalar(&sql)
                .bind(&id)
                .bind(&id)
                .fetch_all(pool)
                .await?;
            // No match keeps the "not found" message below; an empty or
            // ambiguous prefix is refused.
            let full_id = if ids.is_empty() {
                None
            } else {
                Some(crate::utils::pick_id_by_prefix(
                    &id,
                    ids,
                    "confirmed booking",
                )?)
            };
            let booking: Option<(String, String, String, String, String, String, String, String)> = sqlx::query_as(
                "SELECT b.id, b.uid, b.guest_name, b.guest_email, CASE b.time_version WHEN 1 THEN b.start_at ELSE rtrim(b.start_at, 'Z') END AS start_at, CASE b.time_version WHEN 1 THEN b.end_at ELSE rtrim(b.end_at, 'Z') END AS end_at, et.title, COALESCE(b.guest_timezone, 'UTC')
                 FROM bookings b
                 JOIN event_types et ON et.id = b.event_type_id
                 WHERE b.id = ? AND b.status = 'confirmed'",
            )
            .bind(&full_id)
            .fetch_optional(pool)
            .await?;

            match booking {
                Some((
                    full_id,
                    uid,
                    guest_name,
                    guest_email,
                    start_at,
                    end_at,
                    event_title,
                    guest_timezone,
                )) => {
                    let reason_input =
                        prompt("Reason for cancellation (optional, press Enter to skip)");
                    let reason = if reason_input.is_empty() {
                        None
                    } else {
                        Some(reason_input)
                    };

                    // The prompt above can take a while: the guest or the host
                    // may have cancelled it, or a reschedule sent it back to
                    // pending, in the meantime. Only a booking still confirmed
                    // is cancelled, and only then are its holders told.
                    if !cancel_if_confirmed(pool, &full_id, reason.clone()).await? {
                        println!(
                            "{} Booking {} is no longer confirmed, nothing was cancelled.",
                            "✗".red(),
                            &full_id[..8]
                        );
                        return Ok(());
                    }
                    println!("{} Booking {} cancelled.", "✓".green(), &full_id[..8]);

                    // Remote cleanup, same order as the web cancel paths:
                    // host calendar first, then resource reservations. All
                    // best-effort: the booking is already cancelled, so a
                    // failed lookup or delete must not abort the remaining
                    // cleanup or the emails; the cancelled-uid exclusions
                    // keep availability correct either way.
                    let host = cancellation_host(pool, &full_id).await.inspect_err(|e| {
                        tracing::warn!(booking_id = %full_id, error = %e, "host lookup failed, skipping host calendar cleanup");
                    });
                    if let Ok(Some(user)) = &host {
                        crate::web::caldav_delete_booking(pool, key, &user.id, &uid).await;
                    }
                    crate::web::resource_delete_booking(pool, key, &uid).await;

                    host_alerts::send_sms(pool, key, &full_id, host_alerts::Event::Cancelled, None)
                        .await;
                    // Send cancellation emails
                    if let Some(smtp_config) = crate::email::load_smtp_config(pool, key).await? {
                        if let Some(host) = host? {
                            let utc_times = crate::booking_time::ics_times(&start_at, &end_at);
                            let (start_at, end_at) = crate::booking_time::wall_strings(
                                &start_at,
                                &end_at,
                                guest_timezone.parse().unwrap_or(Tz::UTC),
                            );
                            let date = if start_at.len() >= 10 {
                                &start_at[..10]
                            } else {
                                &start_at
                            };
                            let start_time = if start_at.len() >= 16 {
                                &start_at[11..16]
                            } else {
                                "00:00"
                            };
                            let end_time = if end_at.len() >= 16 {
                                &end_at[11..16]
                            } else {
                                "00:00"
                            };

                            let sequence = crate::web::booking_ics_sequence(pool, &uid).await;
                            let details = crate::email::CancellationDetails {
                                utc_times,
                                event_title,
                                date: date.to_string(),
                                start_time: start_time.to_string(),
                                end_time: end_time.to_string(),
                                guest_name: guest_name.clone(),
                                guest_email: guest_email.clone(),
                                guest_timezone: guest_timezone.clone(),
                                host_name: host.name,
                                host_email: host.email,
                                uid,
                                reason,
                                cancelled_by_host: true,
                                guest_language: crate::email::stored_booking_language(
                                    pool, &full_id,
                                )
                                .await,
                                host_language: crate::email::supported_language(host.language),
                                host_timezone: host.timezone.unwrap_or_default(),
                                sequence,
                                guest_footer: crate::email::guest_footer_for_booking(
                                    pool, &full_id,
                                )
                                .await,
                                ..Default::default()
                            };
                            // Its attendees hold the invite too (#267).
                            let details =
                                crate::web::with_invite_holders(pool, details, false).await;

                            print!(
                                "  {} Sending cancellation to {}… ",
                                "…".dimmed(),
                                guest_email
                            );
                            io::stdout().flush().unwrap();
                            // The guest's CANCEL carries the invite's ORGANIZER
                            // (the assigned member, or a collective booking's
                            // stored organizer, #161), or calendar clients that
                            // match on UID + ORGANIZER ignore it.
                            let guest_details =
                                match crate::web::booking_host_identity(pool, &details.uid).await {
                                    Some((host_name, host_email, _)) => {
                                        crate::email::CancellationDetails {
                                            host_name,
                                            host_email,
                                            ..details.clone()
                                        }
                                    }
                                    None => details.clone(),
                                };
                            match crate::email::send_guest_cancellation(
                                &smtp_config,
                                &guest_details,
                            )
                            .await
                            {
                                Ok(_) => println!("{}", "sent".green()),
                                Err(e) => println!("{} {}", "failed:".red(), e),
                            }
                            for attendee in &guest_details.additional_attendees {
                                println!("  {} Sending cancellation to {}", "…".dimmed(), attendee);
                            }
                            // Failures are logged per attendee.
                            let _ = crate::email::send_guest_attendee_cancellations(
                                &smtp_config,
                                &guest_details,
                            )
                            .await;

                            if host_alerts::email_enabled(
                                pool,
                                Some(&host.id),
                                host_alerts::Event::Cancelled,
                            )
                            .await
                            {
                                print!(
                                    "  {} Sending cancellation to {}… ",
                                    "…".dimmed(),
                                    details.host_email
                                );
                                io::stdout().flush().unwrap();
                                let host_notes = crate::web::host_notes_for_reader(
                                    pool,
                                    &details.uid,
                                    Some(&host.id),
                                )
                                .await;
                                match crate::email::send_host_cancellation(
                                    &smtp_config,
                                    &details,
                                    host_notes.as_deref(),
                                )
                                .await
                                {
                                    Ok(_) => println!("{}", "sent".green()),
                                    Err(e) => println!("{} {}", "failed:".red(), e),
                                }
                            }
                        }
                    }
                }
                None => {
                    println!("{} No confirmed booking found matching '{}'", "✗".red(), id);
                }
            }
        }
    }

    Ok(())
}

#[derive(sqlx::FromRow)]
struct CancellationHost {
    id: String,
    name: String,
    email: String,
    timezone: Option<String>,
    language: Option<String>,
}

/// Use the same user for calendar cleanup, the host copy and its preferences.
/// A team booking can have an assigned member and no account owner.
async fn cancellation_host(
    pool: &SqlitePool,
    booking_id: &str,
) -> Result<Option<CancellationHost>, sqlx::Error> {
    sqlx::query_as(
        "SELECT u.id, u.name, COALESCE(u.booking_email, u.email) AS email, u.timezone, u.language
         FROM bookings b
         JOIN event_types et ON et.id = b.event_type_id
         JOIN accounts a ON a.id = et.account_id
         JOIN users u ON u.id = COALESCE(b.assigned_user_id, a.user_id)
         WHERE b.id = ?",
    )
    .bind(booking_id)
    .fetch_optional(pool)
    .await
}

/// Cancel a booking if it is still confirmed. `false` when it no longer is
/// (cancelled, declined or sent back to pending since it was read), in
/// which case nothing changed. Bumps the SEQUENCE so the CANCEL sent next
/// outranks the copy its holders have (RFC 5546, migration 072). A
/// cancellation is queued for the booking webhooks, with the host's
/// reason, for `calrs serve` to deliver (#168).
async fn cancel_if_confirmed(
    pool: &SqlitePool,
    booking_id: &str,
    reason: Option<String>,
) -> Result<bool> {
    let updated = sqlx::query(
        "UPDATE bookings SET status = 'cancelled', ics_sequence = ics_sequence + 1 WHERE id = ? AND status = 'confirmed'",
    )
    .bind(booking_id)
    .execute(pool)
    .await?
    .rows_affected();
    if updated == 1 {
        crate::web::webhooks::enqueue(
            pool,
            booking_id,
            crate::web::webhooks::Event::Cancelled,
            crate::web::webhooks::Context::cancelled(crate::web::webhooks::Actor::Host, reason),
        )
        .await;
    }
    Ok(updated == 1)
}

#[cfg(test)]
mod tests {
    use super::*;
    use sqlx::sqlite::{SqliteConnectOptions, SqlitePoolOptions};
    use std::str::FromStr;

    async fn setup_db() -> SqlitePool {
        let pool = SqlitePoolOptions::new()
            .max_connections(1)
            .connect_with(
                SqliteConnectOptions::from_str("sqlite::memory:")
                    .unwrap()
                    .foreign_keys(true),
            )
            .await
            .unwrap();
        crate::db::migrate(&pool).await.unwrap();
        pool
    }

    /// Seed a user, account, and event type. Returns (user_id, account_id, event_type_id).
    async fn seed_event_type(pool: &SqlitePool) -> (String, String, String) {
        let user_id = Uuid::new_v4().to_string();
        let username = crate::auth::generate_username(pool, "host@test.com")
            .await
            .unwrap();
        sqlx::query(
            "INSERT INTO users (id, email, name, timezone, role, auth_provider, username, enabled)
             VALUES (?, 'host@test.com', 'Host', 'UTC', 'admin', 'local', ?, 1)",
        )
        .bind(&user_id)
        .bind(&username)
        .execute(pool)
        .await
        .unwrap();

        let account_id = Uuid::new_v4().to_string();
        sqlx::query(
            "INSERT INTO accounts (id, name, email, timezone, user_id) VALUES (?, 'Host', 'host@test.com', 'UTC', ?)",
        )
        .bind(&account_id)
        .bind(&user_id)
        .execute(pool)
        .await
        .unwrap();

        let et_id = Uuid::new_v4().to_string();
        sqlx::query(
            "INSERT INTO event_types (id, account_id, title, slug, duration_min, buffer_before, buffer_after, min_notice_min, enabled)
             VALUES (?, ?, 'Test Meeting', 'test-meeting', 30, 0, 0, 0, 1)",
        )
        .bind(&et_id)
        .bind(&account_id)
        .execute(pool)
        .await
        .unwrap();

        // Add availability Mon-Fri 09:00-17:00
        for day in [1, 2, 3, 4, 5] {
            let rule_id = Uuid::new_v4().to_string();
            sqlx::query(
                "INSERT INTO availability_rules (id, event_type_id, day_of_week, start_time, end_time)
                 VALUES (?, ?, ?, '09:00', '17:00')",
            )
            .bind(&rule_id)
            .bind(&et_id)
            .bind(day)
            .execute(pool)
            .await
            .unwrap();
        }

        (user_id, account_id, et_id)
    }

    /// Insert a booking directly into the DB (bypasses interactive prompts and time checks)
    async fn insert_booking(
        pool: &SqlitePool,
        et_id: &str,
        guest_name: &str,
        guest_email: &str,
        start: &str,
        end: &str,
        status: &str,
    ) -> String {
        let id = Uuid::new_v4().to_string();
        let uid = format!("{}@calrs", Uuid::new_v4());
        let cancel_token = Uuid::new_v4().to_string();
        let reschedule_token = Uuid::new_v4().to_string();
        sqlx::query(
            "INSERT INTO bookings (id, event_type_id, uid, guest_name, guest_email, guest_timezone, start_at, end_at, status, cancel_token, reschedule_token)
             VALUES (?, ?, ?, ?, ?, 'UTC', ?, ?, ?, ?, ?)",
        )
        .bind(&id)
        .bind(et_id)
        .bind(&uid)
        .bind(guest_name)
        .bind(guest_email)
        .bind(start)
        .bind(end)
        .bind(status)
        .bind(&cancel_token)
        .bind(&reschedule_token)
        .execute(pool)
        .await
        .unwrap();
        id
    }

    #[tokio::test]
    async fn cli_cancel_uses_the_assigned_members_contact_and_preferences() {
        let pool = setup_db().await;
        let (owner, account, et) = seed_event_type(&pool).await;
        let id = insert_booking(
            &pool,
            &et,
            "Guest",
            "guest@test.com",
            "2032-05-04T10:00:00",
            "2032-05-04T10:30:00",
            "confirmed",
        )
        .await;
        let host = cancellation_host(&pool, &id).await.unwrap().unwrap();
        assert_eq!(host.id, owner);
        assert_eq!(host.email, "host@test.com");

        sqlx::query(
            "INSERT INTO users (id, email, booking_email, name, username, timezone, language)
             VALUES ('assigned', 'user@test.com', 'calendar@test.com', 'Member', 'member', 'Asia/Tokyo', 'fr')",
        )
        .execute(&pool)
        .await
        .unwrap();
        sqlx::query(
            "INSERT INTO host_notification_preferences (user_id, email_cancelled) VALUES ('assigned', 0)",
        )
        .execute(&pool)
        .await
        .unwrap();
        sqlx::query("UPDATE bookings SET assigned_user_id = 'assigned' WHERE id = ?")
            .bind(&id)
            .execute(&pool)
            .await
            .unwrap();
        assert!(cancel_if_confirmed(&pool, &id, None).await.unwrap());
        let host = cancellation_host(&pool, &id).await.unwrap().unwrap();
        assert_eq!(host.id, "assigned");
        assert_eq!(host.email, "calendar@test.com");
        assert_eq!(host.name, "Member");
        assert_eq!(host.language.as_deref(), Some("fr"));
        assert_eq!(host.timezone.as_deref(), Some("Asia/Tokyo"));
        let event = host_alerts::Event::Cancelled;
        assert!(host_alerts::email_enabled(&pool, Some(&owner), event).await);
        assert!(!host_alerts::email_enabled(&pool, Some(&host.id), event).await);

        // A team's placeholder account has no owner. The guest still needs
        // the member's contact details for the calendar cancellation.
        sqlx::query("UPDATE accounts SET user_id = NULL WHERE id = ?")
            .bind(account)
            .execute(&pool)
            .await
            .unwrap();
        let host = cancellation_host(&pool, &id).await.unwrap().unwrap();
        assert_eq!(host.id, "assigned");
        assert_eq!(host.email, "calendar@test.com");
    }

    #[tokio::test]
    async fn test_list_bookings_empty() {
        let pool = setup_db().await;
        let key = [0u8; 32];
        let result = run(&pool, &key, BookingCommands::List { upcoming: false }).await;
        assert!(result.is_ok());
    }

    #[tokio::test]
    async fn test_list_bookings_with_data() {
        let pool = setup_db().await;
        let key = [0u8; 32];
        let (_user_id, _account_id, et_id) = seed_event_type(&pool).await;

        insert_booking(
            &pool,
            &et_id,
            "Alice Guest",
            "alice@guest.com",
            "2026-06-15T10:00:00",
            "2026-06-15T10:30:00",
            "confirmed",
        )
        .await;

        insert_booking(
            &pool,
            &et_id,
            "Bob Guest",
            "bob@guest.com",
            "2026-06-16T14:00:00",
            "2026-06-16T14:30:00",
            "confirmed",
        )
        .await;

        let result = run(&pool, &key, BookingCommands::List { upcoming: false }).await;
        assert!(result.is_ok());

        let count: (i64,) = sqlx::query_as("SELECT COUNT(*) FROM bookings")
            .fetch_one(&pool)
            .await
            .unwrap();
        assert_eq!(count.0, 2);
    }

    #[tokio::test]
    async fn test_list_bookings_upcoming_filter() {
        let pool = setup_db().await;
        let key = [0u8; 32];
        let (_user_id, _account_id, et_id) = seed_event_type(&pool).await;

        // Past booking
        insert_booking(
            &pool,
            &et_id,
            "Past Guest",
            "past@guest.com",
            "2020-01-01T10:00:00",
            "2020-01-01T10:30:00",
            "confirmed",
        )
        .await;

        // Future booking
        insert_booking(
            &pool,
            &et_id,
            "Future Guest",
            "future@guest.com",
            "2030-06-15T10:00:00",
            "2030-06-15T10:30:00",
            "confirmed",
        )
        .await;

        // List upcoming only should succeed (not error out)
        let result = run(&pool, &key, BookingCommands::List { upcoming: true }).await;
        assert!(result.is_ok());
    }

    #[tokio::test]
    async fn test_cancel_nonexistent_booking() {
        let pool = setup_db().await;
        let key = [0u8; 32];
        // Cancelling a non-existent booking should succeed (prints "not found")
        let result = run(
            &pool,
            &key,
            BookingCommands::Cancel {
                id: "nonexistent".to_string(),
            },
        )
        .await;
        assert!(result.is_ok());
        // A wildcard is a literal character, not a pattern: nothing matches.
        let result = run(
            &pool,
            &key,
            BookingCommands::Cancel {
                id: "%".to_string(),
            },
        )
        .await;
        assert!(result.is_ok());
    }

    /// The CLI cancel prompts for a reason between reading the booking and
    /// cancelling it. A booking that stopped being confirmed meanwhile must
    /// be left alone, so its holders are not sent a cancellation.
    #[tokio::test]
    async fn cli_cancel_only_cancels_a_booking_still_confirmed() {
        let pool = setup_db().await;
        let (_user_id, _account_id, et_id) = seed_event_type(&pool).await;
        let pending = insert_booking(
            &pool,
            &et_id,
            "Moved Guest",
            "moved@guest.com",
            "2030-06-15T10:00:00",
            "2030-06-15T10:30:00",
            "pending",
        )
        .await;
        let confirmed = insert_booking(
            &pool,
            &et_id,
            "Kept Guest",
            "kept@guest.com",
            "2030-06-16T10:00:00",
            "2030-06-16T10:30:00",
            "confirmed",
        )
        .await;

        // A webhook on the host's event types gets the cancellation, with
        // the reason typed at the prompt.
        let host: String = sqlx::query_scalar(
            "SELECT a.user_id FROM event_types et JOIN accounts a ON a.id = et.account_id WHERE et.id = ?",
        )
        .bind(&et_id)
        .fetch_one(&pool)
        .await
        .unwrap();
        sqlx::query("INSERT INTO webhooks (id, user_id, url, secret_enc) VALUES ('wh', ?, 'https://93.184.215.14/h', 'x')")
            .bind(&host)
            .execute(&pool)
            .await
            .unwrap();

        assert!(!cancel_if_confirmed(&pool, &pending, None).await.unwrap());
        let reason = Some("Host is ill".to_string());
        assert!(cancel_if_confirmed(&pool, &confirmed, reason.clone())
            .await
            .unwrap());
        assert!(!cancel_if_confirmed(&pool, &confirmed, reason)
            .await
            .unwrap());
        let payloads: Vec<String> = sqlx::query_scalar("SELECT payload FROM webhook_deliveries")
            .fetch_all(&pool)
            .await
            .unwrap();
        assert_eq!(payloads.len(), 1);
        let v: serde_json::Value = serde_json::from_str(&payloads[0]).unwrap();
        assert_eq!(v["event"], "booking.cancelled");
        assert_eq!(v["booking"]["cancelled_by"], "host");
        assert_eq!(v["booking"]["reason"], "Host is ill");
        let statuses: Vec<String> =
            sqlx::query_scalar("SELECT status FROM bookings ORDER BY start_at")
                .fetch_all(&pool)
                .await
                .unwrap();
        assert_eq!(statuses, ["pending", "cancelled"]);
        // Only the cancelled one's SEQUENCE moved, once (RFC 5546).
        let sequences: Vec<i64> =
            sqlx::query_scalar("SELECT ics_sequence FROM bookings ORDER BY start_at")
                .fetch_all(&pool)
                .await
                .unwrap();
        assert_eq!(sequences, [0, 1]);
    }

    #[tokio::test]
    async fn test_booking_status_lifecycle() {
        let pool = setup_db().await;
        let (_user_id, _account_id, et_id) = seed_event_type(&pool).await;

        let booking_id = insert_booking(
            &pool,
            &et_id,
            "Lifecycle Guest",
            "life@guest.com",
            "2026-06-15T10:00:00",
            "2026-06-15T10:30:00",
            "confirmed",
        )
        .await;

        // Verify initial status
        let status: (String,) = sqlx::query_as("SELECT status FROM bookings WHERE id = ?")
            .bind(&booking_id)
            .fetch_one(&pool)
            .await
            .unwrap();
        assert_eq!(status.0, "confirmed");

        // Cancel directly via SQL (since Cancel command requires interactive prompt)
        sqlx::query("UPDATE bookings SET status = 'cancelled' WHERE id = ?")
            .bind(&booking_id)
            .execute(&pool)
            .await
            .unwrap();

        let status: (String,) = sqlx::query_as("SELECT status FROM bookings WHERE id = ?")
            .bind(&booking_id)
            .fetch_one(&pool)
            .await
            .unwrap();
        assert_eq!(status.0, "cancelled");
    }

    #[tokio::test]
    async fn test_double_booking_prevention() {
        let pool = setup_db().await;
        let (_user_id, _account_id, et_id) = seed_event_type(&pool).await;

        // First booking succeeds
        insert_booking(
            &pool,
            &et_id,
            "Guest 1",
            "g1@test.com",
            "2026-06-15T10:00:00",
            "2026-06-15T10:30:00",
            "confirmed",
        )
        .await;

        // Second booking at the same time should fail (partial unique index)
        let id2 = Uuid::new_v4().to_string();
        let result = sqlx::query(
            "INSERT INTO bookings (id, event_type_id, uid, guest_name, guest_email, guest_timezone, start_at, end_at, status, cancel_token, reschedule_token)
             VALUES (?, ?, ?, 'Guest 2', 'g2@test.com', 'UTC', '2026-06-15T10:00:00', '2026-06-15T10:30:00', 'confirmed', ?, ?)",
        )
        .bind(&id2)
        .bind(&et_id)
        .bind(format!("{}@calrs", Uuid::new_v4()))
        .bind(Uuid::new_v4().to_string())
        .bind(Uuid::new_v4().to_string())
        .execute(&pool)
        .await;

        assert!(
            result.is_err(),
            "Double booking at the same time/event_type should be prevented by unique index"
        );
    }

    /// Give `account_id` a busy calendar holding one timed UTC event.
    async fn seed_busy_event(pool: &SqlitePool, account_id: &str, start: &str, end: &str) {
        let source_id = Uuid::new_v4().to_string();
        let cal_id = Uuid::new_v4().to_string();
        sqlx::query("INSERT INTO caldav_sources (id, account_id, name, url, username) VALUES (?, ?, 'S', 'https://x/dav', 'u')")
            .bind(&source_id)
            .bind(account_id)
            .execute(pool)
            .await
            .unwrap();
        sqlx::query("INSERT INTO calendars (id, source_id, href, display_name, is_busy) VALUES (?, ?, ?, 'C', 1)")
            .bind(&cal_id)
            .bind(&source_id)
            .bind(format!("/c/{cal_id}/"))
            .execute(pool)
            .await
            .unwrap();
        sqlx::query("INSERT INTO events (id, calendar_id, uid, summary, start_at, end_at, all_day, timezone, status, transp) VALUES (?, ?, ?, 'Busy', ?, ?, 0, 'UTC', 'CONFIRMED', 'OPAQUE')")
            .bind(Uuid::new_v4().to_string())
            .bind(&cal_id)
            .bind(Uuid::new_v4().to_string())
            .bind(start)
            .bind(end)
            .execute(pool)
            .await
            .unwrap();
    }

    fn create_at(time: &str, email: &str) -> BookingCommands {
        BookingCommands::Create {
            slug: "test-meeting".into(),
            date: Some("2030-03-18".into()),
            time: Some(time.into()),
            name: Some("Guest".into()),
            email: Some(email.into()),
            timezone: "UTC".into(),
            notes: None,
        }
    }

    /// Another user's calendar used to block every host's bookings: the
    /// conflict check read all busy calendars on the instance.
    #[tokio::test]
    async fn create_ignores_other_users_calendar_events() {
        let pool = setup_db().await;
        let (_user_id, host_account, _et_id) = seed_event_type(&pool).await;
        sqlx::raw_sql(
            "INSERT INTO users (id, email, name, role, auth_provider, username, enabled)
                 VALUES ('other', 'other@test.com', 'Other', 'user', 'local', 'other', 1);
             INSERT INTO accounts (id, name, email, timezone, user_id)
                 VALUES ('acc-other', 'Other', 'other@test.com', 'UTC', 'other');",
        )
        .execute(&pool)
        .await
        .unwrap();
        // Monday 2030-03-18: someone else is busy at 10:00, the host at 11:00.
        seed_busy_event(&pool, "acc-other", "20300318T100000", "20300318T103000").await;
        seed_busy_event(&pool, &host_account, "20300318T110000", "20300318T113000").await;

        run(&pool, &[0u8; 32], create_at("10:00", "free@test.com"))
            .await
            .expect("another user's event must not block the host");
        let err = run(&pool, &[0u8; 32], create_at("11:00", "busy@test.com"))
            .await
            .expect_err("the host's own event still blocks");
        assert!(err.to_string().contains("Conflict"), "{err}");
    }

    /// A recurring event blocks a CLI booking through its occurrences, as
    /// on the web (#376), not only through its first one.
    #[tokio::test]
    async fn create_refuses_an_occurrence_of_a_recurring_event() {
        let pool = setup_db().await;
        let (_user_id, host_account, _et_id) = seed_event_type(&pool).await;
        // Mondays at 10:00 since Monday 1 January 2024.
        seed_busy_event(&pool, &host_account, "20240101T100000", "20240101T103000").await;
        sqlx::query("UPDATE events SET rrule = 'FREQ=WEEKLY'")
            .execute(&pool)
            .await
            .unwrap();
        let err = run(&pool, &[0u8; 32], create_at("10:00", "busy@test.com"))
            .await
            .expect_err("Monday 18 March 2030 at 10:00 is an occurrence");
        assert!(err.to_string().contains("Conflict"), "{err}");
        run(&pool, &[0u8; 32], create_at("11:00", "free@test.com"))
            .await
            .expect("11:00 is free");
    }

    /// A host's Microsoft calendar is only read up to the Graph sync window,
    /// and not at all before its first snapshot: the CLI refuses such times
    /// rather than book over an Outlook event it never saw.
    #[tokio::test]
    async fn create_refuses_times_a_microsoft_calendar_was_not_read_for() {
        let pool = setup_db().await;
        let (_user_id, host_account, _et_id) = seed_event_type(&pool).await;
        sqlx::query("INSERT INTO caldav_sources (id, account_id, name, url, username, provider_type) VALUES ('ms', ?, 'M', 'https://graph.microsoft.com/v1.0', 'u', 'microsoft')")
            .bind(&host_account)
            .execute(&pool)
            .await
            .unwrap();
        // 2030-03-18 is past the 730-day window from today.
        let err = run(&pool, &[0u8; 32], create_at("10:00", "a@test.com"))
            .await
            .unwrap_err();
        assert!(err.to_string().contains("first sync"), "{err}");
        sqlx::query("UPDATE caldav_sources SET last_full_sync = datetime('now') WHERE id = 'ms'")
            .execute(&pool)
            .await
            .unwrap();
        let err = run(&pool, &[0u8; 32], create_at("10:00", "a@test.com"))
            .await
            .unwrap_err();
        assert!(err.to_string().contains("past"), "{err}");
        sqlx::query("UPDATE caldav_sources SET enabled = 0 WHERE id = 'ms'")
            .execute(&pool)
            .await
            .unwrap();
        run(&pool, &[0u8; 32], create_at("10:00", "a@test.com"))
            .await
            .expect("a disabled Microsoft source vouches for nothing and blocks nothing");
    }

    /// The host's time off (#46) refuses a CLI booking, as on the web.
    #[tokio::test]
    async fn create_refuses_the_hosts_time_off() {
        let pool = setup_db().await;
        let (user_id, _account, _et_id) = seed_event_type(&pool).await;
        sqlx::query(
            "INSERT INTO user_time_off (id, user_id, start_at, end_at, timezone) \
             VALUES ('off', ?, '2030-03-18T10:00:00Z', '2030-03-18T11:00:00Z', 'UTC')",
        )
        .bind(&user_id)
        .execute(&pool)
        .await
        .unwrap();
        let err = run(&pool, &[0u8; 32], create_at("10:00", "off@test.com"))
            .await
            .expect_err("the host is off at 10:00");
        assert!(err.to_string().contains("time off"), "{err}");
        run(&pool, &[0u8; 32], create_at("11:00", "on@test.com"))
            .await
            .expect("the host is back at 11:00");
    }

    /// An existing booking keeps its own buffers against a CLI booking
    /// (#422): with buffer_after = 30, 10:30 is refused after a 10:00
    /// booking, and 11:00 is free.
    #[tokio::test]
    async fn create_refuses_an_existing_bookings_buffer() {
        let pool = setup_db().await;
        let (_user_id, _account, et_id) = seed_event_type(&pool).await;
        sqlx::query("UPDATE event_types SET buffer_after = 30 WHERE id = ?")
            .bind(&et_id)
            .execute(&pool)
            .await
            .unwrap();
        run(&pool, &[0u8; 32], create_at("10:00", "first@test.com"))
            .await
            .expect("10:00 is free");
        let err = run(&pool, &[0u8; 32], create_at("10:30", "second@test.com"))
            .await
            .expect_err("10:30 is inside the 10:00 booking's buffer");
        assert!(err.to_string().contains("Conflict"), "{err}");
        run(&pool, &[0u8; 32], create_at("11:00", "third@test.com"))
            .await
            .expect("11:00 is past the buffer");
    }

    /// A time off table that cannot be read refuses the booking and says so.
    #[tokio::test]
    async fn create_reports_an_unreadable_time_off() {
        let pool = setup_db().await;
        seed_event_type(&pool).await;
        sqlx::query("ALTER TABLE user_time_off RENAME TO user_time_off_gone")
            .execute(&pool)
            .await
            .unwrap();
        let err = run(&pool, &[0u8; 32], create_at("10:00", "x@test.com"))
            .await
            .expect_err("unknown time off is not a free host");
        assert!(
            err.to_string().contains("could not read the time off"),
            "{err}"
        );
    }

    /// The CLI used to ignore the bookable date range: a fair limited to a
    /// few days could still be booked weeks later from the command line.
    #[tokio::test]
    async fn create_respects_the_bookable_date_range() {
        let pool = setup_db().await;
        let (_user_id, _account, et_id) = seed_event_type(&pool).await;
        let set_range = |from: &'static str, until: &'static str| {
            sqlx::query("UPDATE event_types SET bookable_from = ?, bookable_until = ? WHERE id = ?")
                .bind(from)
                .bind(until)
                .bind(et_id.clone())
                .execute(&pool)
        };

        set_range("2030-03-01", "2030-03-10").await.unwrap();
        let err = run(&pool, &[0u8; 32], create_at("10:00", "late@test.com"))
            .await
            .expect_err("2030-03-18 is after the range");
        assert!(err.to_string().contains("until 2030-03-10"), "{err}");

        set_range("2030-03-20", "2030-03-31").await.unwrap();
        let err = run(&pool, &[0u8; 32], create_at("10:00", "early@test.com"))
            .await
            .expect_err("2030-03-18 is before the range");
        assert!(err.to_string().contains("from 2030-03-20"), "{err}");

        set_range("2030-03-15", "2030-03-20").await.unwrap();
        run(&pool, &[0u8; 32], create_at("10:00", "inside@test.com"))
            .await
            .expect("inside the range");
    }
}
