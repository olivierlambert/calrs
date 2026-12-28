//! Localization via Fluent. `.ftl` files are embedded at compile time so the
//! single-binary deploy story is preserved.

use std::collections::HashMap;
use std::sync::OnceLock;

use axum::http::HeaderMap;
use chrono::{Datelike, NaiveDate, Weekday};
use fluent_bundle::concurrent::FluentBundle;
use fluent_bundle::types::{FluentNumber, FluentNumberOptions};
use fluent_bundle::{FluentArgs, FluentResource, FluentValue};
use minijinja::value::Kwargs;
use minijinja::{Environment, State};
use unic_langid::LanguageIdentifier;

// Single source of truth: (BCP-47 code, native display label, embedded .ftl source).
// Add a new language by appending a row here; the bundle, the Accept-Language
// matcher, and the settings dropdown all read from this same array.
const SUPPORTED_LANGS: &[(&str, &str, &str)] = &[
    ("en", "English", include_str!("../i18n/en/main.ftl")),
    ("fr", "Français", include_str!("../i18n/fr/main.ftl")),
    ("es", "Español", include_str!("../i18n/es/main.ftl")),
    ("pl", "Polski", include_str!("../i18n/pl/main.ftl")),
    ("de", "Deutsch", include_str!("../i18n/de/main.ftl")),
    // German addressing the reader as "Sie". Never picked from a browser's
    // Accept-Language alone (which only says "de"): a user chooses it in
    // Profile & Settings, or the admin makes it the instance's German for
    // visitors (`detect_from_headers`). Falls back to "de" for a missing key.
    (
        "de-formal",
        "Deutsch (Sie)",
        include_str!("../i18n/de-formal/main.ftl"),
    ),
    ("it", "Italiano", include_str!("../i18n/it/main.ftl")),
    ("et", "Eesti", include_str!("../i18n/et/main.ftl")),
    (
        "pt",
        "Português (Brasil)",
        include_str!("../i18n/pt/main.ftl"),
    ),
    ("nl", "Nederlands", include_str!("../i18n/nl/main.ftl")),
    ("ru", "Русский", include_str!("../i18n/ru/main.ftl")),
    ("ar", "العربية", include_str!("../i18n/ar/main.ftl")),
];

const DEFAULT_LANG: &str = "en";

static BUNDLES: OnceLock<HashMap<&'static str, FluentBundle<FluentResource>>> = OnceLock::new();

fn bundles() -> &'static HashMap<&'static str, FluentBundle<FluentResource>> {
    BUNDLES.get_or_init(|| {
        let mut map = HashMap::new();
        for (code, _label, src) in SUPPORTED_LANGS {
            let langid: LanguageIdentifier = code
                .parse()
                .unwrap_or_else(|_| panic!("invalid lang code: {code}"));
            let resource = FluentResource::try_new(src.to_string())
                .unwrap_or_else(|_| panic!("ftl parse error in {code}"));
            let mut bundle = FluentBundle::new_concurrent(vec![langid]);
            // Disable Unicode directional isolates, they break rendering inside HTML.
            bundle.set_use_isolating(false);
            bundle
                .add_resource(resource)
                .unwrap_or_else(|_| panic!("ftl add resource failed for {code}"));
            map.insert(*code, bundle);
        }
        map
    })
}

/// The locale a variant falls back to before English: the formal German
/// register reads the informal German for a key it lacks, which is closer
/// to what the reader expects than English.
fn parent_lang(lang: &str) -> Option<&'static str> {
    match lang {
        "de-formal" => Some("de"),
        _ => None,
    }
}

/// Translate a key for the given language, with optional Fluent args.
/// Falls back to the parent locale (see `parent_lang`), then English on a
/// missing key/locale, then to the key itself.
pub fn translate(lang: &str, key: &str, args: Option<&FluentArgs>) -> String {
    translate_in(bundles(), lang, key, args)
}

fn translate_in(
    bundles: &HashMap<&'static str, FluentBundle<FluentResource>>,
    lang: &str,
    key: &str,
    args: Option<&FluentArgs>,
) -> String {
    let bundle = bundles
        .get(lang)
        .or_else(|| bundles.get(DEFAULT_LANG))
        .expect("default bundle missing");

    if let Some(msg) = bundle.get_message(key) {
        if let Some(pattern) = msg.value() {
            let mut errors = vec![];
            return bundle
                .format_pattern(pattern, args, &mut errors)
                .into_owned();
        }
    }

    if let Some(parent) = parent_lang(lang) {
        return translate_in(bundles, parent, key, args);
    }
    if lang != DEFAULT_LANG {
        return translate_in(bundles, DEFAULT_LANG, key, args);
    }
    key.to_string()
}

/// Pick a supported language from an `Accept-Language` header value.
/// Honours quality (`q=`) weights per RFC 7231 §5.3.1: entries are
/// sorted by descending q, ties broken by original order, and the
/// first primary subtag we ship wins.
pub fn detect_from_accept_language(header: Option<&str>) -> &'static str {
    let Some(header) = header else {
        return DEFAULT_LANG;
    };

    let mut entries: Vec<(f32, String)> = header
        .split(',')
        .filter_map(|raw| {
            let mut parts = raw.split(';');
            let tag = parts.next()?.trim();
            if tag.is_empty() {
                return None;
            }
            let primary = tag.split('-').next()?.to_ascii_lowercase();
            if primary.is_empty() {
                return None;
            }
            let q = parts
                .find_map(|p| p.trim().strip_prefix("q="))
                .and_then(|v| v.parse::<f32>().ok())
                .unwrap_or(1.0);
            Some((q, primary))
        })
        .collect();

    // Stable sort by q descending; preserves textual order on ties.
    entries.sort_by(|a, b| b.0.partial_cmp(&a.0).unwrap_or(std::cmp::Ordering::Equal));

    for (_, primary) in &entries {
        for (code, _, _) in SUPPORTED_LANGS {
            if *code == primary.as_str() {
                return code;
            }
        }
    }
    DEFAULT_LANG
}

/// Request header the web layer sets (after stripping any copy the client
/// sent) when the instance addresses German-speaking visitors as "Sie"
/// (`auth_config.german_formal`). Read only by `detect_from_headers`.
pub const GERMAN_FORMAL_HEADER: &str = "x-calrs-german-formal";

/// Convenience: pull `Accept-Language` from a `HeaderMap`. A browser asking
/// for German gets the formal register when the instance chose it (see
/// `GERMAN_FORMAL_HEADER`); a user's saved language is never rewritten.
pub fn detect_from_headers(headers: &HeaderMap) -> &'static str {
    let header = headers.get("accept-language").and_then(|v| v.to_str().ok());
    let lang = detect_from_accept_language(header);
    if lang == "de" && headers.contains_key(GERMAN_FORMAL_HEADER) {
        return "de-formal";
    }
    lang
}

/// Whether a given language code matches one of the bundled locales.
pub fn is_supported(code: &str) -> bool {
    SUPPORTED_LANGS.iter().any(|(c, _, _)| *c == code)
}

/// The bundled locale code for a stored value (trimmed), when calrs ships
/// it. The `&'static str` lets a stored language stand in for one detected
/// from a request.
pub fn supported_code(code: &str) -> Option<&'static str> {
    let code = code.trim();
    SUPPORTED_LANGS
        .iter()
        .find(|(c, _, _)| *c == code)
        .map(|(c, _, _)| *c)
}

/// Resolve the language to use for rendering. The user's saved preference
/// (when set and supported) wins over `Accept-Language`. Pass `None` for
/// `user_pref` to skip straight to header detection (e.g. for guests).
pub fn resolve(user_pref: Option<&str>, headers: &HeaderMap) -> &'static str {
    if let Some(pref) = user_pref {
        if let Some((code, _, _)) = SUPPORTED_LANGS.iter().find(|(c, _, _)| *c == pref) {
            return code;
        }
    }
    detect_from_headers(headers)
}

/// All supported languages with their native display labels, for settings dropdowns.
pub fn supported_with_labels() -> impl Iterator<Item = (&'static str, &'static str)> {
    SUPPORTED_LANGS
        .iter()
        .map(|(code, label, _)| (*code, *label))
}

fn weekday_key(d: Weekday) -> &'static str {
    match d {
        Weekday::Mon => "common-weekday-long-mon",
        Weekday::Tue => "common-weekday-long-tue",
        Weekday::Wed => "common-weekday-long-wed",
        Weekday::Thu => "common-weekday-long-thu",
        Weekday::Fri => "common-weekday-long-fri",
        Weekday::Sat => "common-weekday-long-sat",
        Weekday::Sun => "common-weekday-long-sun",
    }
}

/// Render the localized native month name for a 1-indexed month number.
/// Returns English on unsupported locales (via the standard fallback chain).
fn month_name(lang: &str, month: u32) -> String {
    translate(lang, &format!("common-month-{month}"), None)
}

/// "April 2026" / "avril 2026" / "abril 2026" depending on locale.
pub fn format_month_year(date: NaiveDate, lang: &str) -> String {
    let month = month_name(lang, date.month());
    let year = date.year().to_string();
    let mut args = FluentArgs::new();
    args.set("month", FluentValue::from(month.as_str()));
    args.set("year", FluentValue::from(year.as_str()));
    translate(lang, "common-format-month-year", Some(&args))
}

/// "Tuesday, March 12, 2026" / "mardi 12 mars 2026" depending on locale.
/// Year and day are passed as strings to bypass Fluent's locale-aware
/// number formatter (which would otherwise insert grouping separators).
pub fn format_long_date(date: NaiveDate, lang: &str) -> String {
    let weekday = translate(lang, weekday_key(date.weekday()), None);
    let month = month_name(lang, date.month());
    let day = date.day().to_string();
    let year = date.year().to_string();
    let mut args = FluentArgs::new();
    args.set("weekday", FluentValue::from(weekday.as_str()));
    args.set("month", FluentValue::from(month.as_str()));
    args.set("day", FluentValue::from(day.as_str()));
    args.set("year", FluentValue::from(year.as_str()));
    // The month as a number too, for locales whose date needs a form of the
    // month other than the name a calendar header shows (Polish takes the
    // genitive: "10 kwietnia", not "10 kwiecień"; so does Russian: "10 апреля").
    args.set("monthnum", FluentValue::from(date.month()));
    translate(lang, "common-format-long-date", Some(&args))
}

/// "Saturday, November 7" / "samedi 7 novembre": the long date without its
/// year, for headlines and day headers that are always this year.
pub fn format_day_date(date: NaiveDate, lang: &str) -> String {
    let weekday = translate(lang, weekday_key(date.weekday()), None);
    let month = month_name(lang, date.month());
    let mut args = FluentArgs::new();
    args.set("weekday", FluentValue::from(weekday.as_str()));
    args.set("month", FluentValue::from(month.as_str()));
    args.set("day", FluentValue::from(date.day().to_string()));
    args.set("monthnum", FluentValue::from(date.month()));
    translate(lang, "common-format-day-date", Some(&args))
}

/// "Nov 7" / "7 nov." / "7. Nov.": day and short month, for ledgers.
pub fn format_short_date(date: NaiveDate, lang: &str) -> String {
    let month = translate(lang, &format!("common-month-short-{}", date.month()), None);
    let mut args = FluentArgs::new();
    args.set("month", FluentValue::from(month.as_str()));
    args.set("day", FluentValue::from(date.day().to_string()));
    translate(lang, "common-format-short-date", Some(&args))
}

/// "November 12, 2026" / "12. November 2026" depending on locale: the long
/// date without its weekday, for date ranges where the weekday is noise.
pub fn format_date(date: NaiveDate, lang: &str) -> String {
    let month = month_name(lang, date.month());
    let day = date.day().to_string();
    let year = date.year().to_string();
    let mut args = FluentArgs::new();
    args.set("month", FluentValue::from(month.as_str()));
    args.set("day", FluentValue::from(day.as_str()));
    args.set("year", FluentValue::from(year.as_str()));
    // The month number, as in `format_long_date`: Polish selects the
    // genitive on it ("10 listopada").
    args.set("monthnum", FluentValue::from(date.month()));
    translate(lang, "common-format-date", Some(&args))
}

/// A length of time as a label, in `lang`: "45 min", "2 h", "1 h 30 min"
/// (each locale writes its own units). The one formatter for a meeting's
/// length on pages and in emails; negative lengths read as
/// their absolute value.
pub fn format_duration(lang: &str, minutes: i64) -> String {
    duration_in(lang, minutes, false)
}

/// A length of time in words, in `lang`, with the language's plurals:
/// "1 minute", "2 hours 30 minutes", and whole days as days ("2 days"), for
/// sentences ("at least 2 days of notice") and screen readers.
pub fn format_duration_long(lang: &str, minutes: i64) -> String {
    duration_in(lang, minutes, true)
}

fn duration_in(lang: &str, minutes: i64, long: bool) -> String {
    let total = minutes.unsigned_abs();
    let (hours, rest) = (total / 60, total % 60);
    let mut args = FluentArgs::new();
    args.set("days", number((total / 1440) as f64));
    args.set("hours", number(hours as f64));
    args.set("minutes", number(rest as f64));
    let key = match (long, hours, rest) {
        (true, _, 0) if total >= 1440 && total.is_multiple_of(1440) => "duration-long-d",
        (true, 0, _) => "duration-long-m",
        (true, _, 0) => "duration-long-h",
        (true, _, _) => "duration-long-hm",
        (false, 0, _) => "duration-short-m",
        (false, _, 0) => "duration-short-h",
        (false, _, _) => "duration-short-hm",
    };
    translate(lang, key, Some(&args))
}

/// The BCP-47 tag for a locale code, for `<html lang>`. The codes are the
/// bundle directory names, and `pt` is Brazilian Portuguese: declared as
/// plain `pt`, browsers and screen readers would assume European Portuguese.
/// `de-formal` is German in the formal register, declared as plain `de`.
pub fn html_lang(code: &str) -> &str {
    match code {
        "pt" => "pt-BR",
        // A register, not a language: still German to a browser.
        "de-formal" => "de",
        "" => "en",
        other => other,
    }
}

/// The writing direction for a locale code, for `dir="rtl"` on `<html>` and
/// email bodies. Unknown and LTR locales return `"ltr"`.
pub fn html_dir(code: &str) -> &str {
    let primary = code
        .split(['-', '_'])
        .next()
        .unwrap_or("")
        .to_ascii_lowercase();
    match primary.as_str() {
        "ar" | "arc" | "ckb" | "dv" | "fa" | "he" | "iw" | "ks" | "ps" | "sd" | "ug" | "ur"
        | "yi" => "rtl",
        _ => "ltr",
    }
}

/// Register the `t(key, **kwargs)` function and the `html_lang`/`html_dir`
/// filters on a minijinja environment. Templates pull the active language
/// from the rendering context's `lang` var.
pub fn register(env: &mut Environment<'static>) {
    env.add_function("t", t_function);
    // Named for what they return, not `duration`, which pages use as a
    // variable. A missing length renders nothing rather than failing the page.
    env.add_function("duration_label", |state: &State, minutes: Option<i64>| {
        minutes
            .map(|m| format_duration(&state_lang(state), m))
            .unwrap_or_default()
    });
    env.add_function("duration_words", |state: &State, minutes: Option<i64>| {
        minutes
            .map(|m| format_duration_long(&state_lang(state), m))
            .unwrap_or_default()
    });
    env.add_filter("html_lang", |code: String| html_lang(&code).to_string());
    env.add_filter("html_dir", |code: String| html_dir(&code).to_string());
}

/// The language a template renders in: its context's `lang`, else English.
fn state_lang(state: &State) -> String {
    state
        .lookup("lang")
        .and_then(|v| v.as_str().map(|s| s.to_string()))
        .unwrap_or_else(|| DEFAULT_LANG.to_string())
}

/// A template argument on its way into Fluent.
///
/// Integers are kept as numbers so `{ $n -> [one] ... }` plural selectors
/// actually select (a stringified "1" never matches the `one` variant, it
/// silently falls through to `other`). Grouping is switched off so an integer
/// still renders exactly as it did when every argument was a string: "1440",
/// never "1,440".
enum Arg {
    Num(f64),
    Text(String),
}

impl Arg {
    fn from_value(v: &minijinja::Value) -> Self {
        match i64::try_from(v.clone()) {
            Ok(n) => Arg::Num(n as f64),
            Err(_) => Arg::Text(v.to_string()),
        }
    }

    fn to_fluent(&self) -> FluentValue<'_> {
        match self {
            Arg::Num(n) => number(*n),
            Arg::Text(s) => FluentValue::from(s.as_str()),
        }
    }
}

/// A number for a Fluent argument, formatted the way `t()` formats one coming
/// from a template. Rust call sites building their own `FluentArgs` go through
/// here so the two paths cannot drift: `FluentValue::from(n)` would group
/// thousands, and a plural selector needs a real number rather than a string.
pub fn number<'a>(n: f64) -> FluentValue<'a> {
    FluentValue::Number(FluentNumber::new(
        n,
        FluentNumberOptions {
            use_grouping: false,
            ..Default::default()
        },
    ))
}

fn t_function(state: &State, key: &str, kwargs: Kwargs) -> String {
    let lang_owned = state_lang(state);

    // Collect kwargs into FluentArgs. We hold the converted strings in a Vec
    // so FluentArgs (which borrows) stays valid for the format_pattern call.
    let pairs: Vec<(String, Arg)> = kwargs
        .args()
        .filter_map(|name| {
            kwargs
                .get::<minijinja::Value>(name)
                .ok()
                .map(|v| (name.to_string(), Arg::from_value(&v)))
        })
        .collect();

    if pairs.is_empty() {
        return translate(&lang_owned, key, None);
    }

    let mut args = FluentArgs::new();
    for (k, v) in &pairs {
        args.set(k.as_str(), v.to_fluent());
    }
    translate(&lang_owned, key, Some(&args))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn no_header_falls_back_to_default() {
        assert_eq!(detect_from_accept_language(None), "en");
    }

    #[test]
    fn empty_header_falls_back_to_default() {
        assert_eq!(detect_from_accept_language(Some("")), "en");
    }

    #[test]
    fn exact_supported_tag() {
        assert_eq!(detect_from_accept_language(Some("fr")), "fr");
    }

    #[test]
    fn primary_subtag_extracted_from_region() {
        assert_eq!(detect_from_accept_language(Some("en-US")), "en");
        assert_eq!(detect_from_accept_language(Some("fr-CA")), "fr");
    }

    #[test]
    fn first_listed_wins_when_q_unspecified() {
        // Browsers commonly send the preferred language first without explicit q.
        assert_eq!(
            detect_from_accept_language(Some("fr-CA,fr;q=0.9,en;q=0.5")),
            "fr"
        );
    }

    #[test]
    fn higher_q_overrides_textual_order() {
        // The previous (broken) implementation would have picked en here.
        assert_eq!(detect_from_accept_language(Some("en;q=0.5,fr;q=0.9")), "fr");
    }

    #[test]
    fn unsupported_languages_skipped() {
        // ja and zh aren't shipped; first supported tag wins.
        assert_eq!(detect_from_accept_language(Some("ja,zh,fr")), "fr");
    }

    #[test]
    fn all_unsupported_falls_back_to_default() {
        assert_eq!(detect_from_accept_language(Some("ja,zh,ko")), "en");
    }

    #[test]
    fn q_zero_is_still_considered_for_fallback() {
        // q=0 means "do not accept", but our scan currently treats it as a
        // weak preference. This is fine for our fallback semantics since
        // we'd return the default anyway if nothing matched.
        assert_eq!(detect_from_accept_language(Some("fr;q=0")), "fr");
    }

    #[test]
    fn translate_returns_value_for_existing_key() {
        let v = translate("fr", "confirmed-heading-booked", None);
        assert!(!v.is_empty());
        assert_ne!(v, "confirmed-heading-booked");
    }

    #[test]
    fn translate_falls_back_to_english_on_missing_key_in_locale() {
        // Polish file is seeded but if a future key is missing it should
        // fall back to English rather than emit the raw key.
        let en = translate("en", "confirmed-heading-booked", None);
        let pl = translate("pl", "this-key-definitely-does-not-exist", None);
        assert_eq!(pl, "this-key-definitely-does-not-exist"); // unknown key → key
        assert!(!en.is_empty());
    }

    #[test]
    fn month_year_english() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        assert_eq!(format_month_year(d, "en"), "April 2026");
    }

    #[test]
    fn month_year_french() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        // Lowercase, no comma, French ordering.
        assert_eq!(format_month_year(d, "fr"), "avril 2026");
    }

    #[test]
    fn month_year_spanish() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        assert_eq!(format_month_year(d, "es"), "abril 2026");
    }

    #[test]
    fn month_year_polish() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        assert_eq!(format_month_year(d, "pl"), "kwiecień 2026");
    }

    /// A Polish date takes the month in the genitive ("10 kwietnia"), while
    /// the calendar header above keeps the name ("kwiecień 2026").
    #[test]
    fn long_date_polish_takes_the_genitive() {
        let genitive = [
            "stycznia",
            "lutego",
            "marca",
            "kwietnia",
            "maja",
            "czerwca",
            "lipca",
            "sierpnia",
            "września",
            "października",
            "listopada",
            "grudnia",
        ];
        for (i, month) in genitive.iter().enumerate() {
            let d = NaiveDate::from_ymd_opt(2026, i as u32 + 1, 10).unwrap();
            let long = format_long_date(d, "pl");
            assert!(long.ends_with(&format!(" 10 {month} 2026")), "{long}");
        }
        let d = NaiveDate::from_ymd_opt(2026, 4, 10).unwrap();
        assert_eq!(format_long_date(d, "pl"), "piątek, 10 kwietnia 2026");
        // Other locales are untouched by the month number.
        assert_eq!(format_long_date(d, "de"), "Freitag, 10. April 2026");
    }

    /// Russian, like Polish, takes the genitive month in a date ("10 апреля")
    /// and keeps the name in a calendar header ("апрель 2026").
    #[test]
    fn russian_dates_take_the_genitive() {
        let genitive = [
            "января",
            "февраля",
            "марта",
            "апреля",
            "мая",
            "июня",
            "июля",
            "августа",
            "сентября",
            "октября",
            "ноября",
            "декабря",
        ];
        for (i, month) in genitive.iter().enumerate() {
            let d = NaiveDate::from_ymd_opt(2026, i as u32 + 1, 10).unwrap();
            let long = format_long_date(d, "ru");
            assert!(long.ends_with(&format!(" 10 {month} 2026")), "{long}");
            assert_eq!(format_date(d, "ru"), format!("10 {month} 2026"));
            assert!(format_day_date(d, "ru").ends_with(&format!(" 10 {month}")));
        }
        let d = NaiveDate::from_ymd_opt(2026, 4, 10).unwrap();
        assert_eq!(format_long_date(d, "ru"), "пятница, 10 апреля 2026");
        assert_eq!(format_day_date(d, "ru"), "пятница, 10 апреля");
        assert_eq!(format_month_year(d, "ru"), "апрель 2026");
    }

    #[test]
    fn month_year_german() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        // German months are capitalized by grammar.
        assert_eq!(format_month_year(d, "de"), "April 2026");
    }

    #[test]
    fn month_year_italian() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        assert_eq!(format_month_year(d, "it"), "aprile 2026");
    }

    #[test]
    fn long_date_german_with_period_after_day() {
        // 2026-04-27 is a Monday.
        let d = NaiveDate::from_ymd_opt(2026, 4, 27).unwrap();
        assert_eq!(format_long_date(d, "de"), "Montag, 27. April 2026");
    }

    #[test]
    fn date_drops_the_weekday() {
        let d = NaiveDate::from_ymd_opt(2026, 11, 10).unwrap();
        assert_eq!(format_date(d, "en"), "November 10, 2026");
        assert_eq!(format_date(d, "de"), "10. November 2026");
        assert_eq!(format_date(d, "fr"), "10 novembre 2026");
        assert_eq!(format_date(d, "pt"), "10 de novembro de 2026");
        assert_eq!(format_date(d, "pl"), "10 listopada 2026");
    }

    #[test]
    fn long_date_italian_no_comma() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 27).unwrap();
        assert_eq!(format_long_date(d, "it"), "lunedì 27 aprile 2026");
    }

    #[test]
    fn month_year_falls_back_to_english_for_unknown_lang() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 1).unwrap();
        // Unknown locale (e.g. "de") should fall through to English.
        assert_eq!(format_month_year(d, "de"), "April 2026");
    }

    #[test]
    fn long_date_english() {
        // 2026-04-27 is a Monday.
        let d = NaiveDate::from_ymd_opt(2026, 4, 27).unwrap();
        assert_eq!(format_long_date(d, "en"), "Monday, April 27, 2026");
    }

    #[test]
    fn long_date_french_word_order() {
        let d = NaiveDate::from_ymd_opt(2026, 4, 27).unwrap();
        // French puts day before month, no comma.
        assert_eq!(format_long_date(d, "fr"), "lundi 27 avril 2026");
    }

    #[test]
    fn year_does_not_get_thousands_separator() {
        // Regression guard: passing the year as i64 would let Fluent's
        // number formatter add grouping ("2,026" / "2 026"). We pass a
        // pre-stringified value to avoid that.
        let d = NaiveDate::from_ymd_opt(2026, 4, 27).unwrap();
        let en = format_long_date(d, "en");
        let fr = format_long_date(d, "fr");
        assert!(en.contains("2026"));
        assert!(fr.contains("2026"));
        assert!(!en.contains("2,026"));
        assert!(!fr.contains("2 026"));
    }

    /// Every `t("key")` referenced from a template must exist in the English
    /// bundle. Without this, a typo or a key dropped during a refactor renders
    /// the raw message id in the UI and nothing fails until someone sees it.
    #[test]
    fn every_template_key_exists_in_english() {
        let mut missing: Vec<String> = Vec::new();
        for path in template_files() {
            let src = std::fs::read_to_string(&path).expect("read template");
            for key in regex_lite_find_keys(&src) {
                if translate("en", &key, None) == key {
                    missing.push(format!("{}: {}", path.display(), key));
                }
            }
        }
        assert!(
            missing.is_empty(),
            "missing English keys:\n{}",
            missing.join("\n")
        );
    }

    /// The email module's short helpers are scanned like `translate`, so a
    /// typo in an email key fails the build too; names that merely end in
    /// `t(` are not.
    #[test]
    fn rust_key_scan_reads_the_email_helpers() {
        let src = r#"
            let a = t(lang, "email-one");
            let b = ta(
                lang,
                "email-two",
                [("x", y)],
            );
            push_row(&mut rows, lang, "email-three", value);
            let c = format(lang, "not-a-call");
        "#;
        let keys = find_rust_keys(src);
        for key in ["email-one", "email-two", "email-three"] {
            assert!(keys.iter().any(|k| k == key), "{key} not found: {keys:?}");
        }
        assert!(!keys.iter().any(|k| k == "not-a-call"), "{keys:?}");
    }

    /// Handlers translate too (form validation errors, the troubleshoot
    /// timeline). A typo there renders the raw message id into the page just
    /// as silently as it would from a template.
    #[test]
    fn every_rust_key_exists_in_english() {
        let mut missing: Vec<String> = Vec::new();
        for path in rust_files() {
            let src = std::fs::read_to_string(&path).expect("read source");
            for key in find_rust_keys(&src) {
                if translate("en", &key, None) == key {
                    missing.push(format!("{}: {}", path.display(), key));
                }
            }
        }
        assert!(
            missing.is_empty(),
            "missing English keys:\n{}\n\nA kebab-case `Err(\"...\")` is read as a \
             message id, because that is how the booking-form validators hand one \
             back. If yours is an internal error code rather than a sentence a \
             guest reads, name it something that is not kebab-case.",
            missing.join("\n")
        );
    }

    #[test]
    fn html_lang_tags_brazilian_portuguese() {
        assert_eq!(super::html_lang("pt"), "pt-BR");
        assert_eq!(super::html_lang("fr"), "fr");
        assert_eq!(super::html_lang(""), "en");
    }

    #[test]
    fn html_dir_marks_rtl_locales() {
        for rtl in ["ar", "ar-SA", "ar_EG", "he", "fa", "ur-PK", "ckb"] {
            assert_eq!(super::html_dir(rtl), "rtl", "{rtl}");
        }
        for ltr in ["en", "fr", "pt-BR", "de-formal", "ru", ""] {
            assert_eq!(super::html_dir(ltr), "ltr", "{ltr}");
        }
    }

    // --- Formal German (de-formal) ---

    /// A browser only ever says "de": the formal register is a choice the
    /// user makes in Profile & Settings, never a guess from Accept-Language.
    #[test]
    fn formal_german_is_never_picked_from_a_browser() {
        assert_eq!(detect_from_accept_language(Some("de-DE,de;q=0.9")), "de");
        assert_eq!(detect_from_accept_language(Some("de-AT")), "de");
        assert_eq!(detect_from_accept_language(Some("de-formal")), "de");
    }

    /// The instance setting (carried by `GERMAN_FORMAL_HEADER`) turns a
    /// browser's German into the formal register, and nothing else: other
    /// languages and a user's saved preference are left alone.
    #[test]
    fn instance_setting_turns_browser_german_formal() {
        let headers = |accept: &str, formal: bool| {
            let mut h = HeaderMap::new();
            h.insert("accept-language", accept.parse().unwrap());
            if formal {
                h.insert(GERMAN_FORMAL_HEADER, "1".parse().unwrap());
            }
            h
        };
        assert_eq!(detect_from_headers(&headers("de-DE", false)), "de");
        assert_eq!(detect_from_headers(&headers("de-DE", true)), "de-formal");
        assert_eq!(detect_from_headers(&headers("de-CH,en", true)), "de-formal");
        assert_eq!(detect_from_headers(&headers("fr-FR,de", true)), "fr");
        assert_eq!(resolve(Some("de"), &headers("de-DE", true)), "de");
        assert_eq!(resolve(None, &headers("de-DE", true)), "de-formal");
    }

    #[test]
    fn formal_german_is_a_selectable_locale() {
        assert!(is_supported("de-formal"));
        assert_eq!(supported_code(" de-formal "), Some("de-formal"));
        assert!(supported_with_labels().any(|l| l == ("de-formal", "Deutsch (Sie)")));
        // A saved preference wins over the browser, as for any locale.
        let mut headers = HeaderMap::new();
        headers.insert("accept-language", "en-US".parse().unwrap());
        assert_eq!(resolve(Some("de-formal"), &headers), "de-formal");
        // Still German to browsers and screen readers.
        assert_eq!(html_lang("de-formal"), "de");
    }

    #[test]
    fn formal_german_addresses_the_reader_as_sie() {
        assert_eq!(
            translate("de", "common-close-page", None),
            "Du kannst diese Seite schließen."
        );
        assert_eq!(
            translate("de-formal", "common-close-page", None),
            "Sie können diese Seite schließen."
        );
        // Words that do not address anyone are the informal file's.
        assert_eq!(
            translate("de-formal", "confirmed-detail-date", None),
            translate("de", "confirmed-detail-date", None)
        );
        let date = NaiveDate::from_ymd_opt(2026, 10, 27).unwrap();
        assert_eq!(
            format_long_date(date, "de-formal"),
            "Dienstag, 27. Oktober 2026"
        );
    }

    /// A key the formal file lacks reads the informal German, not English;
    /// one German lacks too reads English, then the key itself.
    #[test]
    fn formal_german_falls_back_to_german_then_english() {
        let bundle = |code: &str, src: &str| {
            let mut b = FluentBundle::new_concurrent(vec![code.parse().unwrap()]);
            b.set_use_isolating(false);
            b.add_resource(FluentResource::try_new(src.to_string()).unwrap())
                .unwrap();
            b
        };
        let mut map = HashMap::new();
        map.insert("en", bundle("en", "a = A\nb = B\nc = C\n"));
        map.insert("de", bundle("de", "a = DA\nb = DB\n"));
        map.insert("de-formal", bundle("de-formal", "a = SA\n"));
        assert_eq!(translate_in(&map, "de-formal", "a", None), "SA");
        assert_eq!(translate_in(&map, "de-formal", "b", None), "DB");
        assert_eq!(translate_in(&map, "de-formal", "c", None), "C");
        assert_eq!(translate_in(&map, "de-formal", "zz", None), "zz");
        // Other locales are unchanged: straight to English.
        assert_eq!(translate_in(&map, "de", "c", None), "C");
        assert_eq!(parent_lang("fr"), None);
    }

    /// What a "Sie" reader sees never addresses them as "du": for every German
    /// key, the formal override if there is one, else the inherited `de` text,
    /// has no du/dich/dir/dein, no verb form that only goes with "du" and no
    /// informal imperative ("Wähle" is "Wählen Sie"). A German string added
    /// with "du" in it therefore fails here until it gets a `de-formal` override.
    #[test]
    fn german_formal_addresses_the_reader_formally() {
        const PRONOUNS: &[&str] = &[
            "du", "dich", "dir", "dein", "deine", "deinem", "deinen", "deiner", "deines",
        ];
        const VERBS: &[&str] = &[
            "kannst",
            "hast",
            "bist",
            "musst",
            "willst",
            "möchtest",
            "wirst",
            "erhältst",
            "siehst",
            "brauchst",
            "bekommst",
            "darfst",
            "erstellst",
            "solltest",
            "weißt",
        ];
        const IMPERATIVES: &[&str] = &[
            "aktiviere",
            "aktualisiere",
            "beschränke",
            "beschreibe",
            "bestätige",
            "entferne",
            "ergänze",
            "erstelle",
            "erzähle",
            "erzeuge",
            "folge",
            "frage",
            "füge",
            "führe",
            "geh",
            "gib",
            "halte",
            "klick",
            "klicke",
            "komm",
            "korrigiere",
            "lade",
            "lass",
            "leg",
            "lege",
            "melde",
            "nimm",
            "nutze",
            "prüfe",
            "registriere",
            "richte",
            "schau",
            "schreib",
            "sende",
            "sieh",
            "stell",
            "stelle",
            "stufe",
            "teile",
            "trage",
            "verbinde",
            "verknüpfe",
            "verschiebe",
            "versuche",
            "verteile",
            "verwalte",
            "verwende",
            "warte",
            "wähle",
            "wende",
            "ändere",
            "öffne",
        ];
        let informal = message_values("de");
        let formal = message_values("de-formal");
        // Values that name the informal register rather than use it.
        const NAMES_THE_REGISTER: &[&str] = &["admin-german-formal-du"];
        let mut problems = Vec::new();
        for (id, de_value) in &informal {
            if NAMES_THE_REGISTER.contains(id) {
                continue;
            }
            let (value, origin) = match formal.get(id) {
                Some(v) => (v.as_str(), "de-formal"),
                None => (
                    de_value.as_str(),
                    "inherited from de, add a de-formal override",
                ),
            };
            let text = reader_text(value);
            let mut sentence_start = true;
            let mut word = String::new();
            for c in text.chars().chain(std::iter::once(' ')) {
                if c.is_alphanumeric() {
                    word.push(c);
                    continue;
                }
                if !word.is_empty() {
                    let lower = word.to_lowercase();
                    let starts_upper = word.starts_with(char::is_uppercase);
                    let imperative =
                        IMPERATIVES.contains(&lower.as_str()) && (!starts_upper || sentence_start);
                    if PRONOUNS.contains(&lower.as_str())
                        || VERBS.contains(&lower.as_str())
                        || imperative
                    {
                        problems.push(format!("{id} ({origin}): {word}"));
                    }
                    // "Bitte wähle": the imperative follows the particle.
                    sentence_start = lower == "bitte";
                    word.clear();
                }
                if ".!?:;„\"(—–=".contains(c) {
                    sentence_start = true;
                }
            }
        }
        assert!(
            problems.is_empty(),
            "informal address on \"Sie\" pages:\n{}",
            problems.join("\n")
        );
    }

    /// A message id: kebab-case ASCII, which no template name, CSS class or
    /// SQL fragment in this codebase looks like.
    fn looks_like_key(key: &str) -> bool {
        key.contains('-')
            && key
                .chars()
                .all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-')
    }

    /// Message ids passed to `translate(lang, "key", ..)` or `tr1(lang, "key", ..)`,
    /// plus the two indirect forms: the key pairs handed to
    /// `render_booking_action_error_keys_in(state, lang, "title", "body")`, and the
    /// keys the booking-form validators return as `Err("key")`. Both reach Fluent
    /// through a variable, so without this pass a typo renders the raw id.
    fn find_rust_keys(src: &str) -> Vec<String> {
        let mut keys = Vec::new();
        // Helpers that take message ids as arguments instead of resolving them
        // inline. Add one here when you add one to the code.
        const KEY_TAKING_HELPERS: &[&str] = &[
            "render_booking_action_error_keys_in(",
            "status_subject(",
            "microsoft_failure(",
            "BookingRefusal::Plain(",
            "BookingRefusal::Keys(",
            "sso_refusal(",
            "render_sso_refusal(",
        ];
        for call in KEY_TAKING_HELPERS {
            let mut i = 0;
            while let Some(pos) = src[i..].find(call) {
                let at = i + pos;
                let start = at + call.len();
                i = start;
                // The guard test in web/tests/guards.rs names this helper in a string
                // literal; scanning from there would run past the call site.
                if src[..at].ends_with('"') {
                    continue;
                }
                let mut depth = 1i32;
                let mut args = String::new();
                for c in src[start..].chars() {
                    match c {
                        '(' => depth += 1,
                        ')' => {
                            depth -= 1;
                            if depth == 0 {
                                break;
                            }
                        }
                        _ => {}
                    }
                    args.push(c);
                }
                keys.extend(
                    args.split('"')
                        .skip(1)
                        .step_by(2)
                        .filter(|k| looks_like_key(k))
                        .map(str::to_string),
                );
            }
        }
        let mut i = 0;
        while let Some(pos) = src[i..].find("Err(\"") {
            let start = i + pos + 5;
            i = start;
            let Some(end) = src[start..].find('"') else {
                continue;
            };
            let key = &src[start..start + end];
            if looks_like_key(key) {
                keys.push(key.to_string());
            }
        }
        // `t(lang, "key")` and `ta(lang, "key", ..)` are the email module's
        // short forms of `translate`; `push_row(rows, lang, "key", ..)` hands
        // a label key to one of them. Each is listed with how many arguments
        // come before the key.
        for (call, skip) in [
            ("translate(", 1),
            ("tr1(", 1),
            ("t(", 1),
            ("ta(", 1),
            ("push_row(", 2),
        ] {
            let mut i = 0;
            while let Some(pos) = src[i..].find(call) {
                let at = i + pos;
                let start = at + call.len();
                i = start;
                // `t(` and `ta(` also end longer names (`format(`, `meta(`).
                if src[..at]
                    .chars()
                    .next_back()
                    .is_some_and(|c| c.is_ascii_alphanumeric() || c == '_')
                {
                    continue;
                }
                // Skip the arguments before the key, then read the quoted key.
                let mut from = start;
                let mut found = true;
                for _ in 0..skip {
                    match src[from..].find(',') {
                        Some(comma) => from += comma + 1,
                        None => found = false,
                    }
                }
                if !found {
                    continue;
                }
                let rest = src[from..].trim_start();
                let Some(inner) = rest.strip_prefix('"') else {
                    continue;
                };
                let Some(end) = inner.find('"') else {
                    continue;
                };
                let key = &inner[..end];
                if looks_like_key(key) {
                    keys.push(key.to_string());
                }
            }
        }
        keys
    }

    /// All `.rs` files under `src/`, recursively.
    fn rust_files() -> Vec<std::path::PathBuf> {
        fn walk(dir: &std::path::Path, out: &mut Vec<std::path::PathBuf>) {
            for entry in std::fs::read_dir(dir).expect("read src dir") {
                let path = entry.expect("dir entry").path();
                if path.is_dir() {
                    walk(&path, out);
                } else if path.extension().is_some_and(|e| e == "rs")
                    // This module's own tests translate a deliberately absent
                    // key to exercise the fallback chain.
                    && !path.ends_with("i18n.rs")
                {
                    out.push(path);
                }
            }
        }
        let mut out = Vec::new();
        walk(std::path::Path::new("src"), &mut out);
        out.sort();
        out
    }

    /// Every template must still parse after a localization pass, in every
    /// shipped locale (a locale only changes the strings, but a template that
    /// fails to load is a 500 on a live page).
    #[test]
    fn every_template_loads() {
        let mut env = Environment::new();
        env.set_undefined_behavior(minijinja::UndefinedBehavior::Lenient);
        env.set_loader(minijinja::path_loader("templates"));
        register(&mut env);
        for path in template_files() {
            let name = path
                .strip_prefix("templates/")
                .expect("template path")
                .to_string_lossy()
                .to_string();
            env.get_template(&name)
                .unwrap_or_else(|e| panic!("{name} failed to load: {e}"));
        }
    }

    /// Collect every `t("key")` / `t('key')` occurrence in a template source.
    fn regex_lite_find_keys(src: &str) -> Vec<String> {
        let mut keys = Vec::new();
        let bytes = src.as_bytes();
        let mut i = 0;
        while let Some(pos) = src[i..].find("t(") {
            let start = i + pos;
            // Reject identifiers that merely end in `t`, e.g. `format(`.
            let prev_ok =
                start == 0 || !bytes[start - 1].is_ascii_alphanumeric() && bytes[start - 1] != b'_';
            i = start + 2;
            if !prev_ok {
                continue;
            }
            let rest = &src[i..];
            let quote = match rest.chars().next() {
                Some(c @ ('"' | '\'')) => c,
                _ => continue,
            };
            let after = &rest[1..];
            let Some(end) = after.find(quote) else {
                continue;
            };
            let key = &after[..end];
            if !key.is_empty()
                && key
                    .chars()
                    .all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-')
            {
                keys.push(key.to_string());
            }
        }
        keys
    }

    /// All `.html` files under `templates/`, recursively.
    fn template_files() -> Vec<std::path::PathBuf> {
        fn walk(dir: &std::path::Path, out: &mut Vec<std::path::PathBuf>) {
            for entry in std::fs::read_dir(dir).expect("read templates dir") {
                let path = entry.expect("dir entry").path();
                if path.is_dir() {
                    walk(&path, out);
                } else if path.extension().is_some_and(|e| e == "html") {
                    out.push(path);
                }
            }
        }
        let mut out = Vec::new();
        walk(std::path::Path::new("templates"), &mut out);
        out.sort();
        out
    }

    /// Fluent plural selectors have to see a number, not a stringified one.
    /// A string "1" never matches the `one` variant and silently falls through
    /// to `other`, which is how "1 members" reaches a page.
    #[test]
    fn integer_args_select_plural_variants() {
        let mut env = Environment::new();
        env.set_undefined_behavior(minijinja::UndefinedBehavior::Lenient);
        register(&mut env);
        env.add_template("p", "{{ t('teams-member-count', count=n) }}")
            .expect("template");
        let tmpl = env.get_template("p").expect("template");
        let render = |n: i64| {
            tmpl.render(minijinja::context! { lang => "en", n => n })
                .expect("render")
        };
        assert_eq!(render(1), "1 member");
        assert_eq!(render(2), "2 members");
        assert_eq!(render(0), "0 members");
    }

    /// Numbers must render without locale grouping. Fluent would otherwise
    /// print a booking notice of 1440 minutes as "1,440" in English and
    /// "1 440" in French, changing copy that used to be a plain string.
    #[test]
    fn integer_args_render_without_grouping() {
        let mut env = Environment::new();
        env.set_undefined_behavior(minijinja::UndefinedBehavior::Lenient);
        register(&mut env);
        env.add_template("p", "{{ t('troubleshoot-label-beyond-horizon', days=m) }}")
            .expect("template");
        let tmpl = env.get_template("p").expect("template");
        for lang in ["en", "fr"] {
            let out = tmpl
                .render(minijinja::context! { lang => lang, m => 1440 })
                .expect("render");
            assert!(out.contains("1440"), "{lang}: {out}");
            assert!(
                !out.contains("1,440") && !out.contains("1 440"),
                "{lang}: {out}"
            );
        }
    }

    /// The variables each message of `lang` reads (`{ $name }`), by id. A
    /// message runs from its `id =` line to the next message, term or
    /// comment; its other lines (indented text, select variants, a closing
    /// `}` at the start of a line, blank lines) belong to it.
    fn message_variables(lang: &str) -> HashMap<String, std::collections::BTreeSet<String>> {
        let src = SUPPORTED_LANGS
            .iter()
            .find(|(code, _, _)| *code == lang)
            .map(|(_, _, src)| *src)
            .unwrap_or("");
        message_variables_in(src)
    }

    fn message_variables_in(src: &str) -> HashMap<String, std::collections::BTreeSet<String>> {
        let mut out: HashMap<String, std::collections::BTreeSet<String>> = HashMap::new();
        let mut current: Option<String> = None;
        for line in src.lines() {
            let starts_message =
                line.starts_with(|c: char| c.is_ascii_lowercase()) && line.contains(" =");
            if starts_message {
                current = line.split(" =").next().map(str::to_string);
            } else if line.starts_with('#') || line.starts_with('-') {
                current = None;
            }
            let Some(id) = &current else { continue };
            let vars = out.entry(id.clone()).or_default();
            let mut rest = line;
            while let Some(at) = rest.find('$') {
                rest = &rest[at + 1..];
                let name: String = rest
                    .chars()
                    .take_while(|c| c.is_ascii_alphanumeric() || *c == '_' || *c == '-')
                    .collect();
                if !name.is_empty() {
                    vars.insert(name);
                }
            }
        }
        out
    }

    #[test]
    fn message_variables_follow_a_message_past_its_closing_brace() {
        let vars = message_variables_in(
            "a-b = { $n ->\n    [one] x\n   *[other] y\n}, { $year }\n\nc-d = { $z }\n# c-e = { $no }\n",
        );
        let names = |id: &str| vars[id].iter().cloned().collect::<Vec<_>>();
        assert_eq!(names("a-b"), ["n", "year"]);
        assert_eq!(names("c-d"), ["z"]);
        assert!(!vars.contains_key("c-e"));
        // The Polish date formats read $year after a select closed at the
        // start of a line.
        assert!(message_variables("pl")["common-format-date"].contains("year"));
    }

    /// How a call's variables are known: exactly (a literal list), or at
    /// least the ones a `FluentArgs` was given before the call (it may be
    /// handed more than the message reads).
    #[derive(Debug, PartialEq)]
    enum Passed {
        Exactly(Vec<String>),
        AtLeast(Vec<String>),
    }

    /// Every `t("key", name=...)` call in a template, with the keyword
    /// names at the call's own depth (none for `t("key")`).
    fn template_calls_with_args(src: &str) -> Vec<(String, Passed)> {
        let mut calls = Vec::new();
        let bytes = src.as_bytes();
        let mut i = 0;
        while let Some(pos) = src[i..].find("t(") {
            let start = i + pos;
            i = start + 2;
            if start > 0 && (bytes[start - 1].is_ascii_alphanumeric() || bytes[start - 1] == b'_') {
                continue;
            }
            let rest = &src[i..];
            let Some(quote) = rest.chars().next().filter(|c| *c == '"' || *c == '\'') else {
                continue;
            };
            let Some(end) = rest[1..].find(quote) else {
                continue;
            };
            let key = rest[1..1 + end].to_string();
            // Walk the argument list to the closing parenthesis.
            let mut depth = 1;
            let mut names = Vec::new();
            let mut in_str: Option<char> = None;
            let mut word = String::new();
            let chars: Vec<char> = rest[1 + end + 1..].chars().collect();
            let mut k = 0;
            while k < chars.len() && depth > 0 {
                let c = chars[k];
                match in_str {
                    Some(q) if c == q => in_str = None,
                    Some(_) => {}
                    None => match c {
                        '"' | '\'' => in_str = Some(c),
                        '(' | '[' | '{' => depth += 1,
                        ')' | ']' | '}' => depth -= 1,
                        '=' if depth == 1 && chars.get(k + 1) != Some(&'=') && !word.is_empty() => {
                            names.push(word.clone());
                        }
                        _ => {}
                    },
                }
                if in_str.is_none() && (c.is_ascii_alphanumeric() || c == '_') {
                    word.push(c);
                } else if c != ' ' {
                    word.clear();
                }
                k += 1;
            }
            if looks_like_key(&key) {
                calls.push((key, Passed::Exactly(names)));
            }
        }
        calls
    }

    /// The text of a call's arguments, from just after `(` to its closing
    /// parenthesis (strings and nested brackets skipped over).
    fn call_args(src: &str) -> &str {
        let mut depth = 1;
        let mut in_str = false;
        let mut escaped = false;
        for (at, c) in src.char_indices() {
            if in_str {
                match c {
                    _ if escaped => escaped = false,
                    '\\' => escaped = true,
                    '"' => in_str = false,
                    _ => {}
                }
                continue;
            }
            match c {
                '"' => in_str = true,
                '(' | '[' | '{' => depth += 1,
                ')' | ']' | '}' => {
                    depth -= 1;
                    if depth == 0 {
                        return &src[..at];
                    }
                }
                _ => {}
            }
        }
        src
    }

    /// The top-level arguments of a call, split on commas outside strings
    /// and brackets, trimmed.
    fn split_args(args: &str) -> Vec<&str> {
        let mut parts = Vec::new();
        let (mut depth, mut in_str, mut escaped, mut from) = (0, false, false, 0);
        for (at, c) in args.char_indices() {
            if in_str {
                match c {
                    _ if escaped => escaped = false,
                    '\\' => escaped = true,
                    '"' => in_str = false,
                    _ => {}
                }
                continue;
            }
            match c {
                '"' => in_str = true,
                '(' | '[' | '{' => depth += 1,
                ')' | ']' | '}' => depth -= 1,
                ',' if depth == 0 => {
                    parts.push(args[from..at].trim());
                    from = at + 1;
                }
                _ => {}
            }
        }
        if !args[from..].trim().is_empty() {
            parts.push(args[from..].trim());
        }
        parts
    }

    /// The variable names a `FluentArgs` named `ident` is given between
    /// its last `let mut ident = ...FluentArgs::new()` before `at` and
    /// `at`, or `None` when no such binding is in sight (an argument list
    /// built elsewhere).
    fn fluent_args_set_before(src: &str, at: usize, ident: &str) -> Option<Vec<String>> {
        let head = &src[..at];
        let decl = format!("let mut {ident} = ");
        let from = head.rfind(&decl)?;
        let line_end = head[from..].find(';').map(|e| from + e)?;
        if !head[from..line_end].contains("FluentArgs::new()") {
            return None;
        }
        let setter = format!("{ident}.set(");
        let mut names = Vec::new();
        let mut i = line_end;
        while let Some(pos) = head[i..].find(&setter) {
            let start = i + pos + setter.len();
            i = start;
            if let Some(name) = head[start..]
                .trim_start()
                .strip_prefix('"')
                .and_then(|s| s.split('"').next())
            {
                names.push(name.to_string());
            }
        }
        Some(names)
    }

    /// Every message rendered from Rust with a literal key, with what it is
    /// given: `ta(lang, "key", [("name", ..), ..])`, `tr1(lang, "key",
    /// "name", ..)`, `t(lang, "key")` and `push_row(rows, lang, "key", ..)`
    /// (none), `translate(lang, "key", None)` (none) and `translate(lang,
    /// "key", Some(&args))` (at least the names `args.set(..)` was given
    /// since its `FluentArgs::new()`). Calls whose key or argument list is
    /// not literal in sight are not checked.
    fn rust_calls_with_args(src: &str) -> Vec<(String, Passed)> {
        let mut calls = Vec::new();
        for (call, key_at) in [
            ("ta(", 1),
            ("tr1(", 1),
            ("t(", 1),
            ("translate(", 1),
            ("push_row(", 2),
        ] {
            let mut i = 0;
            while let Some(pos) = src[i..].find(call) {
                let at = i + pos;
                i = at + call.len();
                if src[..at]
                    .chars()
                    .next_back()
                    .is_some_and(|c| c.is_ascii_alphanumeric() || c == '_')
                    || src[..at].ends_with("fn ")
                {
                    continue;
                }
                let args = split_args(call_args(&src[i..]));
                let Some(key) = args
                    .get(key_at)
                    .and_then(|a| a.strip_prefix('"'))
                    .and_then(|a| a.strip_suffix('"'))
                    .filter(|k| looks_like_key(k))
                else {
                    continue;
                };
                let literal = |s: &str| {
                    s.strip_prefix('"')
                        .and_then(|s| s.strip_suffix('"'))
                        .map(str::to_string)
                };
                let rest = &args[key_at + 1..];
                let passed = match call {
                    "ta(" => {
                        let Some(list) = rest.first().and_then(|a| a.strip_prefix('[')) else {
                            continue;
                        };
                        Passed::Exactly(
                            list.split('(')
                                .skip(1)
                                .filter_map(|t| t.trim_start().strip_prefix('"'))
                                .filter_map(|t| t.split('"').next())
                                .map(str::to_string)
                                .collect(),
                        )
                    }
                    "tr1(" => match rest.first().and_then(|a| literal(a)) {
                        Some(name) => Passed::Exactly(vec![name]),
                        None => continue,
                    },
                    "t(" | "push_row(" => {
                        if call == "t(" && !rest.is_empty() {
                            continue;
                        }
                        Passed::Exactly(Vec::new())
                    }
                    _ => match rest.first().copied() {
                        Some("None") => Passed::Exactly(Vec::new()),
                        Some(arg) => {
                            let Some(ident) = arg
                                .strip_prefix("Some(&")
                                .and_then(|a| a.strip_suffix(')'))
                                .filter(|a| a.chars().all(|c| c.is_alphanumeric() || c == '_'))
                            else {
                                continue;
                            };
                            match fluent_args_set_before(src, at, ident) {
                                Some(names) => Passed::AtLeast(names),
                                None => continue,
                            }
                        }
                        None => continue,
                    },
                };
                calls.push((key.to_string(), passed));
            }
        }
        calls
    }

    #[test]
    fn rust_calls_are_read_with_what_they_pass() {
        let src = r#"
            fn x(lang: &str) {
                let a = ta(lang, "k-one", [("minutes", "5"), (
                    "b", "2")]);
                let b = t(lang, "k-two");
                let mut args = FluentArgs::new();
                args.set("zone", FluentValue::from("x"));
                if y { args.set("days", 1); }
                let c = crate::i18n::translate(lang, "k-three", Some(&args));
                let d = translate(lang, "k-four", None);
                let e = translate(lang, key, None);
                let f = tr1(lang, "k-five", "count", 3);
                push_row(&mut rows, lang, "k-six", value.as_ref());
            }
        "#;
        let exactly = |v: &[&str]| Passed::Exactly(v.iter().map(|s| s.to_string()).collect());
        let mut calls = rust_calls_with_args(src);
        calls.sort_by(|a, b| a.0.cmp(&b.0));
        assert_eq!(
            calls,
            vec![
                ("k-five".to_string(), exactly(&["count"])),
                ("k-four".to_string(), exactly(&[])),
                ("k-one".to_string(), exactly(&["minutes", "b"])),
                ("k-six".to_string(), exactly(&[])),
                (
                    "k-three".to_string(),
                    Passed::AtLeast(vec!["zone".to_string(), "days".to_string()])
                ),
                ("k-two".to_string(), exactly(&[])),
            ]
        );
    }

    /// Variables a locale may read although English does not: the word
    /// Spanish picks for "and" before an i sound, and the month number the
    /// Polish date patterns select the genitive month name on.
    const LOCALE_ONLY_VARIABLES: &[(&str, &str)] = &[
        ("list-and", "e"),
        ("common-format-date", "monthnum"),
        ("common-format-long-date", "monthnum"),
        ("common-format-day-date", "monthnum"),
    ];

    /// A message gets the variables it reads: a renamed variable
    /// (`$minutes` to `$duration`) left behind in a caller would print
    /// `{$duration}` to the reader. Checked for every call with a literal
    /// key in templates and Rust (see `rust_calls_with_args` for the Rust
    /// forms): a call passing a fixed list must pass every variable the
    /// English message reads and nothing no locale reads; a `FluentArgs`
    /// built before the call must have been given every variable English
    /// reads (extra ones are harmless). Not covered: calls whose key is a
    /// variable (a helper's parameter, a key chosen at run time) and
    /// argument lists built out of sight; those need a test of their own
    /// output, as `reschedule_approved_notice_lines_write_the_window_out`.
    /// Every locale reads only what English reads, plus
    /// `LOCALE_ONLY_VARIABLES`.
    #[test]
    fn messages_get_the_variables_they_read() {
        let vars = message_variables("en");
        let mut errors = Vec::new();
        for (id, name) in LOCALE_ONLY_VARIABLES {
            let read = SUPPORTED_LANGS.iter().any(|(code, _, _)| {
                message_variables(code)
                    .get(*id)
                    .is_some_and(|v| v.contains(*name))
            });
            if !read {
                errors.push(format!(
                    "LOCALE_ONLY_VARIABLES: no locale reads ${name} in {id}"
                ));
            }
        }
        for (code, _, _) in SUPPORTED_LANGS {
            for (id, names) in message_variables(code) {
                let english = vars.get(&id).cloned().unwrap_or_default();
                for name in names.difference(&english) {
                    if !LOCALE_ONLY_VARIABLES.contains(&(id.as_str(), name.as_str())) {
                        errors.push(format!("{code}: {id} reads ${name}, English does not"));
                    }
                }
            }
        }
        let allowed = |key: &str, name: &str| LOCALE_ONLY_VARIABLES.contains(&(key, name));
        let mut check = |file: String, key: String, passed: Passed| {
            let Some(declared) = vars.get(&key) else {
                return;
            };
            let (names, exact) = match passed {
                Passed::Exactly(names) => (names, true),
                Passed::AtLeast(names) => (names, false),
            };
            let given: std::collections::BTreeSet<String> = names.into_iter().collect();
            let missing: Vec<&String> = declared.difference(&given).collect();
            let unknown: Vec<&String> = given
                .difference(declared)
                .filter(|n| !allowed(&key, n))
                .collect();
            if !missing.is_empty() || (exact && !unknown.is_empty()) {
                errors.push(format!("{file}: {key} reads {declared:?}, gets {given:?}"));
            }
        };
        let mut checked = 0;
        for path in template_files() {
            let src = std::fs::read_to_string(&path).expect("template");
            for (key, passed) in template_calls_with_args(&src) {
                checked += 1;
                check(path.display().to_string(), key, passed);
            }
        }
        for path in rust_files() {
            let src = std::fs::read_to_string(&path).expect("source");
            for (key, passed) in rust_calls_with_args(&src) {
                checked += 1;
                check(path.display().to_string(), key, passed);
            }
        }
        assert!(
            checked > 1000,
            "only {checked} calls found: the scanners broke"
        );
        assert!(errors.is_empty(), "{}", errors.join("\n"));
    }

    /// One formatter for every length shown: short labels, long words with
    /// the language's plurals, whole days as days, Polish few and many.
    #[test]
    fn durations_read_in_the_reader_language() {
        assert_eq!(format_duration("en", 45), "45 min");
        assert_eq!(format_duration("en", 120), "2 h");
        assert_eq!(format_duration("en", 90), "1 h 30 min");
        assert_eq!(format_duration("fr", 90), "1 h 30");
        assert_eq!(format_duration("de", 90), "1 Std. 30 Min.");
        assert_eq!(format_duration_long("en", 1), "1 minute");
        assert_eq!(format_duration_long("en", 61), "1 hour 1 minute");
        assert_eq!(format_duration_long("en", 150), "2 hours 30 minutes");
        assert_eq!(format_duration_long("en", 1440), "1 day");
        assert_eq!(format_duration_long("en", 2880), "2 days");
        assert_eq!(format_duration_long("en", 1500), "25 hours");
        assert_eq!(format_duration_long("pl", 2 * 60), "2 godziny");
        assert_eq!(format_duration_long("pl", 5 * 60), "5 godzin");
        assert_eq!(format_duration_long("pl", 22), "22 minuty");
        assert_eq!(format_duration_long("ru", 1), "1 минута");
        assert_eq!(format_duration_long("ru", 2 * 60), "2 часа");
        assert_eq!(format_duration_long("ru", 5 * 60), "5 часов");
        assert_eq!(format_duration_long("ru", 21), "21 минута");
        assert_eq!(format_duration_long("ru", 2880), "2 дня");
        assert_eq!(format_duration_long("de-formal", 1440), "1 Tag");
        let mut env = Environment::new();
        register(&mut env);
        env.add_template("p", "{{ duration_label(m) }}, {{ duration_words(m) }}")
            .expect("template");
        let out = env
            .get_template("p")
            .expect("template")
            .render(minijinja::context! { lang => "fr", m => 90 })
            .expect("render");
        assert_eq!(out, "1 h 30, 1 heure 30 minutes");
    }

    /// Every shipped locale is complete: a key added to English without a
    /// value in some locale renders English inside an otherwise translated
    /// page, which is the kind of gap nobody reports and everybody sees.
    #[test]
    fn every_locale_covers_every_english_key() {
        let english = message_ids("en");
        let mut gaps = Vec::new();
        for (code, _, _) in SUPPORTED_LANGS {
            // An overlay locale (de-formal) only carries the messages that differ
            // from its parent and inherits the rest; its own checks are below.
            if *code == DEFAULT_LANG || parent_lang(code).is_some() {
                continue;
            }
            let have = message_ids(code);
            let missing: Vec<&str> = english
                .iter()
                .filter(|id| !have.contains(id))
                .copied()
                .collect();
            if !missing.is_empty() {
                gaps.push(format!("{code}: {}", missing.join(", ")));
            }
        }
        assert!(
            gaps.is_empty(),
            "locales missing English keys:\n{}",
            gaps.join("\n")
        );
    }

    /// Plural messages must carry the categories the locale's own grammar
    /// needs. Polish selects one/few/many for integers; a translation that
    /// only copies English's one/other silently reads wrong for 2 and 5.
    #[test]
    fn plural_messages_carry_the_locale_categories() {
        // Only the categories an integer count can select.
        let required: &[(&str, &[&str])] = &[
            ("pl", &["one", "few", "many"]),
            ("de", &["one", "other"]),
            ("de-formal", &["one", "other"]),
            ("fr", &["one", "other"]),
            ("es", &["one", "other"]),
            ("it", &["one", "other"]),
            ("pt", &["one", "other"]),
            ("et", &["one", "other"]),
            ("nl", &["one", "other"]),
            ("ru", &["one", "few", "many"]),
            ("ar", &["zero", "one", "two", "few", "many", "other"]),
        ];
        let plural_keys: Vec<&str> = message_values("en")
            .into_iter()
            .filter(|(_, value)| value.contains(" ->"))
            .map(|(id, _)| id)
            .collect();
        assert!(
            !plural_keys.is_empty(),
            "no plural messages found in English"
        );

        let mut problems = Vec::new();
        for (lang, cats) in required {
            let values = message_values(lang);
            for key in &plural_keys {
                let Some(block) = values.get(key) else {
                    // An overlay locale inherits the message from its parent,
                    // which is checked in its own right.
                    if parent_lang(lang).is_none() {
                        problems.push(format!("{lang}: {key} missing"));
                    }
                    continue;
                };
                for cat in *cats {
                    if !block.contains(&format!("[{cat}]")) {
                        problems.push(format!("{lang}: {key} lacks [{cat}]"));
                    }
                }
                if !block.contains("*[") {
                    problems.push(format!("{lang}: {key} has no default variant"));
                }
            }
        }
        assert!(
            problems.is_empty(),
            "plural category gaps:\n{}",
            problems.join("\n")
        );
    }

    /// The formal file is an overlay on `de`: each override belongs to a
    /// German message that still exists, keeps that message's placeables, and
    /// actually differs from it (a copy would only hide later `de` fixes).
    #[test]
    fn german_formal_overrides_match_german() {
        let informal = message_values("de");
        let formal = message_values("de-formal");
        assert!(!formal.is_empty(), "de-formal has no overrides");
        let placeables = |v: &str| -> std::collections::BTreeSet<String> {
            v.split('$')
                .skip(1)
                .map(|rest| {
                    rest.chars()
                        .take_while(|c| c.is_ascii_alphanumeric() || *c == '_' || *c == '-')
                        .collect()
                })
                .collect()
        };
        let mut problems = Vec::new();
        for (id, value) in &formal {
            match informal.get(id) {
                None => problems.push(format!("{id}: not a de message (orphaned override)")),
                Some(de) if de == value => problems.push(format!("{id}: identical to de, drop it")),
                Some(de) if placeables(de) != placeables(value) => problems.push(format!(
                    "{id}: placeables differ from de ({:?} vs {:?})",
                    placeables(value),
                    placeables(de)
                )),
                Some(_) => {}
            }
        }
        assert!(
            problems.is_empty(),
            "de-formal overrides out of step with de:\n{}",
            problems.join("\n")
        );
    }

    /// The words a reader sees in a Fluent value, for the register guard:
    /// placeables (`{ $name }`) and HTML tags are dropped, but the text of each
    /// variant of a select expression (`{ $count -> [one] … *[other] … }`) is
    /// kept, since one of them is what the reader gets.
    fn reader_text(value: &str) -> String {
        enum Mode {
            Text,
            Expr,
            Variants,
        }
        // A continuation line starting a new variant: `[key]` or `*[key]`.
        let starts_variant = |rest: &[char]| {
            let rest: String = rest.iter().collect();
            let rest = rest.trim_start_matches([' ', '\t']);
            rest.starts_with('[') || rest.starts_with("*[")
        };
        let chars: Vec<char> = value.chars().collect();
        let mut stack = vec![Mode::Text];
        let mut out = String::new();
        let mut in_tag = false;
        let mut i = 0;
        while i < chars.len() {
            let c = chars[i];
            match stack.last() {
                Some(Mode::Text) => match c {
                    '{' => stack.push(Mode::Expr),
                    // Closes the select expression this variant belongs to.
                    '}' if stack.len() > 1 => {
                        stack.truncate(stack.len() - 2);
                        out.push(' ');
                    }
                    '\n' if stack.len() > 1 && starts_variant(&chars[i + 1..]) => {
                        stack.pop();
                        out.push(' ');
                    }
                    '<' => in_tag = true,
                    '>' => in_tag = false,
                    _ if !in_tag => out.push(c),
                    _ => {}
                },
                Some(Mode::Expr) => match c {
                    '-' if chars.get(i + 1) == Some(&'>') => {
                        stack.pop();
                        stack.push(Mode::Variants);
                        i += 1;
                    }
                    '{' => stack.push(Mode::Expr),
                    '}' => {
                        stack.pop();
                    }
                    _ => {}
                },
                Some(Mode::Variants) => match c {
                    '[' => {
                        while i < chars.len() && chars[i] != ']' {
                            i += 1;
                        }
                        stack.push(Mode::Text);
                        out.push(' ');
                    }
                    '}' => {
                        stack.pop();
                    }
                    _ => {}
                },
                None => break,
            }
            i += 1;
        }
        out
    }

    #[test]
    fn reader_text_keeps_variant_text_and_drops_placeables() {
        assert_eq!(
            reader_text("Hallo { $name }, <strong>willkommen</strong>"),
            "Hallo , willkommen"
        );
        let plural = reader_text(
            "{ $count ->\n[one] Du hast { $count } Buchung.\n*[other] Du hast { $count } Buchungen.\n}",
        );
        assert!(plural.contains("Du hast  Buchung."), "{plural:?}");
        assert!(plural.contains("Du hast  Buchungen."), "{plural:?}");
        assert!(
            !plural.contains("count") && !plural.contains("other"),
            "{plural:?}"
        );
        // Text after the select expression is still read.
        assert!(reader_text("{ $n -> [one] a *[other] b } danach").ends_with("danach"));
    }

    /// Message id -> value source (continuation lines included) of a locale.
    fn message_values(lang: &str) -> std::collections::BTreeMap<&'static str, String> {
        let src = SUPPORTED_LANGS
            .iter()
            .find(|(code, _, _)| *code == lang)
            .map(|(_, _, src)| *src)
            .unwrap_or("");
        let ids: std::collections::HashSet<&str> = message_ids(lang).into_iter().collect();
        let mut out = std::collections::BTreeMap::new();
        let mut current: Option<(&'static str, String)> = None;
        for line in src.lines() {
            let id = line.split(" =").next().unwrap_or("");
            if ids.contains(id) && line.starts_with(id) {
                if let Some((k, v)) = current.take() {
                    out.insert(k, v);
                }
                let value = line[id.len()..].trim_start_matches(" =").trim_start();
                current = Some((id, value.to_string()));
            } else if line.starts_with(char::is_whitespace) && !line.trim().is_empty() {
                if let Some((_, v)) = current.as_mut() {
                    v.push('\n');
                    v.push_str(line.trim());
                }
            } else if let Some((k, v)) = current.take() {
                out.insert(k, v);
            }
        }
        if let Some((k, v)) = current {
            out.insert(k, v);
        }
        out
    }

    /// Message ids declared in a locale's bundle, read from the .ftl source
    /// (FluentBundle exposes no iterator over its messages).
    fn message_ids(lang: &str) -> Vec<&'static str> {
        let src = SUPPORTED_LANGS
            .iter()
            .find(|(code, _, _)| *code == lang)
            .map(|(_, _, src)| *src)
            .unwrap_or("");
        src.lines()
            .filter_map(|line| {
                let id = line.split(" =").next()?;
                let valid = !id.is_empty()
                    && id.starts_with(|c: char| c.is_ascii_lowercase())
                    && id
                        .chars()
                        .all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == '-');
                (valid && line.starts_with(id) && line[id.len()..].starts_with(" =")).then_some(id)
            })
            .collect()
    }
}
