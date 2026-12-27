# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Broneering ootel
confirmed-page-title-booked = Broneering kinnitatud

confirmed-heading-reschedule-requested = Aja muutmise taotlus saadetud
confirmed-heading-rescheduled = Aeg muudetud!
confirmed-heading-pending = Ootab kinnitust
confirmed-heading-booked = Broneering tehtud!

confirmed-subtitle-reschedule-requested = Sinu taotlus aja muutmiseks saadeti kasutajale { $host }. Kui see kinnitatakse, saad e-kirja aadressil { $email }.
confirmed-subtitle-rescheduled = Sinu broneeringu aeg on muudetud. Kinnituskiri saadeti aadressile { $email }.
confirmed-subtitle-pending = Sinu broneeringu taotlus saadeti kasutajale { $host }. Kui see kinnitatakse, saad e-kirja aadressil { $email }.
confirmed-subtitle-booked = Kinnituskiri saadeti aadressile { $email }.

confirmed-detail-event = Sündmus:
confirmed-detail-date = Kuupäev:
confirmed-detail-time = Kellaaeg:
confirmed-detail-with = Kellega:
confirmed-detail-location = Asukoht:
confirmed-detail-notes = Märkused:
confirmed-detail-additional-guests = Lisakülalised:

confirmed-book-another = Broneeri uus aeg

confirmed-add-to-calendar = Lisa kalendrisse

# Slot picker (templates/slots.html)

slots-location-video = Videokõne
slots-location-phone = Telefonikõne
slots-location-google-meet = Google Meet

slots-tz-label = Sinu ajavöönd
slots-tz-fixed = Kellaajad on näidatud ajavööndis: { $tz }
slots-time-format-label = Ajavorming
tz-group-common = Levinud ajavööndid
tz-region-africa = Aafrika
tz-region-america = Ameerika
tz-region-antarctica = Antarktis
tz-region-arctic = Arktika
tz-region-asia = Aasia
tz-region-atlantic = Atlandi ookean
tz-region-australia = Austraalia
tz-region-europe = Euroopa
tz-region-indian = India ookean
tz-region-pacific = Vaikne ookean
slots-offset-note-day = Kellaajad päeval %1 on %2 järgi (kellad keeratakse %3).
slots-offset-note-range = Kellad keeratakse %1: sellest alates on kellaajad %2 järgi.

slots-view-month = Kuuvaade
slots-view-week = Nädalavaade
slots-view-column = Veeruvaade

slots-weekday-mon = E
slots-weekday-tue = T
slots-weekday-wed = K
slots-weekday-thu = N
slots-weekday-fri = R
slots-weekday-sat = L
slots-weekday-sun = P

slots-weekday-mon-short = E
slots-weekday-tue-short = T
slots-weekday-wed-short = K
slots-weekday-thu-short = N
slots-weekday-fri-short = R
slots-weekday-sat-short = L
slots-weekday-sun-short = P

slots-select-date = Vali kuupäev
slots-loading-availability = Vabade aegade laadimine...
slots-click-highlighted = Vabade aegade nägemiseks klõpsa esile tõstetud kuupäeval
slots-bookable-range-both = Broneeritav { $from } kuni { $until }
slots-bookable-range-from = Broneeritav alates { $from }
slots-bookable-range-until = Broneeritav kuni { $until }
slots-no-longer-bookable = Seda sündmust ei saa enam broneerida.
slots-no-times-month = Sel kuul pole vabu aegu
slots-no-times-day = Sel päeval pole vabu aegu
slots-no-availability-participants = Sel kuul ei leidunud aega, mis sobiks kõigile osalejatele
slots-week-more = veel

# Booking form (templates/book.html)

book-page-title = Broneeri { $title }
book-back-to-times = Tagasi aegade juurde
book-name-label = Sinu nimi
book-name-placeholder = Mari Maasikas
book-email-label = E-post
book-email-placeholder = mari@example.com
book-email-invalid = Palun sisesta täielik e-posti aadress koos domeeniga (nt mari@example.com).
book-notes-label = Märkused
book-notes-optional = (valikuline)
book-notes-placeholder = Kas on midagi, mida soovid arutada?
book-additional-guests-label = Lisakülalised
book-additional-guests-hint = (valikuline, kuni { $max })
book-add-guest-btn = + Lisa külalise e-post
book-guest-email-placeholder = kolleeg@example.com
book-phone-label = Telefoninumber
book-phone-placeholder = 5123 4567
book-phone-help = Kohalikud numbrid sobivad; kui sa ei alusta plussmärgiga, eeldame riiki { $country }.
book-phone-optional-consequence = Jäta tühjaks, kui sa ei soovi selle broneeringu kohta lühisõnumeid saada.
book-phone-required = See broneering nõuab telefoninumbrit.
book-phone-invalid-title = Vigane telefoninumber
book-phone-invalid = Palun sisesta number, millele saame lühisõnumi saata, või jäta väli tühjaks.
book-phone-country-search = Otsi
book-phone-country-label = Vali riik
book-phone-country-none = Riiki pole valitud
book-phone-country-no-results = Ükski riik ei vasta otsingule
captcha-label = Turvakontroll
captcha-initial-state = Kinnita, et oled inimene
captcha-verifying = Kontrollimine...
captcha-solved = Oled inimene
captcha-error = Viga
captcha-troubleshooting = Tõrkeotsing
captcha-wasm-disabled = Luba WASM, et kontroll oleks tunduvalt kiirem
captcha-verify-aria = Klõpsa, et kinnitada, et oled inimene
captcha-verifying-aria = Kontrollime, palun oota
captcha-verified-aria = Kinnitatud
captcha-required = Palun kinnita, et oled inimene
captcha-error-aria = Tekkis viga, palun proovi uuesti
book-confirm-button = Kinnita broneering

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Broneering kinnitatud: { $event }, { $date } kell { $time } ({ $tz }).
sms-cancelled = Broneering tühistatud: { $event }, { $date } kell { $time } ({ $tz }).
sms-rescheduled = Broneering tõstetud: { $event } toimub nüüd { $date } kell { $time } ({ $tz }).
sms-reminder = Meeldetuletus: { $event } algab { $date } kell { $time } ({ $tz }).

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Külaline:
common-detail-reason = Põhjus:
common-reason-optional = (valikuline)
common-close-page = Võid selle lehe sulgeda.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Tühista broneering
cancel-heading = Tühista broneering
cancel-subtitle = Oled tühistamas oma broneeringut.
cancel-reason-label = Põhjus
cancel-reason-placeholder-host = Anna korraldajale teada, miks...
cancel-button = Tühista broneering
cancelled-heading = Broneering tühistatud
cancelled-subtitle = Sinu broneering on tühistatud ja korraldajat on teavitatud.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Lükka broneering tagasi
decline-heading = Lükka broneering tagasi
decline-subtitle = Oled tagasi lükkamas seda broneeringutaotlust.
decline-reason-placeholder-guest = Anna külalisele teada, miks...
decline-button = Lükka broneering tagasi
declined-heading = Broneering tagasi lükatud
declined-subtitle = Broneering lükati tagasi ja külalist on teavitatud.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Kinnita broneering
approve-heading = Kinnita broneering
approve-subtitle = Oled kinnitamas seda broneeringutaotlust.
approve-button = Kinnita broneering
approved-heading = Broneering kinnitatud
approved-subtitle = Broneering on kinnitatud ja kinnituskiri saadeti aadressile { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Võta broneering üle
claim-heading = Võta broneering üle
claim-subtitle = Oled seda broneeringut üle võtmas. Sind lisatakse osalejaks.
claim-assigned-to = Määratud:
claim-button = Võta see broneering üle
claimed-page-title = Broneering üle võetud
claimed-heading = Broneering üle võetud
claimed-subtitle = Võtsid selle broneeringu üle. Kalendrikutse saadeti sinu e-posti aadressile.
already-claimed-page-title = Juba üle võetud
already-claimed-heading = Juba üle võetud
already-claimed-subtitle = Selle broneeringu on juba üle võtnud { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Viga broneeringu toimingus

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Muuda broneeringu aega — calrs
host-resched-heading = Muuda broneeringu aega
host-resched-subtitle = See saadab külalisele { $guest } e-kirja palvega valida uus aeg.
host-resched-currently = Praegu:
host-resched-button = Saada aja muutmise palve
host-resched-cancel-link = Loobu

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Kinnita aja muutmine
resched-confirm-heading = Kinnita aja muutmine
resched-confirm-subtitle = Oled oma broneeringut uuele ajale tõstmas.
resched-was = Oli:
resched-new = Uus:
resched-button = Kinnita aja muutmine
resched-back-to-picker = Tagasi aja valimise juurde

# Base layout chrome (templates/base.html)

base-loader-checking = Vabade aegade kontrollimine
base-loader-please-wait = Palun oota, laadime värskeimaid kalendriandmeid...
base-stop-impersonating = Lõpeta teise kasutajana toimetamine
base-theme-toggle = Vaheta teemat
base-powered-by = Töötab platvormil

# Profile (templates/profile.html)

profile-pick-event-type-invite = Aja broneerimiseks vali sündmuse tüüp.
profile-no-event-type = Sündmuse tüüpe pole veel saadaval.

duration-short-m = { $minutes } min
duration-short-h = { $hours } h
duration-short-hm = { $hours } h { $minutes } min
duration-long-m =
    { $minutes ->
        [one] { $minutes } minut
       *[other] { $minutes } minutit
    }
duration-long-h =
    { $hours ->
        [one] { $hours } tund
       *[other] { $hours } tundi
    }
duration-long-hm =
    { $hours ->
        [one] { $hours } tund
       *[other] { $hours } tundi
    } { $minutes ->
        [one] { $minutes } minut
       *[other] { $minutes } minutit
    }
duration-long-d =
    { $days ->
        [one] { $days } päev
       *[other] { $days } päeva
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = ühega neist
faces-and-more = ja veel { $count }
landing-with-everyone = kõigiga
landing-days-range = { $first }–{ $last }
landing-days-every = iga päev
landing-on-request-hint = Iga päring kinnitatakse käsitsi enne broneerimist.
landing-how-it-works = Vali teema ja sobiv aeg, kinnituse saad e-postiga.
landing-based-in = Asukoht: { $place }
landing-speaks = Keeled: { $languages }
landing-meetings = Kohtumised
landing-hours-vary = Tavaliselt saadaval { $days } ({ $zone } aja järgi), kellaajad on päeviti erinevad
landing-time-range = %1–%2
landing-time-range-next = %1 kuni järgmise päeva %2
landing-other-meetings = Muud kohtumised
landing-hours-heading = Tavaliselt saadaval ({ $zone } aja järgi)
landing-hours-heading-yours = Tavaliselt saadaval (sinu aja järgi)
landing-hours-toggle = Minu aeg
landing-hours-toggle-hint = Näita neid aegu sinu ajavööndis
landing-days-every-short = Iga päev
landing-days-span = { $first }–{ $last }
landing-host-confirms = Korraldaja kinnitab
list-and = { $first } ja { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = jaanuar
common-month-2 = veebruar
common-month-3 = märts
common-month-4 = aprill
common-month-5 = mai
common-month-6 = juuni
common-month-7 = juuli
common-month-8 = august
common-month-9 = september
common-month-10 = oktoober
common-month-11 = november
common-month-12 = detsember
common-month-short-1 = jaan
common-month-short-2 = veebr
common-month-short-3 = märts
common-month-short-4 = apr
common-month-short-5 = mai
common-month-short-6 = juuni
common-month-short-7 = juuli
common-month-short-8 = aug
common-month-short-9 = sept
common-month-short-10 = okt
common-month-short-11 = nov
common-month-short-12 = dets

common-weekday-long-mon = esmaspäev
common-weekday-long-tue = teisipäev
common-weekday-long-wed = kolmapäev
common-weekday-long-thu = neljapäev
common-weekday-long-fri = reede
common-weekday-long-sat = laupäev
common-weekday-long-sun = pühapäev

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday }, { $day }. { $month } { $year }
common-format-date = { $day }. { $month } { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = Muuda aega
email-action-cancel-booking = Tühista broneering

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Tere, { $name },
email-confirm-headline = Sinu broneering on kinnitatud!
email-confirm-ics-attached-plain = Kalendrikutse on manuses.
email-confirm-ics-attached-html = Kalendrikutse on selle kirja manuses.
email-confirm-need-to-cancel = Kas soovid tühistada? { $url }

# Email: guest reminder

email-reminder-subject = Meeldetuletus: { $event } kell { $time }
email-reminder-headline = Sinu kohtumine on peagi algamas.

# Email: guest cancellation

email-cancel-subject = Tühistatud: { $event } — { $date }
email-cancel-headline-by-host = Sinu broneeringu tühistas { $host }.
email-cancel-headline-by-guest = Sinu broneering on tühistatud.
email-cancel-ics-attached-plain = Kalendritühistus on manuses.
email-cancel-ics-attached-html = Kalendritühistus on selle kirja manuses.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Pane tähele: tühistamine nõuab vähemalt { $duration } etteteatamist.
email-confirm-reschedule-notice = Pane tähele: aja muutmine nõuab vähemalt { $duration } etteteatamist.

# Event type form: cancel/reschedule minimum notice (templates/event_type_form.html)

# Google Meet (templates/event_type_form.html, src/google_meet.rs)
event-type-form-location-google-meet = Google Meet (automaatselt loodud link)
event-type-form-location-google-meet-hint = Kinnitamisel luuakse eraldi Google Meeti link, mille omanik on määratud korraldaja. Igal korraldajal (sinul või igal sobival meeskonnaliikmel) peab olema Google Calendar ühendatud ja kirjutamiskalender valitud.
google-meet-prereq-no-host = Google Meet eeldab korraldajat, kellel on Google Calendar ühendatud.
google-meet-prereq-no-eligible = Google Meet eeldab vähemalt üht sobivat meeskonnaliiget, kellel on Google Calendar ühendatud.
google-meet-prereq-missing = Google Meet eeldab, et igal korraldajal on Google Calendar ühendatud ja kirjutamiskalender valitud. Puudu on veel: { $names }. Ühenda need siin: Töölaud → Kalendriallikad.
google-meet-unavailable-title = Google Meet ei ole saadaval
google-meet-dynamic-group-unavailable = Korraldajal peab olema Google Calendar ühendatud ja kirjutamiskalender valitud.

event-type-form-cancel-notice-label = Vähim etteteatamisaeg tühistamiseks
event-type-form-reschedule-notice-label = Vähim etteteatamisaeg aja muutmiseks
event-type-form-notice-help = Jäta tühjaks, kui piirangut pole vaja.
event-type-form-resources-label = Nõutavad ressursid
event-type-form-resources-hint = Aegu pakutakse ainult siis, kui valitud ressursid on allpool oleva režiimi järgi vabad.
event-type-form-resources-mode-all = Kõik valitud ressursid peavad olema vabad
event-type-form-resources-mode-round-robin = Piisab ühest vabast ressursist (see määratakse broneeringule)
event-type-form-notice-unit-minutes = minutit
event-type-form-notice-unit-hours = tundi
event-type-form-notice-unit-days = päeva
event-type-form-booking-horizon-label = Broneerimishorisont
event-type-form-booking-horizon-help = Mitu päeva ette saavad külalised broneerida. Tühi tähendab piiranguta, 0 ainult tänast päeva.
event-type-form-bookable-range-label = Broneeritav ajavahemik
event-type-form-bookable-from = alates
event-type-form-bookable-until = kuni
event-type-form-bookable-range-help = Broneerida saab ainult neil päevadel. Jäta tühjaks, kui piirangut pole vaja. Üksikute päevade erinevate aegade jaoks kasuta erandeid.
event-type-form-bookable-range-past-warning = See ajavahemik on juba lõppenud. Sündmuse tüüpi enam avalikult ei näidata.
event-type-form-bookable-range-too-far-warning = See ajavahemik algab rohkem kui aasta pärast. Külalised saavad broneerida kõige rohkem aasta ette, seega avaneb broneerimine { $date }.
event-type-form-bookable-range-horizon-warning = Broneerimishorisont lõpeb enne selle ajavahemiku algust. Külalised saavad broneerida alates { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 olemasolev broneering jääb väljapoole broneeritavat ajavahemikku.
       *[other] { $count } olemasolevat broneeringut jäävad väljapoole broneeritavat ajavahemikku.
    }
event-type-form-bookable-range-bookings-link = Vaata broneeringuid
event-type-form-saved = Salvestatud.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = Tühistamine nõuab enne kohtumist vähemalt { $duration } etteteatamist.
confirmed-reschedule-notice-info = Aja muutmine nõuab enne kohtumist vähemalt { $duration } etteteatamist.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = Seda broneeringut ei saa enam veebis tühistada
booking-blocked-title-reschedule = Selle broneeringu aega ei saa enam veebis muuta
booking-blocked-body = Korraldaja nõuab vähemalt { $duration } etteteatamist. Kui sa ei saa osaleda, kirjuta otse aadressil <a href="mailto:{ $host_email }">{ $host_email }</a>.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Kopeeri
dashboard-event-types-copied = Kopeeritud!
dashboard-event-types-copy-title = Kopeeri broneerimislink
dashboard-event-types-copy-failed = Kopeerimine ebaõnnestus

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Ajaplaneerimine
nav-overview = Ülevaade
nav-event-types = Sündmuse tüübid
nav-bookings = Broneeringud
nav-teams = Meeskonnad
nav-section-shared-links = Jagatud lingid
nav-invite-links = Kutselingid
nav-section-calendars = Kalendrid
nav-sources = Allikad
nav-section-personal = Isiklik
nav-settings = Profiil ja seaded
nav-troubleshoot = Tõrkeotsing
nav-section-admin = Haldus
nav-admin-panel = Halduspaneel
nav-sign-out = Logi välja
nav-release-notes = Vaata versiooni märkmeid
dash-skip-to-content = Liigu sisu juurde
dash-open-menu = Ava menüü
dash-shortcuts-title = Kiirklahvid
dash-shortcut-search = Otsi sellelt lehelt
dash-shortcut-new = Loo uus
dash-shortcut-save = Salvesta vorm
dash-shortcut-close = Sulge menüüd ja aknad
dash-shortcut-help = Näita seda abi
dash-shortcut-go = Mine: { $page }
dash-shortcut-then = siis
dash-close = Sulge
dash-copied = Link kopeeriti lõikelauale
dash-copy-manual = Kopeeri see link:
dash-confirm-again = Kinnitamiseks klõpsa uuesti
dash-unsaved = Salvestamata muudatused
dash-no-matches = Otsingule ei vasta midagi.
dash-more-actions = Rohkem toiminguid

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = Sinu brauseri ajavöönd on { $detected }, kuid broneerimise ajavööndiks on määratud { $current }.
tz-banner-update = Uuenda
tz-banner-dismiss = Peida

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Sisesta URL:
editor-link-default-label = lingi tekst
editor-placeholder-text = tekst
editor-nothing-to-preview = Eelvaateks pole midagi

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Töölaud
overview-avail-banner-body = Sinu vaikimisi tööajaks määrati E–R kell 9.00–17.00. Seda kasutatakse siis, kui teised kaasavad sind dünaamilistesse rühmakohtumistesse.
overview-avail-banner-cta = Vaata oma saadavus üle
overview-dismiss = Peida
overview-step-connect-calendar = Ühenda kalender
overview-step-first-event-type = Loo oma esimene sündmuse tüüp
overview-pending-approval = Ootab kinnitust
overview-confirm = Kinnita
overview-decline = Lükka tagasi
overview-copy-link = Kopeeri broneerimislink
overview-chart-title = Kohtumised nädalas
overview-chart-this-week = See nädal
overview-chart-week-of = Nädal alates { $date }
overview-series-confirmed = Kinnitatud
overview-series-pending = Ootel
overview-series-cancelled = Tühistatud või tagasi lükatud
overview-view-data = Näita tabelina
overview-table-week = Nädal
overview-types-title = Kohtumise tüübi järgi
overview-types-other = Muud tüübid
overview-agenda-title = Järgmisena
overview-agenda-today = Täna
overview-agenda-tomorrow = Homme
overview-agenda-join = Liitu
overview-agenda-empty = Järgmise 14 päeva jooksul kohtumisi pole. Jaga oma broneerimislinki, et neid saada.
overview-agenda-all = Kõik broneeringud
nav-main-label = Põhinavigatsioon
dash-shortcuts-short = Kiirklahvid
dash-hint-to-decide = { $count } otsustada
dash-hint-failing = { $count } tõrkega
common-format-day-date = { $weekday }, { $day }. { $month }
common-format-short-date = { $day }. { $month }
bookings-summary = Eelseisvad: { $upcoming }. Ootavad sinu otsust: { $pending }. Ajad vööndis { $tz }.
sources-state-failing = Tõrge
troubleshoot-previous-day = Eelmine päev
troubleshoot-next-day = Järgmine päev
overview-new-meeting-type = Uus sündmuse tüüp
overview-step-connect = Ühenda
overview-step-create = Loo
overview-links-title = Sinu broneerimislingid
overview-open-calendar = Ava oma kalender
overview-week-title = See nädal
overview-week-closed = suletud
overview-week-total = broneeritud { $booked }
overview-week-short = N{ $week }
overview-time-range = { $from } kuni { $to }
overview-until = kuni { $time }
overview-expires = Aegub { $when }
overview-guest-and-more = { $name } ja veel { $count }
overview-greeting-night = Tere, { $name }
overview-greeting-morning = Tere hommikust, { $name }
overview-greeting-afternoon = Tere päevast, { $name }
overview-greeting-evening = Tere õhtust, { $name }
overview-mast-date = { $date }, nädal { $week }
overview-sum-now = Sinu kohtumine külalisega { $guest } kestab kuni { $time }.
overview-sum-today = Täna kohtud külalisega { $guest } kell { $time }.
overview-sum-tomorrow = Homme kohtud külalisega { $guest } kell { $time }.
overview-sum-later = Sinu järgmine kohtumine on külalisega { $guest }, { $day } kell { $time }.
overview-sum-more-today = { $count ->
    [one] Täna on pärast seda veel üks kohtumine.
   *[other] Täna on pärast seda veel { $count } kohtumist.
}
overview-sum-none = Järgmise 14 päeva jooksul pole midagi broneeritud.
overview-sum-pending = { $count ->
    [one] Üks taotlus ootab sinu vastust.
   *[other] { $count } taotlust ootavad sinu vastust.
}
overview-sum-guests = { $count ->
    [one] { $name } ja veel üks
   *[other] { $name } ja veel { $count }
}
overview-hero-title = Järgmisena
overview-when-now = Praegu, kuni { $time }
overview-when-minutes = { $count ->
    [one] 1 minuti pärast
   *[other] { $count } minuti pärast
}
overview-when-hours = { $count ->
    [one] 1 tunni pärast
   *[other] { $count } tunni pärast
}
overview-when-today-night = hiljem öösel
overview-when-today-morning = täna hommikul
overview-when-today-afternoon = täna pärastlõunal
overview-when-today-evening = täna õhtul
overview-when-tomorrow-night = homme vara hommikul
overview-when-tomorrow-morning = homme hommikul
overview-when-tomorrow-afternoon = homme pärastlõunal
overview-when-tomorrow-evening = homme õhtul
overview-when-weekday-night = { $day }, vara hommikul
overview-when-weekday-morning = { $day }, hommikul
overview-when-weekday-afternoon = { $day }, pärastlõunal
overview-when-weekday-evening = { $day }, õhtul
overview-when-days = { $count ->
    [one] 1 päeva pärast
   *[other] { $count } päeva pärast
}
overview-pulse-held = { $count ->
    [one] Üks kohtumine viimase 30 päeva jooksul, { $time } külalistega.
   *[other] { $count } kohtumist viimase 30 päeva jooksul, { $time } külalistega.
}
overview-pulse-held-vs = { $count ->
    [one] Üks kohtumine viimase 30 päeva jooksul, { $time } külalistega; eelneval 30 päeval { $prev }.
   *[other] { $count } kohtumist viimase 30 päeva jooksul, { $time } külalistega; eelneval 30 päeval { $prev }.
}
overview-pulse-booked = { $count ->
    [one] Samal ajal saabus üks uus broneering.
   *[other] Samal ajal saabus { $count } uut broneeringut.
}
overview-pulse-booked-only = { $count ->
    [one] Viimase 30 päeva jooksul saabus üks uus broneering.
   *[other] Viimase 30 päeva jooksul saabus { $count } uut broneeringut.
}
overview-links-page = Sinu leht
overview-agenda-nothing-else = Järgmise 14 päeva jooksul rohkem midagi pole.
overview-setup-count = { $count ->
    [one] 1 asi seadistada
   *[other] { $count } asja seadistada
}
overview-ruler-booked = Broneeritud
overview-ruler-pending = Ootab otsust
overview-ruler-unavailable = Pole saadaval (sinu kalender)
overview-key-open = Broneerimiseks avatud
overview-ruler-unreadable = Korduv sündmus, mida calrs ei oska lugeda
overview-ruler-unreadable-tip = Ettevaatusest loetud hõivatuks. Tõrkeotsing näitab, mis sündmusega on tegu.
overview-figures-title = Viimased 30 päeva

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Broneeringud
bookings-pending-approval = Ootab kinnitust
bookings-available-to-claim = Saab üle võtta
bookings-upcoming = Tulevased broneeringud
bookings-guest-booked = Külalise broneeritud:
bookings-resource = Ressurss:
bookings-confirm = Kinnita
bookings-reschedule = Muuda aega
bookings-decline = Lükka tagasi
bookings-claim = Võta üle
bookings-badge-awaiting-reschedule = ootab aja muutmist
bookings-badge-writeback-failed = pole su kalendris
bookings-writeback-failed-detail = Kalendrisse kirjutamine ebaõnnestus: { $error }
bookings-cancel = Tühista
bookings-reason-placeholder = Põhjus (valikuline)
bookings-confirm-cancel = Kinnita tühistamine
bookings-back = Tagasi
bookings-empty = Tulevasi broneeringuid veel pole.<br>Jaga oma { $link }, et teised saaksid sinuga aja broneerida.
bookings-empty-link-label = sündmuse tüüpide linke
bookings-search-placeholder = Otsi külalisi, e-posti või kohtumisi
bookings-recent = Viimased 30 päeva
bookings-cancelled = Tühistatud ja tagasi lükatud

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Korraldajate märkmed
host-notes-hint = Neid näevad selle broneeringu korraldajad, meeskonnaliige, kes selle üle võttis, ja administraator, kui ta tegutseb ühe korraldajana. Neid ei näidata kunagi külalisele ega lisata kutsesse ega kalendrisündmusesse.
host-notes-placeholder = Näiteks: mida kõnes räägiti, mida ette valmistada.
host-notes-save = Salvesta märkmed
host-notes-saved = Märkmed salvestatud.
host-notes-too-long = Korraldajate märkmed võivad olla kuni { $max } tähemärki pikad.
host-notes-conflict = Neid märkmeid muudeti pärast selle lehe avamist. Salvestatud versioon on näidatud allpool; uuesti salvestamine asendab selle välja tekstiga.
host-notes-current = Salvestatud versioon:
host-notes-last-edit = Viimati muutis { $name }, { $when }
host-notes-last-edit-anon = Viimati muudetud { $when }
host-notes-edit = Muuda märget
host-notes-marker = Korraldajate märge
host-notes-cleared = (kustutatud)
host-notes-last-edit-as = Viimati muutis { $name } (administraator, kasutajana { $host }), { $when }
dash-not-found-title = Ei leitud
dash-not-found-body = Seda lehte pole olemas või sellel kontol pole sellele ligipääsu.
host-notes-from-guest = Külaliselt:
bookings-host-notes = Korraldajate märkmed:
email-detail-host-notes = Korraldajate märkmed:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Meeskonnad
teams-heading = Meeskonnad
teams-new = Uus
teams-badge-public = avalik
teams-badge-private = privaatne
teams-settings = Seaded
teams-view = Vaata
teams-empty = Meeskondi veel pole.
teams-empty-admin = { $link }, et oma meeskonnaga koos töötada.
teams-empty-admin-link-label = Loo üks
teams-empty-member = Meeskondi loovad haldajad. Palu neil luua meeskond ja lisada sind liikmeks.
teams-subtitle = Inimesed, kes jagavad kohtumisi, broneeritakse kordamööda või kõik koos.
teams-search-placeholder = Filtreeri nime või lingi järgi

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Kutselingid
invite-links-heading = Kutselingid
invite-links-new = Uus sisemine sündmus
invite-links-help = Loo sisemistele sündmuse tüüpidele ühekordseid broneerimislinke. Iga sisse loginud kolleeg saab siin linke luua ja jagada.
invite-links-hosted-by = Korraldab { $host }
invite-links-get-link = Hangi link
invite-links-invites = Kutsed
invite-links-empty = Sisemisi sündmuse tüüpe veel pole.<br>{ $link } nähtavusega „Sisemine“, et iga kolleeg saaks broneerimislinke luua.
invite-links-empty-link-label = Loo sündmuse tüüp
invite-links-js-generating = Loomine...
invite-links-js-copied = Kopeeritud!
invite-links-js-error = Viga

teams-member-count =
    { $count ->
        [one] { $count } liige
       *[other] { $count } liiget
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Kalendriallikad
sources-heading = Kalendriallikad
sources-add = Lisa
sources-last-sync = Viimane sünkroonimine:
sources-sync-failing = Sünkroonimine ebaõnnestub alates { $since } UTC: { $error }
sources-sync-check-password = Kalendriserver lükkas sinu sisselogimisandmed tagasi. Vali „{ $edit }“, kontrolli kasutajanime ja salvesta praegune parool.
sources-sync = Sünkrooni
sources-full-resync = Täielik uuestisünkroonimine
sources-full-resync-title = Tühjenda vahemälu ja lae kõik sündmused serverist uuesti
sources-test = Testi
sources-reconnect = Ühenda uuesti
sources-reconnect-title = Käi Google’i nõusolekuprotsess uuesti läbi
sources-edit = Muuda
sources-remove = Eemalda
sources-remove-confirm = Kas eemaldada allikas „{ $name }“? See kustutab kõik sellest allikast sünkroonitud sündmused.
sources-no-write-calendar = Kirjutamiskalendrit pole valitud. Kinnitatud broneeringud jäävad calrsi ega jõua sellesse kalendrisse. Kirjutamise sisselülitamiseks vali allpool üks.
sources-write-calendar-read-only = Kalender, kuhu broneeringud kirjutatakse, on nüüd kirjutuskaitstud, nii et need ei jõua sinna. Vali allpool kalender, kuhu saad kirjutada.
sources-write-calendar-refused = See kalender ei saa broneeringuid vastu võtta: see pole selle allika kalender või ei saa konto sinna kirjutada. Vali mõni teine.
sources-microsoft-not-ready = calrs pole seda kalendrit veel lõpuni lugenud. Seni ei näita sinu broneerimislehed vaba aega. See võtab pärast ühendamist kuni umbes minuti; kui kauem, selgitab ülalolev sünkroonimisviga põhjust.
sources-write-bookings-to = Kirjuta broneeringud kalendrisse:
sources-write-none = Mitte ükski (ära kirjuta)
sources-empty = Ühtegi kalendriallikat pole ühendatud. { $link }, et saadavust kontrollida.
sources-empty-link-label = Lisa üks
sources-subtitle = Kalendrid, mida calrs loeb, et teada, millal sa oled hõivatud, ja kuhu see uued broneeringud kirjutab.
sources-never-synced = Pole kunagi sünkroonitud
sources-calendars = Kalendrid
sources-calendars-synced = Sünkroonitud kalendrid: { $synced } / { $total }
source-calendars-page-title = Sünkroonitavad kalendrid
source-calendars-heading = Sünkroonitavad kalendrid
source-calendars-back = Tagasi kalendriallikate juurde
source-calendars-help = Vali, milliseid allika { $name } kalendreid calrs sünkroonib. Märkimata kalendreid ei laadita kunagi alla ja need ei blokeeri sinu saadavust.
source-calendars-select-all = Vali kõik
source-calendars-select-none = Tühista kõik valikud
source-calendars-write-badge = Broneeringud kirjutatakse siia
source-calendars-write-hint = Kinnitatud broneeringud kirjutatakse sellesse kalendrisse, olenemata sellest, kas seda sünkroonitakse.
source-calendars-save = Salvesta
source-calendars-saved = Salvestatud. Äsja märgitud kalendrid laaditakse alla järgmisel sünkroonimisel; nende kohe allalaadimiseks kasuta allikate lehel nuppu Sünkrooni.
source-calendars-empty = Selle allika kalendreid pole veel leitud. Käivita sünkroonimine, et need leida.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Sündmuse tüübid
event-types-heading = Sündmuse tüübid
event-types-new = Uus
event-types-badge-disabled = välja lülitatud
event-types-badge-internal = sisemine
event-types-badge-private = privaatne
event-types-badge-resources = ressursid
event-types-badge-active = aktiivne
event-types-badge-expired = aegunud
event-types-badge-range-from = alates { $date }
event-types-badge-range-until = kuni { $date }
event-types-send-invites = Saada kutsed
event-types-mode-collective = ühine
event-types-mode-round-robin = kordamööda
event-types-edit = Muuda
event-types-disable = Lülita välja
event-types-enable = Lülita sisse
event-types-embed = Manusta
event-types-overrides = Erandid
event-types-team-settings = Meeskonna seaded
event-types-invites = Kutsed
event-types-view-public = Vaata avalikku lehte
event-types-view-page = Vaata lehte
event-types-delete = Kustuta
event-types-delete-confirm = Kas kustutada sündmuse tüüp „{ $title }“? Seda ei saa tagasi võtta.
event-types-duplicate = Dubleeri
event-types-duplicate-title = { $title } (koopia)
event-types-empty = Sündmuse tüüpe veel pole. { $link }, et hakata broneeringuid vastu võtma.
event-types-empty-link-label = Loo üks
event-types-subtitle = Kohtumised, mida sinuga broneerida saab. Kopeeri link või manusta see oma veebilehele.
event-types-search-placeholder = Filtreeri pealkirja või lingi järgi
event-types-switch-label = Võtab broneeringuid vastu

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Rasvane (Ctrl+B)
editor-italic = Kaldkiri (Ctrl+I)
editor-strikethrough = Läbikriipsutus
editor-code = Kood tekstis
editor-link = Lisa link (Ctrl+K)
editor-toggle-preview = Näita või peida eelvaade
editor-preview = Eelvaade

# Profile and settings (templates/settings.html)

settings-page-title = Seaded
settings-heading = Profiil ja seaded
settings-subtitle = Sinu avalik profiil, keel, ajavöönd ja vaikimisi tööaeg.
settings-public-page-label = Sinu avalik broneerimisleht
settings-copy = Kopeeri
settings-copied = Kopeeritud!
settings-open = Ava
settings-avatar = Avatar
settings-upload = Laadi üles
settings-remove = Eemalda
settings-display-name = Kuvatav nimi
settings-display-name-placeholder = Sinu nimi
settings-username = Kasutajanimi
settings-username-hint = (kasutatakse sinu broneerimislingis)
settings-username-pattern-title = Ainult väiketähed, numbrid ja sidekriipsud
settings-username-help = Sinu avalik broneerimisleht:
settings-title = Ametinimetus
settings-title-placeholder = nt tarkvarainsener, tootejuht
settings-title-help = Kuvatakse sinu avalikul profiilil ja külgribal.
settings-bio = Tutvustus
settings-bio-placeholder = Räägi endast veidi...
settings-bio-help = Kuvatakse sinu avalikul broneerimislehel. Toetab **rasvast**, *kaldkirja*, ~~läbikriipsutust~~, `koodi` ja [linke](url).
settings-booking-email = Broneeringute e-post
settings-booking-email-help = See aadress ilmub sinu avalikel broneerimislehtedel ja e-posti teavitustes. Jäta tühjaks, et kasutada sisselogimisaadressi.
settings-booking-email-warning = Veendu, et see aadress sinu e-posti teenusepakkuja juures olemas oleks. Vastasel juhul teavitusi kohale ei toimetata.
settings-timezone = Ajavöönd
settings-timezone-help = Sinu saadavuse reeglid ja broneerimisajad arvutatakse selles ajavööndis.
settings-language = Keel
settings-language-auto = Automaatne (brauseri keel)
settings-language-help = Vali kasutajaliidese keel või jäta valikuks „Automaatne“, et järgida brauseri seadet.
settings-public-page-language = Avalike broneerimislehtede keel
settings-public-page-language-visitor = Iga külastaja keel
settings-public-page-language-host = Alati minu keel
settings-public-page-language-help = Sinu avaliku profiili, broneerimislehtede ja külalistele saadetavate kirjade keel. „Alati minu keel“ kasutab ülal valitud keelt.
settings-error-public-page-language = Vali avalikele broneerimislehtedele kehtiv keel.
settings-dynamic-group = Luba teistel kaasata mind dünaamilistesse rühmalinkidesse
settings-dynamic-group-help = Kui see on sisse lülitatud, saavad teised kasutajad luua ühekordseid ühiskohtumise linke, mis sind kaasavad (nt { $example }).
settings-lend-resource = Laena minu kalendriõigusi ressursside broneerimiseks
settings-lend-resource-help = Kui broneering peab kinni panema jagatud ressursi (demolabor, koosolekuruum), kuhu sinu kalendrikontol on kirjutusõigus, luba calrsil kasutada selleks sinu salvestatud kalendri pääsuandmeid.
settings-default-availability = Vaikimisi saadavus
settings-default-availability-help = Sinu vaikimisi tööaeg. Kasutatakse dünaamilistes rühmalinkides, kui teised kaasavad sind kohtumisele.
settings-copy-to-all = Kopeeri kõigile päevadele
settings-copy-to-all-title = Kopeeri esimese sisse lülitatud päeva ajavahemikud kõigile teistele sisse lülitatud päevadele
settings-add-window = Lisa ajavahemik
settings-remove-window = Eemalda ajavahemik
settings-save = Salvesta seaded
settings-appearance = Välimus
settings-card-profile = Profiil
settings-card-languages = Keeled
settings-theme-system = Süsteemi järgi
settings-theme-light = Hele
settings-theme-dark = Tume

# Sign in (templates/auth/login.html)

login-page-title = Logi sisse
login-heading = Logi sisse
login-subtitle = Logi oma calrsi kontole sisse
login-sso = Logi sisse SSO abil
login-or = või
login-email = E-post
login-password = Parool
login-submit = Logi sisse e-postiga
login-no-account = Sul pole veel kontot? { $link }
login-register-link = Registreeru

# Registration (templates/auth/register.html)

register-page-title = Registreerumine
register-heading = Loo konto
register-subtitle = Registreeri uus calrsi konto
register-domains-limited = Registreerumine on lubatud ainult aadressidele: { $domains }
register-name = Nimi
register-name-placeholder = Sinu nimi
register-email = E-post
register-password = Parool
register-password-hint = (vähemalt 12 tähemärki)
register-submit = Loo konto
register-have-account = Sul on juba konto? { $link }
register-signin-link = Logi sisse

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Liiga palju sisselogimiskatseid. Palun proovi hiljem uuesti.
auth-error-invalid-credentials = Vale e-posti aadress või parool
auth-error-internal = Sisemine viga
auth-error-registration-disabled = Registreerumine on välja lülitatud.
auth-error-name-length = Nimi peab olema 1 kuni 255 tähemärki pikk
auth-error-email-length = E-posti aadress peab olema 1 kuni 255 tähemärki pikk
auth-error-email-invalid = Palun sisesta kehtiv e-posti aadress
auth-error-email-domain = See e-posti domeen ei ole lubatud
auth-error-password-length = Parool peab olema vähemalt 12 tähemärki pikk
auth-error-email-taken = See e-posti aadress on juba registreeritud
auth-sso-linked-elsewhere = Selle e-posti aadressiga konto on juba seotud teise SSO identiteediga. Võta ühendust haldajaga.
auth-sso-local-mfa = Selle e-posti aadressiga konto on juba olemas ja kasutab kaheastmelist autentimist, seega ei saa seda automaatselt SSO-ga siduda. Võta ühendust haldajaga.
auth-sso-no-account = Selle e-posti aadressiga kontot ei ole ja uusi kontosid automaatselt ei looda. Võta ühendust haldajaga.
auth-sso-unverified = Sinu identiteedipakkuja ei ole sinu e-posti aadressi kinnitanud. Palu haldajal see pakkuja juures kinnitada ja proovi siis uuesti.
auth-sso-no-email = Sinu identiteedipakkuja ei saatnud e-posti aadressi. Palu haldajal see calrsiga jagada ja proovi siis uuesti.
auth-error-create-failed = Konto loomine ebaõnnestus

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Kalendriallikas
source-test-sync-heading = Sünkroonimine: { $name }
source-test-heading = Ühenduse test
source-write-page-title = Seadista kalendrisse kirjutamine
source-write-back = Tagasi töölauale
source-write-heading = Kuhu peaksid broneeringud minema?
source-write-help = Kui keegi broneerib sinuga kohtumise, saab calrs sündmuse automaatselt sinu kalendrisse luua. Vali, millisesse kalendrisse kirjutada allika { $name } broneeringud.
source-write-save = Salvesta
source-write-skip = Jäta praegu vahele
source-write-sync-results = Sünkroonimise tulemused

source-write-event-count =
    { $count ->
        [one] { $count } sündmus
       *[other] { $count } sündmust
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Kuupäevaerandid
overrides-heading = Kuupäevaerandid
overrides-back-teams = Tagasi meeskondade juurde
overrides-back-event-types = Tagasi sündmuse tüüpide juurde
overrides-intro = Lisa sündmusele { $title } kindlate kuupäevade erandeid
overrides-add-heading = Lisa uus erand
overrides-date = Kuupäev
overrides-type = Erandi liik
overrides-type-blocked = Blokeeri terve päev
overrides-type-custom = Muudetud kellaajad
overrides-start-time = Algusaeg
overrides-end-time = Lõpuaeg
overrides-add-submit = Lisa erand
overrides-existing = Olemasolevad erandid
overrides-badge-blocked = blokeeritud
overrides-badge-custom = muudetud kellaajad
overrides-delete = Kustuta
overrides-delete-confirm = Kas kustutada see erand?
overrides-empty = Kuupäevaerandeid veel pole.<br>Kasuta ülalolevat vormi, et blokeerida kindlaid kuupäevi (pühad, vabad päevad) või määrata muudetud kellaajad.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Aja broneerimiseks vali sündmuse tüüp.
team-profile-empty = Sündmuse tüüpe pole veel saadaval.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Tõrkeotsing
troubleshoot-empty = Sündmuse tüüpe ei leitud. { $link }, et alustada saadavuse tõrkeotsingut.
troubleshoot-empty-link-label = Loo üks
troubleshoot-subtitle = Vaata, miks sündmuse { $title } ajad on vabad või blokeeritud
troubleshoot-buffer-before = { $duration } puhvrit enne
troubleshoot-buffer-after = { $duration } puhvrit pärast
troubleshoot-min-notice = { $duration } etteteatamist
troubleshoot-blocked-override = Blokeeritud kuupäevaerandiga (vaba päev)
troubleshoot-custom-hours-active = Muudetud kellaaegade erand on aktiivne (asendab nädalareeglid)
troubleshoot-microsoft-not-ready = Sinu Microsofti kalender pole veel esimest sünkroonimist lõpetanud: seni on iga aeg hõivatud. Vaata kalendriallikaid.
troubleshoot-legend-available = Vaba
troubleshoot-legend-calendar-event = Kalendrisündmus
troubleshoot-legend-booking = Broneering
troubleshoot-legend-resource = Ressurss hõivatud
troubleshoot-legend-outside = Väljaspool tööaega
troubleshoot-legend-buffer = Puhver / vähim etteteatamine
troubleshoot-blocked-slots = Blokeeritud ajad
troubleshoot-none-date-blocked = See kuupäev on blokeeritud saadavuse erandiga (vaba päev). Vabu aegu pole.
troubleshoot-none-custom-hours = Muudetud kellaaegade erand on aktiivne, kuid ükski ajavahemik ei sobi. Kontrolli erandi seadeid.
troubleshoot-none-no-rules = Sellel nädalapäeval saadavuse reegleid pole. Seda sündmuse tüüpi ei saa { $date } broneerida.
troubleshoot-none-all-bookable = Saadavuse aegade sees pole ühtegi blokeeritud aega. Kõik ajad on broneeritavad.
troubleshoot-label-outside = Väljaspool saadavust
troubleshoot-label-available = Vaba
troubleshoot-label-min-notice = Vähim etteteatamine ({ $duration })
troubleshoot-label-beyond-horizon = Väljaspool broneerimishorisonti ({ $days } päeva)
troubleshoot-label-outside-date-range = Väljaspool broneeritavat ajavahemikku
troubleshoot-label-buffer = Puhver ({ $duration })
troubleshoot-label-resource-busy = Ressurss hõivatud: { $names }
troubleshoot-detail-around = Selle ümber: { $label }
troubleshoot-detail-around-booking = Külalise { $guest } broneeringu ümber
troubleshoot-reason-calendar-event = Kalendrisündmus: { $label }
troubleshoot-reason-booking = Broneering: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Kutsed
invites-back-teams = Tagasi meeskondade juurde
invites-back-event-types = Tagasi sündmuse tüüpide juurde
invites-intro = Saada kutselinke sündmusele { $title }
invites-capped = <strong>Sisestus piirati { $max } saajale korraga.</strong> Saada ülejäänud järgmise partiiga.
invites-failed-hint = Üksikasjad leiad serveri logidest.
invites-quick-link = Kiirlink
invites-quick-link-help = Loo ühekordne link ja kopeeri see lõikelauale.
invites-get-link = Hangi link
invites-or-email = Või saada e-postiga
invites-recipients = Saajad
invites-recipients-hint = (üks aadress real, kuni { $max })
invites-message = Isiklik sõnum
invites-message-hint = (valikuline, saadetakse igale saajale)
invites-message-placeholder = Ootan huviga, et sulle demo näidata...
invites-expires-in = Aegub
invites-expires-days = { $days } päeva pärast
invites-expires-never = Mitte kunagi
invites-allow-multiple = Luba saaja kohta mitu broneeringut
invites-send = Saada kutsed
invites-sent-heading = Saadetud kutsed
invites-badge-expired = aegunud
invites-badge-used = kasutatud
invites-badge-active = aktiivne
invites-sent-by = Saatis { $name }
invites-uses = { $used }/{ $max } kasutust
invites-expires-at = Aegub { $date }
invites-copy-link = Kopeeri link
invites-delete = Kustuta
invites-delete-confirm = Kas kustutada see kutse?
invites-empty = Ühtegi kutset pole veel saadetud. Kasuta ülalolevat vormi, et saata kellelegi broneerimislink.
invites-js-generating = Loomine...
invites-js-copied = Kopeeritud!
invites-js-error = Viga

invites-sent-count =
    { $count ->
        [one] Saadeti { $count } kutse.
       *[other] Saadeti { $count } kutset.
    }

invites-skipped-invalid =
    { $count ->
        [one] Jäeti vahele { $count } vigane rida:
       *[other] Jäeti vahele { $count } vigast rida:
    }

invites-skipped-duplicate =
    { $count ->
        [one] Jäeti vahele { $count } korduv rida:
       *[other] Jäeti vahele { $count } korduvat rida:
    }

invites-failed =
    { $count ->
        [one] { $count } kutse ebaõnnestus (andmebaas või SMTP):
       *[other] { $count } kutset ebaõnnestus (andmebaas või SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Muuda kalendriallikat
source-form-title-add = Lisa kalender
source-form-heading-edit = Muuda kalendriallikat
source-form-heading-add = Ühenda kalender
source-form-subtitle-edit = Uuenda ühendust. Jäta parool tühjaks, et praegune alles jääks. Pärast aadressi või kasutajanime muutmist käivita sünkroonimine, et leitud kalendrite loend värskeneks.
source-form-subtitle-add = Ühenda CalDAV-server või Microsoft Exchange (EWS), et calrs saaks broneerimisel saadavust kontrollida.
source-form-server-title = CalDAV- või Exchange'i server
source-form-backend = Taustsüsteem
source-form-preset = Eelseadistus
source-form-connect-google = Ühenda Google’iga
source-form-google-unavailable = Google’i kalender ei ole saadaval. Võta ühendust haldajaga.
source-form-name = Kuvatav nimi
source-form-name-placeholder = Minu kalender
source-form-url-caldav = CalDAV-i aadress
source-form-url-ews = EWS-i lõpp-punkti aadress
source-form-username = Kasutajanimi
source-form-password = Parool
source-form-password-keep = Jäta tühjaks, et praegune alles jääks
source-form-password-placeholder = Rakenduse parool või konto parool
source-form-skip-test = Jäta ühenduse test vahele
source-form-skip-test-help = Kasuta seda, kui test jääb toppama (juhtub mõne BlueMindi või Zimbra paigalduse puhul). Ühendust saad testida hiljem.
source-form-save = Salvesta muudatused
source-form-add = Lisa kalendriallikas
source-form-help-google-configured = Klõpsa allolevat nuppu, et lubada calrsil oma Google’i kalendrile ligi pääseda.
source-form-help-google-unconfigured = Google’i kalendri sidumine pole veel seadistatud. Palu haldajal sisestada halduspaneelis Google’i OAuth2 pääsuandmed.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Kasuta oma BlueMindi serveri DAV-lõpp-punkti.<br> Tavaliselt: <code>https://mail.yourcompany.com/dav/</code><br> Kasutajanimi on sinu <strong>e-posti aadress</strong> (nt <code>alice@yourcompany.com</code>), mitte ainult sisselogimisnimi.<br> Kui ühenduse test jääb toppama, märgi „Jäta ühenduse test vahele“ ja sünkrooni otse.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Kasuta WebDAV-i juurkataloogi, mitte üksiku kalendri aadressi.<br> Tavaliselt: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Kasuta aadressi teel oma täielikku e-posti aadressi.<br> Näide: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Kasuta rakenduse parooli (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Kasuta <code>https://caldav.icloud.com/</code><br> Vajad rakenduse parooli aadressilt <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Turvalisus &rarr; Rakendusepõhised paroolid).
source-form-help-zimbra = <strong>Zimbra</strong> — Kasuta oma Zimbra serveri DAV-lõpp-punkti.<br> Tavaliselt: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Kasuta SOGo DAV-lõpp-punkti.<br> Tavaliselt: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Kasuta serveri juuraadressi.<br> Tavaliselt: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: Kasuta oma Baikali serveri DAV-lõpp-punkti.<br> Tavaliselt: <code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: Kasuta oma Kerio Connecti serveri CalDAV-lõpp-punkti.<br> Tavaliselt: <code>https://mail.example.com/caldav/</code><br> Kerio loetleb kõik kalendrid, mida tellid. Pärast allika lisamist vali nupuga <em>Kalendrid</em>, milliseid sünkroonida.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Kasuta SOAP-lõpp-punkti:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> Kasutajanimi on postkasti aadress; parool peab lubama HTTP Basicut üle TLS-i (kui teie keskkonnas on Basic keelatud, luba see teeninduspostkastil).<br> Vali kindlasti ka ülalolevast taustsüsteemi menüüst <strong>Microsoft Exchange (EWS)</strong>.
source-form-help-google = <strong>Google’i kalender</strong>: ühendus OAuth2 kaudu. Parooli pole vaja.<br>
source-form-help-other = Sisesta oma CalDAV-serveri <strong>DAV-i juuraadress</strong> — mitte üksiku kalendri oma ega avalikku linki.<br> calrs leiab sinu kalendrid ise PROPFINDi abil (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Rasvane
editor-italic-short = Kaldkiri
editor-link-short = Lisa link

# Team creation (templates/team_form.html)

team-form-heading = Uus meeskond
team-form-name = Meeskonna nimi
team-form-name-placeholder = Arendus
team-form-slug = Identifikaator
team-form-slug-hint = (aadressisõbralik identifikaator)
team-form-slug-pattern-title = Ainult väiketähed, numbrid ja sidekriipsud
team-form-description = Kirjeldus
team-form-optional = (valikuline)
team-form-description-placeholder = Millega see meeskond tegeleb...
team-form-description-help = Kuvatakse meeskonna lehel. Toetab **rasvast**, *kaldkirja* ja [linke](url).
team-form-visibility = Nähtavus
team-form-public = Avalik
team-form-private = Privaatne
team-form-visibility-help = Privaatsed meeskonnad saavad jagamiseks kutsetokeni. Avalikud on näha meeskonna profiililehel.
team-form-members = Liikmed
team-form-members-help = Sind lisatakse automaatselt meeskonna haldajaks. Lisa üksikuid kasutajaid või seo OIDC-rühmi.
team-form-search-placeholder = Otsi kasutajaid või rühmi...
team-form-search-users = Kasutajad
team-form-search-groups = OIDC-rühmad
team-form-you = (sina)
team-form-submit = Loo meeskond

# Team settings (templates/team_settings.html)

team-settings-page-title = Seaded
team-settings-subtitle = Meeskonna seaded: neid saavad muuta meeskonna haldajad.
team-settings-public-url = Avalik aadress
team-settings-public-url-help = Selle lingi kaudu saab broneerida igaüks.
team-settings-invite-link = Kutselink
team-settings-invite-link-help = Jaga seda linki, et anda ligipääs selle privaatse meeskonna broneerimislehele.
team-settings-avatar = Meeskonna avatar
team-settings-profile = Profiil
team-settings-description-placeholder = Räägi sellest meeskonnast...
team-settings-description-help = Kuvatakse meeskonna avalikul broneerimislehel. Toetab **rasvast**, *kaldkirja* ja [linke](url).
team-settings-visibility-help = Avalikud meeskonnad on näha meeskonna profiililehel. Privaatsed vajavad kutselinki.
team-settings-members-help = Halda selle meeskonna koosseisu. Lisa üksikuid kasutajaid või seo OIDC-rühmi automaatseks sünkroonimiseks.
team-settings-time-off-help = Liikmete planeeritud eemalolekud sinu ajavööndis, { $timezone }. Nende märkmed jäävad privaatseks.
team-settings-role-member = Liige
team-settings-role-admin = Haldaja
team-settings-oidc-group = OIDC-rühm
team-settings-remove = Eemalda
team-settings-save = Salvesta muudatused
team-settings-danger-zone = Ohtlik ala
team-settings-danger-help = Kustuta see meeskond jäädavalt. Sündmuse tüübid seotakse lahti, mitte ei kustutata. Seda ei saa tagasi võtta.
team-settings-delete = Kustuta see meeskond
team-settings-delete-confirm = Kas kustutada meeskond „{ $name }“? Seda ei saa tagasi võtta.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Muuda sündmuse tüüpi
etf-heading-new = Uus sündmuse tüüp
etf-disabled-banner = See sündmuse tüüp on välja lülitatud, seega ei saa keegi seda veel broneerida.
etf-team = Meeskond
etf-team-hint = (valikuline — jäta tühjaks isikliku sündmuse tüübi jaoks)
etf-team-personal = Isiklik
etf-scheduling-mode = Jaotusrežiim
etf-mode-round-robin = Kordamööda — määra ühele vabale liikmele
etf-mode-collective = Ühine — kõik liikmed peavad olema vabad
etf-scheduling-mode-help = „Kordamööda“ määrab broneeringu ühele vabale liikmele (kõigepealt kõige vähem hõivatule). „Ühine“ nõuab, et kõik liikmed oleksid samal ajal vabad.
etf-title = Pealkiri
etf-title-placeholder = 30-minutiline tutvumisvestlus
etf-slug = Identifikaator
etf-slug-placeholder = luuakse pealkirja järgi
etf-description-placeholder = Lühike tutvumisvestlus, et arutada...
etf-description-help = Kuvatakse broneerimislehel. Toetab **rasvast**, *kaldkirja* ja [linke](url).
etf-location = Asukoht
etf-location-link = Videokõne (püsiv aadress)
etf-location-jitsi = Jitsi (automaatselt loodud ruum)
etf-location-webhook = Webhook (oma teenusepakkuja)
etf-location-phone = Telefon
etf-location-in-person = Kohapeal
etf-location-custom = Kohandatud
etf-location-details = Üksikasjad
etf-location-details-placeholder = https://meet.example.com/minu-ruum
etf-pattern-placeholder = Jäta tühjaks, et kasutada organisatsiooni vaikemustrit
etf-duration = Kestus (minutites)
etf-slot-interval = Aegade vahe (minutites)
etf-slot-interval-placeholder = Sama mis kestus
etf-slot-interval-help = Kui tihti ajad algavad. Jäta tühjaks, et järgida kestust.
etf-required-members = Nõutavad liikmed
etf-required-members-help = Aja pakkumiseks peavad kõik märgitud liikmed olema vabad. Eemalda märge liikmetelt, keda soovid välja jätta (nende saadavust ei arvestata).
etf-member-priority = Liikmete prioriteet
etf-member-priority-help = Kõrgema prioriteediga liikmed saavad broneeringuid esimesena, kui nad on vabad. Võrdse prioriteedi korral otsustab hiljutiste broneeringute arv.
etf-member-timezone-title = Liikme ajavöönd. Tema isiklikku tööaega tõlgendatakse selles ajavööndis.
etf-priority-high = Kõrge
etf-priority-medium = Keskmine
etf-priority-low = Madal
etf-section-availability = Saadavus
etf-timezone-help = Allolevaid kellaaegu tõlgendatakse selles ajavööndis. Meeskonna sündmuse tüüpide puhul vali meeskonna tööajavöönd (mitte tingimata looja oma).
etf-reset-default = Taasta minu vaikeväärtused
etf-reset-default-title = Asenda need kellaajad sinu profiili vaikimisi saadavusega
etf-availability-prefilled = Eeltäidetud sinu { $link } põhjal. Võid selle siin selle sündmuse tüübi jaoks üle kirjutada.
etf-availability-prefilled-link = vaikimisi saadavuse
etf-section-buffers = Puhvrid ja etteteatamine
etf-buffer-before = Puhver enne (min)
etf-buffer-after = Puhver pärast (min)
etf-min-notice = Vähim etteteatamisaeg
etf-min-notice-help = Kui palju aega ette tuleb broneerida.
etf-section-limits = Broneerimispiirangud
etf-first-slot-only = Üks aeg päevas
etf-first-slot-only-help = Näita iga päeva kohta ainult kõige varasemat vaba aega.
etf-freq-limit = Piira broneerimise sagedust
etf-freq-limit-help = Piira, mitu korda seda sündmust saab perioodi jooksul broneerida.
etf-add-limit = Lisa piirang
etf-section-options = Broneerimisvalikud
etf-requires-confirmation = Nõuab kinnitust
etf-requires-confirmation-help = Broneeringud jäävad ootele, kuni sa need töölaual kinnitad.
etf-sms = SMS-teavitused
etf-sms-off = Väljas, telefoninumbrit ei küsita
etf-sms-optional = Valikuline, külalised võivad numbri jätta
etf-sms-required = Kohustuslik, külalised peavad numbri jätma
etf-sms-help = Saadab külalisele lisaks e-kirjale lühisõnumi, kui tema broneering kinnitatakse, tõstetakse, tühistatakse või on kohe algamas. Kes jätab välja tühjaks, lihtsalt ei saa lühisõnumit. Nõuab SMS-lüüsi { $link }.
etf-admin-panel-link = halduspaneelis
etf-additional-guests = Lisakülalised
etf-guests-none = Külalised ei saa teisi lisada
etf-additional-guests-help = Luba broneerijal kutsuda lisaosalejaid, kes saavad kalendrikutse.
etf-default-view = Vaikimisi kalendrivaade
etf-view-month = Kuu — kalendriruudustik koos aegade loendiga
etf-view-week = Nädal — seitsme päeva veerud koos aegadega
etf-view-column = Veerg — päevad loendis koos aegadega
etf-view-week-short = nädala
etf-view-column-short = veeru
etf-default-view-help = Vaade, mida külalised esimesena näevad. Nad saavad seda igal ajal vahetada.
etf-conflict-calendars = Konfliktide kontrolli kalendrid
etf-conflict-calendars-help = Vali, milliseid kalendreid konfliktide suhtes kontrollida. Kui ühtegi ei vali, kontrollitakse sinu hõivatud kalendreid, kuid mitte kolleegide jagatud kalendreid: vali kõik kalendrid, mis peaksid blokeerima, ka jagatud.
etf-no-resources = Ühtegi jagatud ressurssi pole veel seadistatud. Lisa { $link } mõni (demolabor, koosolekuruum), et seda siin nõuda.
etf-section-access = Ligipääs ja teavitused
etf-visibility-public = Avalik — nähtav sinu profiilil
etf-visibility-internal = Sisemine — iga kolleeg saab luua kutselinke
etf-visibility-private = Privaatne — ainult kutselingiga
etf-visibility-help = Määrab, kes saab seda sündmuse tüüpi näha ja broneerida.
etf-vis-internal = Sisemine
etf-reminder = Broneeringu meeldetuletus
etf-reminder-none = Meeldetuletust ei saadeta
etf-reminder-help = Saada enne kohtumist meeldetuletuskiri nii sinule kui ka külalisele.
etf-guest-footer = E-kirja jalus
etf-guest-footer-placeholder = nt Küsimused? Telefon: +372 600 0000
etf-guest-footer-help = Lisatakse iga e-kirja lõppu, mille külaline selle broneeringu kohta saab, igas keeles. Asendab administraatori määratud vaikejaluse. Ainult rasvane kiri, kursiiv ja lingid.
etf-dynamic-group = Dünaamiline rühmalink
etf-dynamic-group-help = Loo ühekordne kohtumislink, mis kontrollib sinu ja teiste kasutajate saadavust.
etf-dynamic-group-search = Otsi lisatavat kasutajat...
etf-dynamic-group-note = Näidatakse ainult kasutajaid, kes lubavad dünaamilisi rühmalinke.
etf-dynamic-group-url = Rühmalingi aadress
etf-watcher-teams = Jälgivad meeskonnad
etf-watcher-teams-help = Valitud meeskondi teavitatakse igast broneeringust. Nende liikmed saavad broneeringu üle võtta, et sellel osaleda.
etf-watcher-team-locked = See pole sinu meeskond, see jääb alles
etf-watcher-team-private = Privaatne meeskond
etf-save = Salvesta muudatused
etf-create = Loo sündmuse tüüp
etf-js-loading = Laadimine...
etf-js-no-default = Vaikeväärtust pole määratud
etf-js-reset-done = Taastatud!
etf-js-error = Viga
etf-js-remove-limit = Eemalda piirang
etf-period-day = Päevas
etf-period-week = Nädalas
etf-period-month = Kuus
etf-period-year = Aastas

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = Ühtegi päeva pole määratud
etf-hint-every-day = Iga päev
etf-fmt-day-one = %1 päev
etf-fmt-day-other = %1 päeva
etf-fmt-hours = %1 h
etf-fmt-minutes = %1 min
etf-hint-buffer-both = %1 min enne, %2 min pärast
etf-hint-buffer-before = %1 min puhvrit enne
etf-hint-buffer-after = %1 min puhvrit pärast
etf-hint-notice = %1 etteteatamist
etf-hint-no-buffers = Puhvriteta, broneeritav igal ajal
etf-hint-max = Kuni %1
etf-hint-period-day = /päevas
etf-hint-period-week = /nädalas
etf-hint-period-month = /kuus
etf-hint-period-year = /aastas
etf-hint-no-limits = Piiranguteta
etf-hint-confirmation-required = Nõuab kinnitust
etf-hint-auto-confirmed = Kinnitatakse automaatselt
etf-hint-extra-guests-one = kuni %1 lisakülaline
etf-hint-extra-guests-other = kuni %1 lisakülalist
etf-hint-view = %1vaade
etf-hint-reminder = meeldetuletus %1 varem
etf-hint-no-reminder = meeldetuletuseta

etf-guests-up-to =
    { $count ->
        [one] Kuni { $count } lisakülaline
       *[other] Kuni { $count } lisakülalist
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } tund varem
       *[other] { $count } tundi varem
    }

etf-reminder-days =
    { $count ->
        [one] { $count } päev varem
       *[other] { $count } päeva varem
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Lood <strong>avalikku</strong> sündmuse tüüpi &mdash; broneerida saab igaüks, kellel on link.
etf-preset-private = Lood <strong>privaatset</strong> sündmuse tüüpi &mdash; broneerida saavad ainult need, keda kutsud.
etf-preset-internal = Lood <strong>sisemist</strong> sündmuse tüüpi &mdash; iga kolleeg saab broneerimislinki jagada.
etf-preset-team = Lood <strong>meeskonna</strong> sündmuse tüüpi &mdash; broneeringud jaotatakse meeskonnaliikmete vahel.
etf-pattern-hint = Valikuline oma muster. Kohatäited: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Jäta tühjaks, et kasutada haldaja määratud organisatsiooni vaikemustrit.
etf-pattern-random-warning = Selles mustris puudub kohatäide <code>{"{"}random{"}"}</code>. Kaks sama sündmuse tüübi broneeringut samal päeval satuvad samasse ruumi ja teine külaline võib sattuda esimese kohtumisele. Kasuta püsivaid ruume ainult siis, kui just seda soovidki.
etf-webhook-hint = Iga broneeringu kohtumisaadress võetakse webhookist, mille haldaja on seadistanud jaotises Haldus &rarr; Kohtumise webhook. Siia aadressi vaja ei ole.

# Admin panel (templates/admin.html)

admin-page-title = Haldus
admin-action-refused = Toiming keelati:
admin-error-last-admin = See on viimane aktiivne administraator. Anna esmalt administraatori õigused kellelegi teisele või lülita mõni teine administraator sisse.
admin-logo = Ettevõtte logo
admin-logo-help = Kuvatakse avalikel broneerimislehtedel. PNG, JPEG, GIF või WebP, kuni 2 MB.
admin-logo-light = Hele teema
admin-logo-dark = Tume teema
admin-logo-dark-help = Valikuline. Kuvatakse, kui külastaja kasutab tumedat teemat; ilma selleta kasutatakse mõlema teema puhul heledat logo.
admin-logo-refused = Logo jäi salvestamata. Laadi üles PNG-, JPEG-, GIF- või WebP-pilt suurusega kuni 2 MB.
admin-favicon = Favicon
admin-favicon-help = Kuvatakse brauseri vahekaartidel ja järjehoidjates. Soovitatav: ruudukujuline PNG, vähemalt 32×32 pikslit, kuni 512 KB. Kui seda pole, kuvatakse calrsi krabi.
admin-favicon-saved = Favicon on salvestatud.
admin-favicon-refused = Favicon jäi salvestamata. Laadi üles PNG-, JPEG-, GIF- või WebP-pilt suurusega kuni 512 KB.
admin-upload-save-failed = Faili ei õnnestunud serveri andmekataloogi kirjutada. Üksikasjad leiad serveri logist.

# User and team avatar uploads (#307)
avatar-upload-refused = Pilti ei salvestatud. Laadi üles PNG-, JPEG-, GIF- või WebP-pilt, mille suurus on kuni 2 MB.
avatar-upload-save-failed = Pilti ei õnnestunud serverisse salvestada. Proovi hiljem uuesti või palu administraatoril serveri logi kontrollida.
admin-company-link = Ettevõtte link
admin-company-link-help = Avalikel broneerimislehtedel viib logo sellele aadressile. Jäta tühjaks, kui linki pole vaja.
admin-theme = Teema
admin-theme-help = Vali kõigile lehtedele värviteema. Hele ja tume režiim lülituvad sellest sõltumatult; teemad sobituvad mõlemaga.
admin-theme-default = Vaikimisi
admin-theme-default-desc = Puhas sinine
admin-theme-nord-desc = Arktiline härmatis
admin-theme-dracula-desc = Tume lilla
admin-theme-gruvbox-desc = Soe retro
admin-theme-solarized-desc = Ethani klassika
admin-theme-tokyo-desc = Neoonlinn
admin-theme-custom = Kohandatud
admin-theme-custom-desc = Sinu värvid
admin-custom-colors = Kohandatud värvid
admin-color-accent = Rõhuvärv
admin-color-accent-hover = Rõhuvärv hiire all
admin-color-bg = Taust
admin-color-surface = Pind
admin-color-text = Tekst
admin-save-theme = Salvesta teema
admin-users = Kasutajad
admin-user-filter = Filtreeri nime või e-posti järgi…
admin-badge-admin = haldaja
admin-badge-disabled = välja lülitatud
admin-impersonate = Toimeta tema nimel
admin-demote = Võta õigused
admin-promote = Anna õigused
admin-disable = Lülita välja
admin-enable = Lülita sisse
admin-delete = Kustuta
admin-no-users-match = Ükski kasutaja ei vasta filtrile.
admin-no-users = Kasutajaid veel pole.
admin-groups = Rühmad
admin-group-filter = Filtreeri rühma nime järgi…
admin-group-name = Rühma nimi
admin-weight = kaal:
admin-no-groups-match = Ükski rühm ei vasta filtrile.
admin-no-groups = Ühtegi rühma pole veel sünkroonitud. Rühmad tulevad automaatselt sinu OIDC-teenusepakkujalt.
admin-auth-settings = Sisselogimise seaded
admin-registration-enabled = Registreerumine lubatud
admin-allowed-domains = Lubatud e-posti domeenid
admin-allowed-domains-hint = (komadega eraldatud, tühi lubab kõik)
admin-save-auth = Salvesta sisselogimise seaded
admin-system-settings = Süsteemi seaded
admin-base-url = Baasaadress
admin-base-url-help = Selle paigalduse avalik aadress. Kasutatakse OIDC-ümbersuunamistes ja e-kirjade linkides (kinnita/lükka tagasi, tühista, meeldetuletused).
admin-private-hosts = Lubatud privaathostide loend
admin-private-hosts-help = Komadega eraldatud hostinimed, mis tohivad CalDAV-i ja EWS-i allikate puhul osutada privaatsetele või reserveeritud IP-aadressidele (erand SSRF-kaitsest). Lisa ainult hoste, mida ise haldad (näiteks kalendriserver samas Dockeri võrgus). Jäta tühjaks, et kaitse kehtiks kõigi hostide kohta.
admin-trusted-proxies = Usaldatud puhverserverid
admin-trusted-proxies-help = Pöördpuhverserverite aadressid või CIDR-vahemikud, kelle X-Forwarded-For päist usaldatakse klientide eristamisel päringupiirangute jaoks. Jäta tühjaks vaikeväärtuse jaoks (tagasisilmuse, privaatsed, unikaalsed kohalikud ja lingikohalikud vahemikud: puhverserver samas masinas või samas Dockeri võrgus). Sisesta none, kui calrs on otse kättesaadav, et klient ei saaks end teise aadressina esitleda.
admin-trusted-proxies-everyone = Usaldatud puhverserverid: „{ $entry }“ usaldaks iga aadressi ja iga klient saaks end teisena esitleda. Sisesta selle asemel oma puhverserveri aadress või vahemik.
admin-trusted-proxies-invalid = Usaldatud puhverserverid: „{ $entry }“ ei ole IP-aadress ega CIDR-vahemik.
admin-german-formal = Saksakeelne pöördumisviis
admin-german-formal-du = Mitteametlik (du)
admin-german-formal-sie = Viisakas (Sie)
admin-german-formal-help = Kuidas lehed ja e-kirjad pöörduvad külastajate poole, kelle brauser küsib saksa keelt. Kes on valinud keele jaotises Profiil ja seaded, jääb oma valiku juurde.
admin-unset-env = Eemalda keskkonnamuutuja, et seda siit muuta.
admin-save-system = Salvesta süsteemi seaded
admin-status = Olek:
admin-status-enabled = sees
admin-status-disabled = väljas
admin-status-disabled-paren = (väljas)
admin-status-configured = seadistatud
admin-status-not-configured = seadistamata
admin-via-environment = (keskkonna kaudu)
admin-issuer = Väljastaja:
admin-client-id = Kliendi ID:
admin-instance = Paigaldus:
admin-oidc-settings = OIDC seaded
admin-oidc-enabled = OIDC sees
admin-issuer-url = Väljastaja aadress
admin-client-id-label = Kliendi ID
admin-client-secret = Kliendi saladus
admin-keep-current-hint = (jäta tühjaks, et praegune alles jääks)
admin-keep-current-set-hint = (jäta tühjaks, et praegune alles jääks, praegu on määratud)
admin-keep-unchanged = Jäta tühjaks, et midagi ei muutuks
admin-oidc-auto-register = Registreeri uued OIDC kasutajad automaatselt
admin-save-oidc = Salvesta OIDC seaded
admin-google = Google’i kalender (OAuth2)
admin-save-google = Salvesta Google’i OAuth2 seaded
admin-captcha = Captcha
admin-instance-url = Paigalduse aadress
admin-site-key = Saidi võti
admin-secret = Saladus
admin-widget-url = Vidina skripti aadress
admin-widget-url-help = Muuda, kui CDN on blokeeritud. Muudatused jõustuvad kohe pärast salvestamist.
admin-wasm-url = Vidina WASM-faili aadress
admin-wasm-url-help = Koht, kust vidin oma lahendaja laadib. Määra oma Cap-serveri pakutav WASM-fail, et broneerimislehed ei pöörduks enam cdn.jsdelivr.net poole. Jäta tühjaks vaikeväärtuse jaoks.
admin-captcha-wasm-url-invalid = Vidina WASM-faili aadress peab olema täielik http(s) aadress.
admin-captcha-disable-help = Jäta paigalduse aadress, saidi võti ja saladus tühjaks, et captcha broneerimislehtedel välja lülitada.
admin-save-captcha = Salvesta captcha seaded
admin-resources = Ressursid
admin-resources-help = Jagatud broneeritavad ressursid (demolabor, koosolekuruumid), mis põhinevad kalendrivoos. Sündmuse tüüpidega seotuna blokeerib hõivatud ressurss broneeringud.
admin-resource-stats = Sündmusi vahemälus: { $events } &middot; Seotud { $attached } sündmuse tüübiga
admin-never = mitte kunagi
admin-resource-sync-failed = (viimane katse ebaõnnestus: { $error })
admin-writeback-enabled = Kirjutamine: sees ({ $via })
admin-writeback-readonly = Kirjutamine: ainult lugemine
admin-teams-allowed = Lubatud meeskonnad:
admin-teams-allowed-none = pole (ainult üldhaldajad)
admin-sync-now = Sünkrooni kohe
admin-test-write = Testi kirjutamist
admin-delete-resource-confirm = Kas kustutada see ressurss? Sündmuse tüübid, mis seda kasutavad, lõpetavad selle kontrollimise.
admin-name = Nimi
admin-name-help = Jäta tühjaks, et võtta nimi voost.
admin-feed-url = ICS-voo aadress (avaldamisaadress)
admin-feed-url-help = BlueMind: ressursi kalendri avalik või privaatne kalendriaadress.
admin-caldav-url = CalDAV-kogumi aadress (kirjutamiseks)
admin-caldav-url-help = Valikuline. BlueMindi puhul tuletatakse see automaatselt voo aadressist.
admin-caldav-username = CalDAV-i kasutajanimi
admin-caldav-password = CalDAV-i parool
admin-resource-teams = Meeskonnad, kes tohivad seda ressurssi kasutada
admin-resource-teams-help = Nende meeskondade haldajad saavad ressursi oma meeskonna sündmuse tüüpidega siduda. Tühi: ainult üldhaldajad.
admin-no-teams = Meeskondi veel pole.
admin-save-resource = Salvesta ressurss
admin-add-resource = Lisa ressurss
admin-jitsi = Jitsi (automaatselt loodud kohtumislingid)
admin-jitsi-help = Kui sündmuse tüübi asukohaks on „Jitsi (automaatselt loodud ruum)“, koostab calrs iga broneeringu jaoks uue ruumiaadressi, lisades allpool oleva mustri sinu Jitsi baasaadressi järele. Väline API-päring pole vajalik.
admin-display-name = Kuvatav nimi
admin-jitsi-display-name-placeholder = nt Meet DYB
admin-jitsi-display-name-help = Kuvatakse külalistele aja valimisel ja broneerimisvormil. Tühjaks jättes kasutatakse „Videokõne“.
admin-room-pattern = Ruumi nime muster
admin-jitsi-disable-help = Jäta baasaadress tühjaks, et Jitsi automaatne loomine välja lülitada.
admin-save-jitsi = Salvesta Jitsi seaded
admin-meeting-webhook = Kohtumise webhook (oma teenusepakkuja)
admin-webhook-url = Webhooki aadress
admin-webhook-display-name-placeholder = nt Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Kuvatakse külalistele üldise sildi „Videokõne“ asemel.
admin-authentication = Autentimine
admin-auth-none = Puudub
admin-auth-hmac = HMAC-SHA256 (päis X-Calrs-Signature)
admin-shared-secret = Jagatud saladus
admin-webhook-disable-help = Jäta aadress tühjaks, et kohtumise webhook välja lülitada.
admin-save-webhook = Salvesta webhooki seaded
admin-smtp = SMTP seaded
admin-smtp-test-sent = Testkiri saadetud.
admin-smtp-test-failed = Testkirja ei õnnestunud saata. Kontrolli serveri logisid ja oma SMTP seadeid.
admin-smtp-env-error = Viga keskkonnast tulevas SMTP seadistuses:
admin-smtp-host = Host:
admin-smtp-from = Saatja:
admin-smtp-enabled = SMTP sees
admin-host = Host
admin-port = Port
admin-tls-mode = TLS-i režiim
admin-tls-starttls = STARTTLS (port 587)
admin-tls-implicit = Kaudne TLS (port 465)
admin-tls-none = Puudub, krüptimata (ainult kohalik MTA)
admin-smtp-username-hint = (jäta tühjaks autentimiseta edastuse jaoks)
admin-from-email = Saatja e-posti aadress
admin-from-name = Saatja nimi
admin-save-smtp = Salvesta SMTP seaded
admin-send-test-email = Saada testkiri aadressile
admin-send-test-email-hint = (vaikimisi sinu konto e-posti aadress)
admin-send-test-email-btn = Saada testkiri
admin-smtp-clear-confirm = Kas kustutada andmebaasi salvestatud SMTP seadistus?
admin-clear-db-config = Kustuta andmebaasi seadistus
admin-sms = SMS-i seaded
admin-sms-help = Valikuline. Lühisõnumeid saadetakse ainult nende sündmuse tüüpide broneeringute puhul, kus „SMS-teavitused“ on sisse lülitatud, ja ainult siis, kui külaline jättis telefoninumbri.
admin-sms-test-sent = Testsõnum saadetud.
admin-sms-test-checked = Pääsuandmed aktsepteeritud.
admin-sms-test-error = SMS-lüüs lükkas päringu tagasi.
admin-sms-captcha-warning = Broneerimisvorm on avalik ja saaja numbri annab külaline, seega on captchata SMS avatud edastuskanal, mille eest võib arve tulla sinule. Seadista ülal captcha ja piira sihtriike oma lüüsi enda seadetes.
admin-sms-sent-today = Täna saadetud:
admin-sms-segments-today = Täna arveldatud segmente:
admin-sms-unknown-today = Lüüsilt vastuseta, limiidi sisse arvestatud:
admin-sms-of-cap = { $cap }-st
admin-sms-config-error = Viga SMS-i seadistuses:
admin-sms-gateway = Lüüs:
admin-sms-account = Konto:
admin-sms-sender = Saatja:
admin-sms-enabled = SMS sees
admin-sms-gateway-label = Lüüs
admin-required-on-switch = Nõutav lüüsi vahetamisel
admin-sms-docs = { $provider } API dokumentatsioon
admin-sms-country = Vaikimisi riigi suunakood
admin-sms-country-hint = (kasutatakse, kui külalised sisestavad kohaliku numbri)
admin-sms-daily-cap = Päevalimiit
admin-sms-daily-cap-hint = (arveldatavaid SMS-segmente UTC-päevas kogu paigalduse kohta, 0 tähendab piiranguta)
admin-sms-daily-cap-help = Kuni 160 märgiga sõnum on üks segment, või kuni 70 märki, kui selles on GSM-tähestikku mittekuuluv märk; pikema sõnumi eest arveldatakse üks segment iga 153 märgi (67) kohta ning ka testsõnumid lähevad arvesse. Limiidi ületamisel lõpetab calrs lühisõnumite saatmise ja jätkab e-kirjadega, nii et ükski broneering ei ebaõnnestu otsa saanud SMS-eelarve tõttu.
admin-save-sms = Salvesta SMS-i seaded
admin-send-test-sms = Saada testsõnum numbrile
admin-send-test-sms-hint-check = (jäta tühjaks, et kontrollida ainult pääsuandmeid)
admin-send-test-sms-hint-e164 = (E.164 vormingus)
admin-test-gateway = Testi lüüsi
admin-sms-clear-confirm = Kas kustutada andmebaasi salvestatud SMS-i seadistus?
admin-sms-allow-all = Luba igal kasutajal oma sündmuse tüüpidel SMS sisse lülitada
admin-sms-allow-all-help = Vaikimisi väljas: lühisõnumid kulutavad siin seadistatud konto krediiti, seega tohivad sündmuse tüübi SMS-režiimi lülitada ainult haldajad.
admin-save-policy = Salvesta reegel
admin-guest-footer = Külalistele saadetavate e-kirjade jalus
admin-guest-footer-help = Lühike tekst, mis lisatakse igale külalistele ja osalejatele saadetavale e-kirjale: kinnitused, meeldetuletused, tühistamised jne. Võõrustajale ja broneeringu üle võtnud meeskonnaliikmele saadetavaid e-kirju see ei muuda.
admin-guest-footer-default = Vaikejalus
admin-guest-footer-default-help = Kasutatakse, kui sündmuse tüübil pole oma jalust. Sama tekst saadetakse kõigis keeltes. Ainult rasvane kiri, kursiiv ja lingid.
admin-guest-footer-allow-all = Luba igal kasutajal määrata jalus oma sündmuse tüüpidele
admin-guest-footer-allow-all-help = Vaikimisi väljas: jalus lahkub selle serveri nime all, seega saavad selle kirjutada ainult administraatorid. Sündmuse tüübil määratud jalus asendab ülaltoodud vaikejaluse.
admin-save-guest-footer = Salvesta jalus

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Kopeeri
admin-copied = Kopeeritud
admin-sections = Halduse jaotised
admin-tab-overview = Ülevaade
admin-tab-users = Kasutajad
admin-tab-access = Sisselogimine ja turvalisus
admin-tab-notifications = E-post ja SMS
admin-tab-meetings = Koosolekulingid
admin-tab-resources = Ressursid
admin-tab-branding = Välimus
admin-tab-system = Süsteem
admin-att-title = Vajab tähelepanu
admin-mast-users = { $count ->
    [one] { $count } kasutaja
   *[other] { $count } kasutajat
}
admin-mast-bookings = { $count ->
    [one] { $count } broneering
   *[other] { $count } broneeringut
}
admin-mast-attention = { $count ->
    [one] { $count } asi vajab tähelepanu.
   *[other] { $count } asja vajab tähelepanu.
}
admin-mast-clear = Miski ei vaja tähelepanu.
admin-sev-failing = Tõrge
admin-sev-missing = Puudub
admin-sev-off = Väljas
admin-sev-exposed = Avatud
admin-sev-expiring = Aegub
admin-sev-stale = Vananenud
admin-fig-title = Põhinäitajad
admin-chart-week-short = Näd { $week }
admin-chart-now = praegu
admin-chart-ended-key = Tühistatud või tagasi lükatud, loetud iga nädala all
admin-pct = { $value }%
admin-att-review = Vaata üle
admin-att-smtp-error = Keskkonnast tulev SMTP seadistus on vigane: ühtegi e-kirja ei saadeta.
admin-att-smtp-missing = E-post pole seadistatud: külalised ja võõrustajad ei saa kinnitusi, meeldetuletusi ega tühistusteateid.
admin-att-smtp-disabled = E-posti saatmine on välja lülitatud.
admin-att-sources-failing = Kalendriallikad, mille sünkroonimine ebaõnnestub
admin-att-writeback = Eelseisvad broneeringud, mis puuduvad võõrustaja kalendrist
admin-att-sms-captcha = SMS on seadistatud ilma captchata: avalikku broneerimisvormi saab kasutada tasuliste sõnumite saatmiseks.
admin-att-resources-failing = Ressursivood, mille sünkroonimine ebaõnnestub
admin-att-pending-expiring = Ootel taotlused, mis aeguvad 24 tunni jooksul
admin-att-sources-stale = Kalendriallikad, mida pole sünkroonitud üle 24 tunni
admin-att-base-url = Avalik baas-URL on määramata: e-kirjade lingid ja ühekordse sisselogimise ümbersuunamised ei pruugi töötada.
admin-kpi-bookings = Broneeringud, viimased 30 päeva
admin-kpi-prev = Eelmised 30 päeva: { $count }
admin-kpi-upcoming = Eelseisvad kohtumised
admin-kpi-upcoming-week = Järgmised 7 päeva: { $count }
admin-kpi-pending = Ootel taotlused
admin-kpi-pending-expiring = Aeguvad 24 tunni jooksul: { $count }
admin-kpi-pending-none = Midagi ei oota kinnitamist
admin-kpi-pending-ok = Ükski ei aegu 24 tunni jooksul
admin-kpi-active = Aktiivsed kasutajad
admin-kpi-active-sub = Sisse loginud viimase 30 päeva jooksul, kõigist lubatud kontodest
admin-chart-weekly = Broneeringud nädalas
admin-chart-weekly-help = Igal nädalal tehtud broneeringud viimase 12 nädala jooksul, praeguse oleku järgi.
admin-series-confirmed = Kinnitatud
admin-series-pending = Ootel
admin-series-ended = Tühistatud või tagasi lükatud
admin-chart-bar-label = Nädal alates { $week }: kinnitatud { $confirmed }, ootel { $pending }, tühistatud või tagasi lükatud { $ended }
admin-chart-table = Näita tabelina
admin-chart-week = Nädal alates
admin-chart-total = Kokku
admin-chart-empty = Viimase 12 nädala jooksul pole broneeringuid.
admin-status-title = Broneeringud oleku järgi
admin-status-empty = Broneeringuid veel pole.
admin-st-cancelled = Tühistatud
admin-st-declined = Tagasi lükatud
admin-svc-title = Teenused
admin-svc-email = E-post (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Ühekordne sisselogimine (OIDC)
admin-svc-google = Google'i kalender
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Iseregistreerimine
admin-svc-jitsi = Jitsi koosolekulingid
admin-svc-webhook = Koosolekute veebihaak
admin-svc-base-url = Avalik baas-URL
admin-state-error = viga
admin-top-event-types = Enim broneeritud sündmuse tüübid
admin-top-hosts = Kõige hõivatumad võõrustajad
admin-top-help = Viimase 90 päeva jooksul tehtud kinnitatud broneeringud.
admin-top-empty = Viimase 90 päeva jooksul pole kinnitatud broneeringuid.
admin-top-team = meeskond
admin-health-title = Kalendrite seisund
admin-health-help = Iga kalendriallika sünkroonimise olek ja broneeringud, mida ei õnnestunud võõrustaja kalendrisse kirjutada.
admin-health-healthy = Korras
admin-health-failing = Vigased
admin-health-stale = Sünkroonimata 24 h
admin-health-disabled = Välja lülitatud
admin-health-writeback-count = Ebaõnnestunud kirjutamised
admin-health-no-sources = Ühtegi kalendriallikat pole veel ühendatud.
admin-health-failing-title = Allikad, mille sünkroonimine ebaõnnestub
admin-health-col-source = Allikas
admin-health-col-owner = Omanik
admin-health-col-error = Viimane viga
admin-health-col-since = Vigane alates
admin-health-attempts = Ebaõnnestunud katsed: { $count }
admin-health-owner-hint = Saadavust arvutatakse edasi viimase õnnestunud sünkroonimise põhjal. Omanik näeb viga oma kalendriallikate lehel ja saab e-kirja, kui see püsib.
admin-health-writeback-title = Broneeringud, mis puuduvad võõrustaja kalendrist
admin-health-col-booking = Broneering
admin-health-col-host = Võõrustaja
admin-health-col-retry = Uuesti proovimine
admin-health-retrying = proovitakse uuesti
admin-health-retry-exhausted = katsed ammendatud
admin-health-resources-title = Ressursivood, mille sünkroonimine ebaõnnestub
admin-inv-title = Ülevaade arvudes
admin-inv-users = Kasutajakontod
admin-inv-users-sub = Haldajad: { $admins }, välja lülitatud: { $disabled }
admin-inv-signin-sub = Parool: { $local }, SSO: { $sso }
admin-inv-new-users = Uued kontod, 30 päeva
admin-inv-mfa-sub = Kohalikud kontod, millel on kaheastmeline autentimine
admin-inv-teams = Meeskonnad
admin-inv-groups-sub = OIDC rühmad: { $count }
admin-inv-event-types = Sündmuse tüübid
admin-inv-event-types-sub = Lubatud: { $enabled }, meeskonna: { $team }
admin-inv-bookings = Broneeringud
admin-inv-bookings-sub = Kinnitatud: { $count }
admin-inv-sources = Kalendriallikad
admin-inv-sources-sub = Lubatud: { $count }
admin-inv-resources-failing = Vigased vood: { $count }
admin-inv-sms = SMS, viimased 30 päeva
admin-inv-sms-today = täna: { $count }
admin-users-filter-label = Filtreeri kasutajaid
admin-filter-all = Kõik
admin-filter-admins = Haldajad
admin-filter-disabled = Välja lülitatud
admin-filter-never = Pole kunagi sisse loginud
admin-provider-local = Parool
admin-provider-oidc = SSO
admin-col-user = Kasutaja
admin-col-role = Roll
admin-col-signin = Sisselogimine
admin-col-last = Viimane sisselogimine
admin-col-created = Liitus
admin-col-actions = Toimingud
admin-user-actions = Toimingud: { $name }
admin-role-user = liige
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Kustuta jäädavalt
admin-users-shown = %1 / %2 kasutajat

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = Kas kustutada kasutaja { $email } jäädavalt?{"\u000A"}{"\u000A"}See eemaldab tema kasutajakonto, ajaplaneerimise profiili, kalendriallikad, sündmuse tüübid ja kõik andmed, mis kuuluvad ainult temale. Varasemad broneeringud kustutatakse koos tema sündmuse tüüpidega.{"\u000A"}{"\u000A"}OIDC/SSO kasutajate puhul: kui automaatne registreerumine on sees, luuakse see inimene järgmisel sisselogimisel uuesti.{"\u000A"}{"\u000A"}Seda ei saa tagasi võtta.
admin-system-settings-help = Avalik aadress ja võrguturbe seaded. Neid saab määrata ka keskkonnamuutujatega <code>CALRS_BASE_URL</code> ja <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. Kui keskkonnamuutuja on määratud, <strong>on sellel eelis</strong> allpool oleva väärtuse ees.
admin-set-by-env = määratud keskkonnast ({ $var }), tühistab salvestatud väärtuse
admin-google-help = Google’i kalendri sidumiseks loo OAuth2 pääsuandmed <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console’is</a>. Luba <strong>CalDAV API</strong> (hõivatud aegade lugemiseks ja broneeringute kirjutamiseks) ning <strong>Google Calendar API</strong> (Google Meeti linkide jaoks) ja lisa seejärel { $redirect_uri } lubatud ümbersuunamisaadressiks.
admin-room-pattern-help = Saadaolevad kohatäited: <code>{"{"}username{"}"}</code> (korraldaja), <code>{"{"}event{"}"}</code> (sündmuse tüübi identifikaator), <code>{"{"}date{"}"}</code> (AAAAKKPP), <code>{"{"}random{"}"}</code> (8 märki). Vaikimisi: { $default }.
admin-room-pattern-warning = Ilma kohatäiteta <code>{"{"}random{"}"}</code> on ruumi nimi ettearvatav: kaks külalist, kes broneerivad sama sündmuse tüübi samal päeval, satuvad ühte ruumi ja näevad teineteise kohtumist. Püsivad ruumid on lubatud (näiteks üks isiklik ruum korraldaja kohta), kuid lülita see sisse ainult siis, kui mõistad tagajärgi.
admin-meeting-webhook-help = Kui sündmuse tüübi asukohaks on „Webhook (oma teenusepakkuja)“, saadab calrs kinnitamisel broneeringu andmed POST-päringuga sellele aadressile ja ootab vastuseks JSON-keha <code>{"{"}"url": "https://..."{"}"}</code>.
admin-auth-hmac-help = HMAC-i korral saadab calrs päringu töötlemata kehast arvutatud <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code>.
admin-tls-none-warning = Vali <strong>Puudub</strong> ainult selles masinas töötava edastusteenuse jaoks, mis ei paku STARTTLS-i või mille sertifikaat on ise allkirjastatud. Kirjad ja kõik pääsuandmed liiguvad siis krüptimata kujul.
admin-smtp-env-error-help = Paranda keskkonnamuutujad <code>CALRS_SMTP_*</code> või eemalda need, et hallata SMTP-d siit andmebaasist.
admin-smtp-env-managed = Hallatakse <strong>keskkonnamuutujatega</strong> (need on andmebaasist ülimuslikud). Muuda muutujaid <code>CALRS_SMTP_*</code> või eemalda need, et hallata SMTP-d siit.
admin-smtp-env-help = Teise võimalusena seadista keskkonnamuutujatega (need on siinsest ülimuslikud): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> või <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Kohustuslikud on ainult <code>CALRS_SMTP_HOST</code> ja <code>CALRS_SMTP_FROM_EMAIL</code>; jäta kasutajanimi ja parool välja, et edastada kirju kohaliku MTA kaudu ilma autentimiseta.
admin-sms-env-error-help = Paranda keskkonnamuutujad <code>CALRS_SMS_*</code> või eemalda need, et hallata SMS-i siit andmebaasist.
admin-sms-env-managed = Hallatakse <strong>keskkonnamuutujatega</strong> (need on andmebaasist ülimuslikud). Muuda muutujaid <code>CALRS_SMS_*</code> või eemalda need, et hallata SMS-i siit.
admin-sms-env-help = Teise võimalusena seadista keskkonnamuutujatega (need on siinsest ülimuslikud): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>Twilio prooviredžiim on sees</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Külalised saavad tegeliku sõnumi asemel Twilio eelmääratud malli <code>sms_appointment_reminders</code> ja kohale jõuavad ainult sinu Twilio konsoolis kinnitatud numbrid. See on abivahend proovikontode testimiseks. Eemalda muutuja, enne kui hakkad broneeringuid vastu võtma.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Vali protokoll, mida sinu server räägib. EWS on mõeldud kohapeal majutatud Exchange 2019/2016/2013 jaoks.

admin-sms-going-live = <strong>Enne päriskasutusse minekut:</strong> piira oma lüüsis sihtriike (Twilios kannab see nime Geo Permissions), hoia konto ettemaksuga ja ilma automaatse laadimiseta, ning jäta captcha sisse. Need kolm meedet piiravad koos, kui kalliks võib SMS pumping’u katse minna.

troubleshoot-heading = Saadavuse tõrkeotsing

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = Nimi ja identifikaator on kohustuslikud.
form-error-team-name-length = Nimi tohib olla kuni 255 tähemärki pikk.
form-error-team-description-length = Kirjeldus tohib olla kuni 5000 tähemärki pikk.
form-error-slug-charset = Identifikaator tohib sisaldada ainult väiketähti, numbreid ja sidekriipse.
form-error-slug-reserved = See identifikaator on reserveeritud. Palun vali mõni muu.
form-error-team-slug-taken = Selle identifikaatoriga meeskond on juba olemas.
form-error-title-required = Identifikaatori loomiseks on vaja pealkirja.
form-error-event-type-slug-taken = Selle identifikaatoriga sündmuse tüüp on juba olemas.
form-error-event-type-slug-taken-team = Selles meeskonnas on juba selle identifikaatoriga sündmuse tüüp.
form-error-event-type-title-required = Pealkiri on kohustuslik.
form-error-event-type-title-length = Pealkiri võib olla kuni 255 märki pikk.
form-error-event-type-duration = Kestus peab olema täisarv minuteid vahemikus 1 kuni 1440 (24 tundi).
form-error-event-type-number = Puhvrid, vähim etteteatamisaeg, meeldetuletus ja lisakülaliste arv peavad olema täisarvud, 0 või rohkem.
form-error-event-type-horizon = Broneerimishorisont peab olema täisarv päevi, 0 või rohkem. Piirangu puudumisel jäta väli tühjaks.
form-error-location-required = Asukoha andmed on kohustuslikud (näiteks videokõne link, telefoninumber või aadress).
form-error-bookable-range-order = Lõppkuupäev peab olema alguskuupäeval või hiljem.
form-error-bookable-range-invalid = Sisesta kuupäevad kujul AAAA-KK-PP.
form-error-not-team-admin = Sa ei ole selle meeskonna haldaja.
form-error-no-account = Ajaplaneerimise profiili ei leitud. Palun võta ühendust haldajaga.
form-error-all-fields-required = Kõik väljad on kohustuslikud.
form-error-encryption = Krüptimise viga.
form-error-connection-failed = Ühendus ebaõnnestus: { $error }. Kontrolli aadressi ja pääsuandmeid või märgi „Jäta ühenduse test vahele“, et ikkagi salvestada.

# Settings page flash (src/web/mod.rs)

settings-saved = Seaded salvestatud.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = Nimi peab olema 1 kuni 255 tähemärki pikk.
settings-error-username-length = Kasutajanimi peab olema vähemalt 2 tähemärki pikk.
settings-error-username-taken = See kasutajanimi on juba võetud.
settings-error-booking-email = Palun sisesta kehtiv broneeringute e-posti aadress.
settings-error-save-failed = Seadete salvestamine ebaõnnestus.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = Meeskonda ei leitud või sa ei ole selle haldaja.
error-team-not-found = Meeskonda ei leitud.
error-event-type-not-found = Sündmuse tüüpi ei leitud.
error-decrypt-failed = Salvestatud pääsuandmeid ei õnnestunud dekrüptida.
error-source-not-found = Allikat ei leitud.
error-source-no-password = Sellel allikal pole salvestatud parooli.
error-oauth-invalid-state = Vigane olekuparameeter. Palun proovi uuesti.
error-oauth-no-code = Autoriseerimiskoodi ei saadud.
error-oauth-not-configured = Google OAuth2 ei ole seadistatud.
error-no-scheduling-account = Ajaplaneerimise profiili ei leitud.
error-private-event-type-not-found = Privaatset sündmuse tüüpi ei leitud.
error-access-denied = Ligipääs keelatud.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = See aeg ei ole enam saadaval.
error-slot-too-soon = See aeg ei ole enam saadaval (liiga lühikese etteteatamisega).
error-slot-beyond-horizon = See aeg jääb broneerimisaknast välja.
error-slot-not-yet-bookable = Seda aega ei saa veel broneerida.
error-invite-required = See sündmuse tüüp nõuab kutselinki.
error-invite-invalid = Vigane kutselink.
error-invite-expired = See kutselink on aegunud.
error-invite-used = See kutselink on juba kasutatud.
error-invalid-date = Vigane kuupäev.
error-invalid-time = Vigane kellaaeg.
error-invalid-date-format = Vigane kuupäevavorming.
error-invalid-time-format = Vigane kellaajavorming.
error-too-many-bookings = Liiga palju broneerimiskatseid. Palun proovi mõne minuti pärast uuesti.
error-too-many-requests = Liiga palju päringuid. Palun proovi hiljem uuesti.
error-no-members-available = Ükski meeskonnaliige ei ole sel ajal saadaval.
error-dynamic-group-public-only = Dünaamilised rühmalingid on saadaval ainult avalike sündmuse tüüpide puhul.
error-user-not-found = Kasutajat ei leitud.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Captcha kontroll ebaõnnestus
bae-title-invalid-booking = Vigased broneeringu andmed
bae-title-unavailable = Praegu pole saadaval
bae-title-cannot-approve = Seda broneeringut ei saa kinnitada
bae-title-invalid-link = Vigane link
bae-title-invalid-or-expired = Vigane või aegunud link
bae-title-booking-not-found = Broneeringut ei leitud
bae-title-already-approved = Juba kinnitatud
bae-title-already-declined = Juba tagasi lükatud
bae-title-already-cancelled = Juba tühistatud
bae-title-booking-cancelled = Broneering tühistatud
bae-title-booking-declined = Broneering tagasi lükatud

# Booking action error page: bodies

bae-body-go-back = Palun mine tagasi ja proovi uuesti.
bae-body-unavailable = Korraldaja ei võta sellele kuupäevale rohkem broneeringuid vastu. Palun vali mõni muu kuupäev või vaata hiljem uuesti.
bae-body-resource-gone = Vajalik ressurss ei ole sel ajal enam saadaval. Palu külalisel valida mõni muu aeg.
bae-body-no-claim-token = Ülevõtmistokenit ei antud.
bae-body-claim-invalid = See link ei kehti enam.
bae-body-booking-gone = Seda broneeringut enam ei ole.
bae-body-decline-link-invalid = See tagasilükkamise link on vigane, aegunud või on broneering juba menetletud.
bae-body-cancel-link-invalid = See tühistamise link on vigane, aegunud või on broneering juba tühistatud.
bae-body-cancel-link-invalid-short = See tühistamise link on vigane või aegunud.
bae-body-reschedule-link-invalid = See aja muutmise link on vigane, aegunud või on broneering juba menetletud.
bae-body-approval-link-invalid = See kinnitamise link on vigane või aegunud.
bae-body-already-approved = See broneering on juba kinnitatud.
bae-body-already-declined = See broneering on juba tagasi lükatud.
bae-body-already-cancelled = See broneering on juba tühistatud.
bae-body-was-cancelled = See broneering tühistati.
bae-body-declined-by-host = Korraldaja lükkas selle broneeringu tagasi.

# Booking form validation (src/web/mod.rs)

validate-name-length = Nimi peab olema 1 kuni 255 tähemärki pikk.
validate-email-length = E-posti aadress peab olema 1 kuni 255 tähemärki pikk.
validate-email-invalid = Palun sisesta kehtiv e-posti aadress.
validate-notes-length = Märkused ei tohi olla pikemad kui 5000 tähemärki.
validate-date-too-far = Rohkem kui aasta ette ei saa broneerida.
validate-guest-footer-too-long = E-kirja jalus võib olla kuni 500 tähemärki pikk.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = See sündmuse tüüp ei luba lisakülalisi.
guests-too-many =
    { $max ->
        [one] Võid lisada kõige rohkem ühe lisakülalise.
       *[other] Võid lisada kõige rohkem { $max } lisakülalist.
    }
guests-invalid-email = Vigane lisakülalise e-posti aadress: { $email }
dynamic-group-min-usernames = Dünaamilise grupi lingid vajavad vähemalt kahte kasutajanime.
dynamic-group-user-not-found = Kasutajat „{ $username }“ ei leitud.
dynamic-group-user-opted-out = Kasutaja „{ $username }“ ei ole dünaamilise grupi linke lubanud.

error-slot-unavailable-member = See aeg ei ole enam saadaval ({ $username } on hõivatud).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Taotlus aegus: { $event }, { $date } kell { $time } ({ $tz }). Vastust ei tulnud, vali palun muu aeg.
email-pending-expired-status = Taotlus aegus
email-pending-expired-headline = Sinu broneerimistaotlus aegus: korraldaja ei vastanud õigel ajal. Vali palun muu aeg.
email-pending-expired-action = Vali muu aeg
bae-body-host-busy = Korraldaja (või vajalik meeskonnaliige) ei ole sel ajal enam vaba. Palu külalisel valida mõni muu aeg.
bae-body-host-not-synced = Ühe korraldaja Microsofti kalender pole veel esimest sünkroonimist lõpetanud, seega ei tea calrs, kas see aeg on vaba. Proovi minuti pärast uuesti või vaata allika sünkroonimisviga kalendriallikate all.
bookings-error-generic = Midagi läks valesti.
bookings-error-no-bookable-dates = Sellel sündmuse tüübil pole enam broneeritavaid kuupäevi, nii et külaline ei saaks uut aega valida. Pikenda kõigepealt selle kuupäevavahemikku.
bookings-error-reschedule-pending = Külaliselt on juba palutud uus aeg valida ja ta pole veel vastanud.
bookings-error-reschedule-resend-too-soon = Palve saadeti külalisele vähem kui tund tagasi. Proovi hiljem uuesti.
bookings-resend-reschedule = Saada palve uuesti
bookings-resend-reschedule-hint = Saada külalisele sama link uuesti (kõige rohkem kord tunnis)
troubleshoot-detail-pending-request = { $title } (ootel taotlus)
troubleshoot-detail-claimed-booking = { $title } (üle võetud broneering)
troubleshoot-detail-unsupported-recurrence = { $calendar } (kordusreegel, mida calrs ei oska lugeda, loetakse algusest peale hõivatuks)
etf-pending-blocks-slot = Ootel taotlused blokeerivad aja
etf-pending-blocks-slot-help = Kuni taotlus ootab sinu vastust, ei saa keegi teine seda aega broneerida, ei selles ega sinu teistes sündmuse tüüpides.
etf-pending-expiry = Taotluste aegumine
etf-pending-expiry-help = Taotlus, millele sa selleks ajaks vastanud pole, lükatakse automaatselt tagasi ja külalisel palutakse valida muu aeg. Tähtaeg saabub varem, kui kohtumine on liiga lähedal, et keegi teine saaks seda aega veel broneerida. Poole aja peal saad ühe meeldetuletuse.
etf-pending-expiry-never = Mitte kunagi

etf-pending-expiry-hours =
    { $hours ->
        [one] { $hours } tunni pärast
       *[other] { $hours } tunni pärast
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Saatja:
email-sender-via = { $host } { $instance } kaudu
email-date-at-time = { $date } kell { $time }
email-detail-phone = Telefon:
email-detail-expires = Aegub:
email-detail-new-date = Uus kuupäev:
email-detail-new-time = Uus kellaaeg:
email-detail-previous = Varem:
email-detail-requested = Soovitud:
email-detail-originally = Algselt:
email-detail-organizer = Korraldaja:
email-detail-booked-by = Broneerija:
email-detail-invited-by = Kutsuja:
email-detail-message = Sõnum:
email-action-approve = Kinnita
email-action-decline = Lükka tagasi
email-action-pick-new-time = Vali uus aeg
email-host-approve-line = Kinnita: { $url }
email-host-decline-line = Lükka tagasi: { $url }
email-host-approval-dashboard = Logi oma töölauale sisse, et see broneering kinnitada või tagasi lükata.
email-host-new-subject = Uus broneering: { $event }, { $guest } ({ $date })
email-host-new-heading = Uus broneering!
email-host-new-message = { $guest } broneeris sinuga aja.
email-host-confirmed-subject = Kinnitatud: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Broneering kinnitatud
email-host-confirmed-message = Kinnitasid broneeringu külalisega { $guest }.
email-host-confirmed-footer = Sündmus on lisatud sinu kalendrisse.
email-host-sync-failure-subject = Vajab tegutsemist: sündmuse { $event } kalendrit ei uuendatud ({ $date })
email-host-sync-failure-heading = Sinu kalendrit ei uuendatud
email-host-sync-failure-intro = See broneering nihkus, kuid calrs ei saanud sündmust sinu Google'i kalendris uuendada. Külalisel on uus aeg, sinu kalender näitab endiselt vana.
email-host-sync-failure-action = Ava sündmus Google'i kalendris ja nihuta see ülaltoodud ajale. Nihuta olemasolevat sündmust, ära loo seda uuesti, muidu lakkab külalisel juba olev Google Meeti link töötamast.
email-writeback-failure-subject = Vajalik tegevus: { $event } ({ $date }) puudub su kalendrist
email-writeback-failure-heading = Broneering puudub su kalendrist
email-writeback-failure-intro = calrs ei saanud seda broneeringut ka mitme katse järel su kalendrisse lisada. Broneering on kinnitatud ja külalisel on kutse.
email-writeback-failure-action = Lisa sündmus ise oma kalendrisse, et sa sellest ilma ei jääks, ja kontrolli calrsis kalendriallikat. calrs proovib veel mõne tunni; selle broneeringu kohta sa seda kirja enam ei saa.
email-detail-error = Viga:
email-source-failure-subject = Vajalik tegevus: kalendriallikas „{ $source }“ ei sünkrooni
email-source-failure-heading = Kalendriallikas lõpetas sünkroonimise
email-source-failure-intro = calrs ei ole saanud seda kalendriallikat üle tunni aja sünkroonida. Su broneerimislehed pakuvad endiselt aegu, kuid need põhinevad viimasel õnnestunud sünkroonimisel, nii et pärast seda lisatud või nihutatud sündmusi ei arvestata.
email-source-failure-action = Kontrolli allikat kalendriallikate lehel: tavaliselt on põhjus aegunud parool või tühistatud ligipääs. Sellest allikast kuuled uuesti ainult siis, kui see taastub ja siis jälle katki läheb.
email-detail-source = Kalendriallikas:
email-detail-failing-since = Vigane alates:
email-host-reminder-subject = Meeldetuletus: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Eelseisev broneering
email-host-reminder-message = Meeldetuletus: sul on varsti broneering külalisega { $guest }.
email-host-cancel-subject = Tühistatud: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = Tühistasid selle broneeringu.
email-host-cancel-message-by-guest = { $guest } tühistas oma broneeringu.
email-host-approval-subject = Vajab tegutsemist: { $event }, { $guest } ({ $date })
email-host-approval-heading = Vajab tegutsemist
email-host-approval-message = { $guest } soovib sinuga aega broneerida.
email-host-approval-reminder-subject = Meeldetuletus: { $guest } ootab sinu vastust ({ $event }, { $date })
email-host-approval-reminder-heading = Meeldetuletus: vajab tegutsemist
email-host-approval-reminder-message = { $guest } ootab endiselt sinu vastust. Kui sa ei vasta, lükatakse taotlus automaatselt tagasi { $deadline }.
email-host-approval-footer = Saad seda hallata ka oma töölaualt.
email-host-expired-subject = Aegunud: { $event }, { $guest } ({ $date })
email-host-expired-heading = Broneerimistaotlus aegus
email-host-expired-message = Keegi ei vastanud külalise { $guest } taotlusele enne tähtaega, seega lükati see automaatselt tagasi ja külalisel paluti valida muu aeg.
email-host-expired-footer = Seda, kui kaua taotlused ootavad, saad muuta sündmuse tüübi seadetes.
email-host-reschedule-request-subject = Ajamuutmise taotlus: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } soovib oma broneeringu aega muuta.
email-watcher-claim-subject = Ülevõtmiseks: { $event }, { $guest } ({ $date })
email-watcher-claim-message = Uus broneering on ülevõtmiseks saadaval. Klõpsa allpool, et liituda osalejana.
email-watcher-claim-link = Võta see broneering üle: { $url }
email-watcher-claim-footer = Saad selle üle võtta ka oma töölaualt.
email-claim-confirmed-subject = Broneering üle võetud: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = Sind lisatakse selle kohtumise osalejaks.
email-attendee-greeting = Tere,
email-attendee-message = Sind lisati broneeringu osalejaks.
email-attendee-rescheduled-message = Broneering, milles sa osaled, on viidud uuele ajale.
email-attendee-cancelled-message = Broneering, milles sa osaled, on tühistatud.
email-attendee-cancelled-subject = Tühistatud: { $event }
email-original-booking-cancelled = Sinu esialgne broneering on samuti tühistatud.
email-pick-new-time-subject = Aja muutmine: { $event }, vali palun uus aeg
email-pick-new-time-message = { $host } peab sinu broneeringu aega muutma. Vali palun uus aeg.
email-pick-new-time-link = Vali uus aeg: { $url }
email-rescheduled-message = { $host } muutis sinu broneeringu aega.
email-reschedule-approved-message = { $host } kinnitas sinu broneeringu uue aja.
email-rescheduled-ics-attached-plain = Uuendatud kalendrikutse on manuses.
email-rescheduled-ics-attached-html = Uuendatud kalendrikutse on selle kirja manuses.
email-need-to-reschedule = Kas soovid aega muuta? { $url }
email-invite-subject = { $host } kutsus sind broneerima: { $event }
email-invite-message = { $host } kutsus sind broneerima: { $event }
email-invite-link = Klõpsa alloleval lingil, et aeg valida:
email-invite-action = Vali aeg
email-cancel-reason-calendar-deleted = Korraldaja kustutas kalendrisündmuse.

# Embed snippet generator (templates/embed.html)
embed-page-title = Manustamine — { $title }
embed-heading = Manustamine: { $title }
embed-subtitle = Loo koodijupp, et manustada see sündmuse tüüp oma veebisaidile.
embed-warn-internal = Tähelepanu: see sündmuse tüüp on <strong>sisemine</strong>. Manustatud lehe külastajad vajavad broneerimiseks kehtivat kutselinki — loodud koodijupp seda ei sisalda. Otse manustamiseks kaalu nähtavuse muutmist avalikuks.
embed-warn-private = Tähelepanu: see sündmuse tüüp on <strong>privaatne</strong>. Manustatud lehe külastajad vajavad broneerimiseks kehtivat kutselinki — loodud koodijupp seda ei sisalda. Otse manustamiseks kaalu nähtavuse muutmist avalikuks.
embed-warn-private-team = Tähelepanu: see meeskond on <strong>privaatne</strong>. Manustatud lehe külastajad ei saa ilma meeskonna kutselingita broneerida — loodud koodijupp seda ei sisalda. Otse manustamiseks kaalu meeskonna muutmist avalikuks.
embed-need-username = Enne selle sündmuse tüübi manustamist pead määrama <strong>kasutajanime</strong> — manustamislink on { $path }. { $link } ja tule siis tagasi.
embed-need-username-link = Määra seadetes kasutajanimi
embed-username-placeholder = kasutajanimi
embed-tab-inline = Lehe sees
embed-tab-floating = Hõljuv nupp
embed-tab-element = Elemendi klõps
embed-layout = Paigutus
embed-theme = Teema
embed-theme-auto = Automaatne (külastaja järgi)
embed-brand-color = Brändi värv
embed-use-org-color = Kasuta organisatsiooni värvi
embed-fix-time-format = Fikseeritud kellaaja vorming (peidab 12h/24h lüliti)
embed-fixed-tz = Näita kellaaegu sündmuse ajavööndis (peidab ajavööndi valiku)
embed-fixed-tz-hint = Sobib kohapealsetele kohtumistele. Külastajad näevad sündmuse kohalikku aega koos ajavööndi nimega.
embed-button-text = Nupu tekst
embed-button-default = Broneeri kohtumine
embed-button-position = Nupu asukoht
embed-pos-bottom-right = All paremal
embed-pos-bottom-left = All vasakul
embed-pos-top-right = Üleval paremal
embed-pos-top-left = Üleval vasakul
embed-button-colors = Nupu värvid
embed-button-fg-placeholder = tekst
embed-button-colors-hint = Taust / tekst
embed-show-icon = Näita kalendri ikooni
embed-element-help = Lisa koodijupp oma saidile üks kord ja lisa siis näidatud data-atribuudid igale klõpsatavale elemendile (nupp, link, div), mis peab broneerimisakna avama.
embed-snippet = Koodijupp
embed-loading = Laadimine…
embed-preview = Reaalajas eelvaade
embed-preview-back = tagasi eelvaatesse
embed-preview-floating-hint = Klõpsa nuppu, et broneerimisakent simuleerida
embed-preview-element-hint = Näidispäästikud — lisa oma saidil koodijupi data-atribuudid mis tahes elemendile. Klõpsa ükskõik kumba, et akent proovida:
embed-preview-text-link = või klõpsa seda tekstilinki
embed-snippet-attr-comment = Lisa need atribuudid oma lehe mis tahes klõpsatavale elemendile:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date } kell { $start } – { $end }
base-impersonating = Toimetad kasutajana { $name }
slots-rescheduling-banner = Ümberajastamine: { $title } (praegu { $date } kell { $time })
slots-invite-required-title = Broneerimiseks on vaja kutselinki
team-settings-slug-url = Kasutatakse meeskonna URL-is: { $url }
team-event-type-no-teams = Meeskondi veel pole.
team-event-type-not-team-admin = Sa ei ole ühegi meeskonna administraator.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = Google’i kalendri liidestus pole seadistatud. Palu administraatoril sisestada haldusvaates Google’i OAuth2 andmed.
google-error-no-base-url = Avalik baas-URL pole seadistatud. Määra see enne OAuth2 voogude kasutamist keskkonnamuutujaga CALRS_BASE_URL või haldusvaates jaotises Süsteemi seaded.
google-error-authorization = Google’i autoriseerimine ebaõnnestus: { $error }
google-error-token-exchange = Tokeni vahetus ebaõnnestus: { $error }
google-error-account-email = Google’i konto e-posti aadressi ei õnnestunud hankida: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = Vigane voo URL: { $error }
admin-resource-feed-check-failed = Voo kontroll ebaõnnestus: { $error }
admin-resource-caldav-invalid = Vigane CalDAV URL: { $error }
admin-resource-credentials-failed = Mandaate ei õnnestunud salvestada: { $error }
admin-resource-added = Ressurss „{ $name }“ lisatud. Sündmusi vahemälus: { $count }.
admin-resource-updated = Ressurss uuendatud. Sündmusi vahemälus: { $count }.
admin-resource-deleted = Ressurss kustutatud.
admin-resource-not-found = Ressurssi ei leitud.
admin-resource-synced = Voog sünkroonitud. Sündmusi vahemälus: { $count }.
admin-resource-sync-error = Sünkroonimine ebaõnnestus: { $error }
admin-resource-no-caldav-url = CalDAV URL-i pole seadistatud ja seda ei õnnestunud voo URL-ist tuletada.
admin-resource-no-write-credentials = Kirjutamise mandaate pole saadaval (teenusekontot pole ja ühelgi nõusoleku andnud liikmel pole sobivat kalendriallikat).
admin-resource-write-passed = Kirjutamistest õnnestus kasutajaga { $user } (loodud: { $created }, koristatud: { $cleaned }).
admin-resource-write-verified = kinnitatud
admin-resource-write-unverified = kinnitamata
admin-resource-write-check-calendar = kontrolli ressursi kalendrit
admin-resource-write-failed = Kirjutamistest ebaõnnestus. Viimane viga: { $error }
admin-base-url-invalid = Baas-URL peab olema absoluutne http(s) URL, nt https://cal.example.com
admin-company-link-invalid = Ettevõtte link peab algama http:// või https://
admin-smtp-host-required = SMTP host on kohustuslik.
admin-smtp-from-invalid = Sisesta kehtiv saatja e-posti aadress.
admin-smtp-port-invalid = SMTP port peab olema arv vahemikus 1–65535.
admin-smtp-tls-invalid = TLS-režiim peab olema „starttls“, „tls“ või „none“.
admin-smtp-password-required = SMTP esmakordsel seadistamisel on parool kohustuslik.
admin-sms-switch-needs-secret = SMS-lüüsi vahetamiseks pead sisestama selle lüüsi mandaadi.
admin-sms-settings-invalid = SMS-i seaded: { $error }.
admin-sms-sender-format = Numbriline SMS-i saatja peab olema rahvusvahelises vormingus, nt +37251234567.
admin-sms-not-configured = SMS pole seadistatud.
admin-sms-load-failed = SMS-i seadistust ei õnnestunud laadida.
admin-sms-check-accepted = Lüüs aktsepteeris mandaadid.
admin-sms-bad-number = See telefoninumber ei ole kasutatav.
admin-sms-test-body = calrs-i testsõnum. Sinu SMS-lüüs töötab.
admin-sms-test-accepted = Lüüs võttis testsõnumi vastu.
admin-sms-test-over-cap = Tänane SMS-limiit on täis, seega testsõnumit ei saadetud. Testsõnumid lähevad päevalimiidi sisse nagu kõik teised.
admin-sms-test-ledger-failed = SMS-ide kasutust ei õnnestunud salvestada, seega testsõnumit ei saadetud.

## Local multi-factor authentication

mfa-title = Kaheastmeline autentimine
mfa-invalid = Kontrollimine ebaõnnestus. Kontrolli oma parooli või koodi. Iga koodi saab kasutada ainult ühe korra; vajadusel oota uut koodi. Pärast liiga paljusid katseid oota 15 minutit. Kui seadistamine aegus, alusta uuesti.
mfa-restart = Tagasi sisselogimise juurde
mfa-manage = Halda kaheastmelist autentimist
mfa-recovery-help = Hoia neid taastekoode turvalises kohas. Neid näidatakse ainult üks kord. Iga kood asendab autentimisrakenduse koodi üheks kasutuskorraks. Uued taastekoodid asendavad kõik varasemad koodid.
mfa-continue = Jätka töölauale
mfa-continue-consent = Jätka kinnituslehele
mfa-enabled = Kaheastmeline autentimine on lubatud.
mfa-disabled = Kaheastmeline autentimine on keelatud.
mfa-required-help = Sinu administraator nõuab kohalikele kontodele kaheastmelist autentimist. Sa ei saa seda keelata.
mfa-code = Autentimisrakenduse kood või taastekood
mfa-regenerate = Loo uued taastekoodid
mfa-disable = Keela kaheastmeline autentimine
mfa-enable = Seadista kaheastmeline autentimine
mfa-changes-help = Muudatused nõuavad sinu parooli. Autentimise keelamine või taastekoodide asendamine nõuab ka koodi ja logib teised seansid välja.
mfa-back = Tagasi seadete juurde
mfa-setup-help = Skanni see QR-kood autentimisrakendusega või sisesta allolev võti käsitsi. Seadistamise lõpetamiseks sisesta kuuekohaline kood. Seadistamine aegub 10 minuti pärast.
mfa-qr-alt = Autentimisrakenduse seadistamise QR-kood
mfa-login-help = Sisesta kood oma autentimisrakendusest või kasuta üht salvestatud taastekoodi. See sisselogimine aegub 10 minuti pärast.
mfa-totp-code = Kuuekohaline autentimisrakenduse kood
mfa-verify = Kontrolli
mfa-policy-help = See reegel kehtib kohalikele kontodele. SSO kasutab identiteedipakkuja MFA-d. Kohalikud administraatorid peavad enne reegli muutmist MFA seadistama. MFA nõudmine logib välja kohalikud seansid, mis pole MFA-d läbinud, ning nõuab seadistamist järgmisel sisselogimisel.
mfa-policy = Kohalike kontode MFA reegel
mfa-optional = Valikuline
mfa-required = Kohustuslik
mfa-save-policy = Salvesta MFA reegel

# First day of the week (#330)
week-start-label = Nädala esimene päev
week-start-inherit-site = Kasuta saidi vaikeväärtust
week-start-inherit-owner = Kasuta omaniku vaikeväärtust

## Booking directory and personal favorites

directory-title = Kohtumiste kataloog
directory-help = Leia kolleegi või meeskonna kohtumise link. Lisa sageli jagatavad kohtumised lemmikutesse, et näha neid oma töölaual.
directory-search = Otsi inimese, meeskonna või kohtumise pealkirja järgi
directory-find = Otsi
directory-favorites-only = Ainult lemmikud
directory-favorites = Lemmikkohtumised
directory-browse = Sirvi kataloogi
directory-generate = Loo kutselink
directory-invite-help = Ühekordne kutse, kehtib 7 päeva.
directory-add = Lisa { $title } lemmikutesse
directory-remove = Eemalda { $title } lemmikutest
directory-added = Lisatud lemmikutesse.
directory-removed = Eemaldatud lemmikutest.
directory-error = Toimingut ei saanud lõpule viia. Värskenda lehte ja proovi uuesti.
directory-manual-copy = Kopeeri see link käsitsi:
directory-empty = Kohtumisi ei leitud. Proovi teist otsingut.
directory-favorites-empty = Lemmikuid ei leitud. Lisa kohtumised kataloogist lemmikutesse, et neid siin näha.
directory-with-hosts = Kellega: { $names }

microsoft-calendar-title = Microsoft 365 / Outlook.com kalender
microsoft-calendar-help = Ühenda Microsofti kalender delegeeritud nõusolekuga. Microsofti konto võib erineda calrs-i sisselogimiskontost. Kohapealse Exchange'i jaoks kasuta allpool EWS-i.
microsoft-calendar-connect = Ühenda Microsofti kalender
microsoft-calendar-unconfigured = Administraator peab esmalt Microsofti rakenduse seadistama.
microsoft-admin-help = Registreeri veebirakendus täpselt selle ümbersuunamise URI-ga. Taotle delegeeritud õigusi Calendars.ReadWrite, User.Read ja offline_access, mitte rakenduse õigusi. Iga kasutaja ühendab oma konto. Kaudset autoriseerimist ega avaliku kliendi voogu pole vaja.
microsoft-tenant-label = Microsofti rentnik
microsoft-tenant-help = common lubab teadlikult töö-, kooli- ja isiklikke kontosid, kui rakenduse registreering toetab mõlemat liiki. organizations lubab töö-/koolikontosid, consumers isiklikke kontosid. Rentniku UUID või kinnitatud domeen piirab juurdepääsu.
microsoft-admin-save = Salvesta Microsofti seaded
microsoft-error-impersonation = Microsofti kalendrit ei saa ühendada teise kasutajana tegutsemise ajal.
microsoft-error-start = Microsofti autoriseerimist ei saanud alustada. Kontrolli rakenduse seadeid, avalikku HTTPS-i baasaadressi ja seda, et allikas kuulub sinu kontole.
microsoft-error-state = Microsofti autoriseerimisolek on vigane, aegunud või juba kasutatud või sinu seanss on muutunud. Alusta ühendamist uuesti.
microsoft-error-consent = Microsofti autoriseerimine jäi pooleli. Alusta uuesti ja luba kalendri lugemine ja muutmine, profiili lugemine ning võrguühenduseta juurdepääs.
microsoft-error-connect = Microsofti kalendrit ei saanud ühendada. Kontrolli seadeid ja õigusi. Uuesti ühendamisel vali algne Microsofti konto; teise konto jaoks lisa uus allikas.
microsoft-error-sync = Microsoft on ühendatud, kuid sünkroonimine ebaõnnestus. Kontrolli, et kontol on Exchange Online'i või Outlook.com-i kalender. Naase kalendriallikate juurde ja proovi uuesti sünkroonida või ühendada.
microsoft-error-selection = Microsoft on ühendatud, kuid kalendrivalikut ei saanud laadida. Naase kalendriallikate juurde.
microsoft-error-settings = Microsofti seadeid ei salvestatud. Kontrolli kliendi UUID-d, rentnikku ja andmebaasile juurdepääsu. Tühi saladuse väli säilitab olemasoleva saladuse.
microsoft-error-heading = Microsofti kalendrit ei ühendatud
microsoft-error-settings-heading = Microsofti seadeid ei salvestatud
microsoft-error-back-admin = Tagasi halduspaneelile
source-test-microsoft-ok = Ühendus Microsofti kalendriga on korras.
source-test-microsoft-failed = Ühendus Microsofti kalendriga ebaõnnestus. Kontrolli juurdepääsu kalendrile või ühenda uuesti.
source-test-microsoft-credentials = Microsofti kalendri volitusi ei õnnestunud laadida. Ühenda oma konto uuesti.
microsoft-callback-needs-https = Registreeritava tagasisuunamis-URL-i nägemiseks määra avalikuks baas-URL-iks HTTPS-päritolu ilma rajata.
source-form-backend-ews = Kohapealne Microsoft Exchange (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Administraatori hallatav
sources-admin-managed-title = Administraatori seadistatud
sources-locked-notice = Sinu administraator haldab Exchange'i tsentraalselt. Täiendavate kalendriallikate lisamine on keelatud.
sources-locked-by-admin = Administraator on isiklike kalendriallikate lisamise keelanud. Sinu Exchange'i kalendrit hallatakse tsentraalselt.
sources-managed-no-edit = Selle kalendriallika on seadistanud administraator ja seda ei saa muuta.
sources-managed-no-remove = Selle kalendriallika on seadistanud administraator ja seda ei saa eemaldada.
sources-managed-global-disabled = Seda allikat haldab administraator, kuid globaalne Exchange on keelatud.
admin-ews-title = Exchange (EWS): globaalne esindamine
admin-ews-help = Seadista üks Exchange Web Servicesi lõpp-punkt ja teenusekonto, millel on RBAC-roll <code>ApplicationImpersonation</code>. Iga kasutaja kalendrit loetakse siis esindamise kaudu ning neil pole vaja mandaate sisestada. PowerShell Exchange'is: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@sinudomeen</code>.
admin-ews-endpoint = Lõpp-punkt
admin-ews-managed-count = Hallatavad allikad:
admin-ews-enable = Luba globaalne Exchange esindamise kaudu
admin-ews-url = EWS-i lõpp-punkti URL
admin-ews-username = Teenusekonto kasutajanimi
admin-ews-password = Teenusekonto parool
admin-ews-password-keep = (jäta tühjaks, et praegune säilitada)
admin-ews-password-unchanged = (muutmata)
admin-ews-password-placeholder = teenusekonto parool
admin-ews-domain = Postkastide domeen
admin-ews-optional = (valikuline)
admin-ews-domain-help = Täida mõlemad, kui calrsile teadaolevad aadressid (AD UPN, OIDC e-post) on teises domeenis kui Exchange'i postkastid. Ümber kirjutatakse ainult täpselt kasutajate domeenis olev aadress, kohalik osa jääb samaks: <code>alice@example.local</code> → <code>alice@example.com</code>. Mis tahes muu domeeni aadresse kasutatakse muutmata. Jäta mõlemad tühjaks, et esindada iga kasutaja calrsi aadressi muutmata kujul.
admin-ews-auto = Seadista automaatselt kõigile kasutajatele (olemasolevad + tulevased)
admin-ews-auto-help = Märgituna saab iga aktiivne usaldusväärse aadressiga kasutaja hallatava Exchange'i allika: käsuga calrs user create loodud kontod, SSO-kontod, mille e-posti identiteedipakkuja on kinnitanud, ja allpool kinnitatud aadressid. Salvestamine käivitab toimingu kohe.
admin-ews-lock = Takista tavakasutajatel oma kalendriallikate lisamist
admin-ews-lock-help = Administraatoreid see ei piira. Kasutajate juba lisatud allikad jäävad alles, kuni te need kustutate.
admin-ews-disable-note = Kui funktsioon on välja lülitatud, jäävad hallatud allikad alles, kuid neid ei sünkroonita ja neisse ei kirjutata ühtegi broneeringut. Uuesti sisselülitamine jätkab nendega.
admin-ews-remove = Eemalda hallatud allikad ja kustuta teenusekonto parool
admin-ews-remove-confirm = Kas kustutada kõik hallatud Exchange'i allikad koos kalendrite ja hõivatud aegadega, mille calrs neist salvestas, ning salvestatud teenusekonto parool? Globaalne Exchange lülitatakse välja. Postkastidesse juba kirjutatud broneeringud jäävad sinna.
admin-ews-notice-removed = Eemaldatud hallatud allikaid: { $count }. Teenusekonto parool on kustutatud ja globaalne Exchange on välja lülitatud. Postkastidesse juba kirjutatud broneeringud jäävad sinna.
admin-ews-notice-https-required = EWS-i lõpp-punkt peab kasutama https://: teenusekonto parool saadetakse iga päringuga. Midagi ei salvestatud.
admin-ews-notice-password-cleared = Seaded salvestati. Lõpp-punkt või teenusekonto muutus, seega salvestatud parool kustutati: see tuleb uuesti sisestada, enne kui globaalne Exchange töötab.
admin-ews-notice-source-removed = Hallatud allikas eemaldati koos salvestatud kalendrite ja hõivatud aegadega.
admin-ews-row-remove = Eemalda
admin-ews-row-remove-confirm = Kas eemaldada kasutaja { $email } hallatud Exchange'i allikas koos salvestatud kalendrite ja hõivatud aegadega? Automaatne loomine loob selle uuesti järgmisel salvestamisel, kinnitamisel või SSO-sisselogimisel; konto peatamine hoiab selle ära.
admin-ews-trust-no-mailbox = puudub (aadress ei vasta ühelegi postkastile)
admin-ews-notice-selections-reset = Mõne hallatud allika loetav postkast muutus, seega nende kalendrid tuvastatakse uuesti. Sündmuse tüübid, mille kalendrivalik lähtestati: { $count } (loetletud serveri logis).
admin-ews-notice-reconfirm = Domeeni asendus seob nüüd mõned kinnitatud aadressid teise postkastiga. Uuesti kinnitamist vajavaid aadresse: { $count } (vt allolevat loendit).
admin-ews-row-taken-over = Üle võetud kasutajalt { $user } { $when }
admin-ews-notice-trust-changed = Midagi ei kinnitatud: selle konto aadress või postkast, mille see avab, on pärast lehe kuvamist muutunud. Vaata loend uuesti üle.
sources-managed-user-untrusted = Seda allikat haldab administraator, kuid konto aadress pole veel kinnitatud, seega seda ei sünkroonita.
sources-managed-user-suspended = Seda allikat haldab administraator, kuid konto on keelatud, seega seda ei sünkroonita.
admin-ews-save = Salvesta EWS-i seaded
admin-ews-save-provision = Salvesta &amp; seadista kohe kõigile kasutajatele
admin-ews-status-title = Sünkroonimise olek kasutajate kaupa
admin-ews-status-summary = Sünkroonimisel on { $ok } / { $total } hallatavat postkasti. Kasutaja, kellel pole Exchange'i postkasti (nt kohalik administraatorikonto), näitab alati viga. See on ootuspärane.
admin-ews-col-user = Kasutaja
admin-ews-col-mailbox = Postkast
admin-ews-col-last-sync = Viimane sünkroonimine
admin-ews-col-status = Olek
admin-ews-row-disabled = keelatud
admin-ews-row-synced = Sünkroonitud
admin-ews-row-never = Pole kunagi sünkroonitud
admin-ews-row-no-mailbox = Exchange'i postkasti pole
admin-ews-notice-saved = Exchange'i seaded salvestatud.
admin-ews-notice-provisioned = Exchange'i seaded salvestatud. Loodud hallatavaid allikaid: { $count }.
admin-ews-notice-invalid-url = EWS-i lõpp-punkti URL ei sobi (ainult http(s), privaatne aadress ainult lubatud loendist). Midagi ei salvestatud.
admin-ews-notice-incomplete = Globaalse Exchange'i lubamiseks täida lõpp-punkti URL, teenusekonto ja selle parool. Midagi ei salvestatud.
admin-ews-notice-provision-failed = Seaded salvestati, kuid hallatavate allikate seadistamine ebaõnnestus. Vaata serveri logi.
admin-ews-registration-warning = Vaba registreerumine on lubatud. Nii loodud kontod ei saa kunagi hallatavat Exchange'i allikat, isegi mitte valikuga „seadista kohe kõigile kasutajatele“: miski ei tõesta, et aadress kuulub neile. Kui soovid mõnele neist postkasti anda, kinnita tema aadress allpool või käivita calrs user trust-email, kui tead, et see kuulub sellele inimesele.
admin-ews-from-domain = Kasutajate domeen
admin-ews-notice-override-domains = Domeeni asendus vajab mõlemat domeeni, kumbki lihtne domeen nagu example.com: see, millega sinu kasutajad sisse logivad, ja nende postkastide domeen. Midagi ei salvestatud.
admin-ews-notice-trusted = Aadress kinnitatud. Kuni globaalne Exchange on sees, luuakse kasutaja hallatav allikas kohe: vaata olekutabelit.
admin-ews-row-suspended = Konto keelatud: ei sünkroonita
admin-ews-row-untrusted = Aadress kinnitamata: ei sünkroonita
admin-ews-row-conflict = Seadistamata: teise kasutaja allikas loeb seda postkasti juba
admin-ews-trust-title = Kinnitamist ootavad aadressid
admin-ews-trust-help = Nendel lubatud domeenide aktiivsetel kontodel on aadress, mille eest keegi pole vastutanud (vaba registreerumine või loodud enne seda kontrolli), seega ei saa nad hallatavat Exchange'i allikat. Kinnita aadress ainult siis, kui tead, et see kuulub sellele inimesele: kinnitamisel loeb calrs tema jaoks selle postkasti kalendrit.
admin-ews-trust-confirm = Kinnita
admin-ews-search = Otsi kasutaja või postkasti järgi
admin-ews-no-match = Ükski hallatav postkast ega kinnitamist ootav aadress ei vasta otsingule.
admin-ews-conflicts-more = Postkast on juba teise kasutaja kasutuses: kuvatakse { $shown } / { $total }.
admin-ews-http-warning = Lõpp-punkt kasutab http://: teenusekonto parool saadetakse krüptimata kujul. Eelista https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Eemalolekud
time-off-page-title = Eemalolekud
time-off-heading = Eemalolekud
time-off-subtitle = Perioodid, mil sa broneeringuid vastu ei võta. Kõik sinu pakutavad sündmuse tüübid, nii isiklikud kui ka meeskonna omad, arvestavad nendega. Külalised näevad ainult, et need ajad pole saadaval.
time-off-upcoming = Plaanitud
time-off-empty = Eemalolekuid pole plaanitud.
time-off-kept-notice = Perioodi jäävad juba tehtud broneeringud säilivad: eemaloleku lisamine ei tühista midagi. Vajadusel tühista või muuda neid jaotises Broneeringud.
time-off-pending-notice = Perioodi jäävaid sinu kinnitust ootavaid taotlusi ei saa enam kinnitada: lükka need tagasi või kustuta enne eemalolek.
time-off-in-progress = Käimas
time-off-entered-in = Sisestatud ajavööndis { $timezone }
time-off-delete = Kustuta
time-off-delete-confirm = Kas kustutada see eemalolek? Selle ajad muutuvad taas broneeritavaks.
time-off-add-heading = Lisa eemalolek
time-off-from = Alates
time-off-to = Kuni
time-off-time-optional = Kellaaeg (valikuline)
time-off-times-help = Jäta kellaajad tühjaks, et blokeerida terved päevad, mõlemad kuupäevad kaasa arvatud. Kellaajad on sinu ajavööndis, { $timezone }.
time-off-label = Märkus (valikuline)
time-off-label-help = Seda näed ainult sina, siin ja jaotises Tõrkeotsing. Külalised ja meeskonnakaaslased ei näe seda kunagi.
time-off-team-admins-notice = Sinu meeskondade haldajad ja instantsi haldajad näevad sinu eemalolekute kuupäevi ja kellaaegu, kuid mitte kunagi märget.
time-off-add-submit = Lisa eemalolek
time-off-added = Eemalolek lisatud.
time-off-deleted = Eemalolek kustutatud.
time-off-range = { $start } kuni { $end }
time-off-at = { $date } kell { $time }
time-off-same-day = { $date }, { $start } kuni { $end }
time-off-from-time = { $date }, alates { $time }
time-off-until-time = { $date }, kuni { $time }
time-off-impersonating = Vaatad seda lehte kasutajana { $name }. Eemalolekud on siin sinu jaoks ainult loetavad ja märkused on peidetud.
time-off-error-date = Sisesta kuupäevad kujul AAAA-KK-PP ja kellaajad kujul TT:MM.
time-off-error-order = Lõpp peab olema pärast algust.
time-off-error-too-long = Periood võib kesta kõige rohkem aasta.
time-off-error-past = See periood on juba lõppenud.
time-off-error-label = Märkus võib olla kõige rohkem 200 tähemärki.
time-off-error-too-many = Sul on juba 100 plaanitud perioodi. Kustuta mõned, enne kui uusi lisad.
time-off-hint = Et blokeerida kuupäevi kõigis sündmuse tüüpides korraga, kasuta lehte { $link }.
troubleshoot-label-time-off = Eemalolek
troubleshoot-legend-time-off = Eemalolek

directory-all-favorites = Kõik lemmikud
pager-label = Lehed
pager-range = { $from } kuni { $to }, kokku { $total }
pager-previous = Eelmine
pager-next = Järgmine
admin-users-search = Otsi
admin-figures-cached = Broneeringute arvud arvutati { $seconds } s tagasi.

# OAuth connection consent (templates/auth/consent.html)
oauth-title = Ühenda rakendus
oauth-intro = Kas lubad sellel rakendusel kasutada calrs-i kasutajana { $email }? Nime määrab rakenduse arendaja. Kontrolli enne lubamist tagasisuunamise aadressi.
oauth-events = Loe sündmuste tüüpe, millele sul on juurdepääs
oauth-blocks = Loe oma kalendri hõivatud aegu
oauth-invites = Loo broneerimiskutse linke oma õigustega
oauth-allow = Luba juurdepääs
oauth-deny = Keeldu

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = Ühendatud rakendused
apps-heading = Ühendatud rakendused
apps-subtitle = Rakendused, millel lubasid sinu nimel tegutseda, näiteks MCP kaudu ühendatud tehisintellekti assistendid. Juurdepääsu tühistamine jõustub kohe.
apps-approved = Kinnitatud { $date }
apps-last-used = Viimati kasutatud { $date }
apps-never-used = Pole veel kasutatud
apps-revoke = Tühista
apps-revoke-confirm = Kas tühistada rakenduse { $name } juurdepääs? Uuesti ühendamiseks tuleb rakendus uuesti kinnitada.
apps-revoked = Juurdepääs tühistatud.
apps-empty = Ühtegi rakendust pole ühendatud. MCP-klient küsib sinu kinnitust esimesel ühendamisel.
oauth-slots = Loe sinu hallatavate sündmuste tüüpide broneeritavaid aegu
oauth-bookings-read = Loe broneeringuid, mille võõrustaja sa oled, koos külaliste andmetega
oauth-bookings-write = Broneeri, tühista ja muuda aega sinu hallatavatel sündmuste tüüpidel, saates külalistele e-kirju
oauth-api-closed = See rakendus soovib kasutada REST API-t, mida selles keskkonnas saavad kasutada ainult haldajad. Seda ei saa kinnitada.
api-tokens-page-title = API-võtmed
api-tokens-heading = API-võtmed
api-tokens-subtitle = Võtmed, millega sinu enda skriptid kutsuvad calrsi REST API-t sinu nimel. Võti töötab, kuni see aegub või sa selle tühistad.
api-tokens-not-allowed = Selles keskkonnas saavad API-võtmeid luua ainult haldajad.
api-tokens-new = Uus võti
api-tokens-name = Nimi
api-tokens-name-hint = Milleks see on, näiteks CRM-i sünkroonimine
api-tokens-scopes = Õigused
api-tokens-expiry = Aegub
api-tokens-expiry-7 = 7 päeva pärast
api-tokens-expiry-30 = 30 päeva pärast
api-tokens-expiry-90 = 90 päeva pärast
api-tokens-expiry-365 = Aasta pärast
api-tokens-expiry-never = Mitte kunagi
api-tokens-create = Loo võti
api-tokens-created = Kopeeri see võti kohe: seda näidatakse ainult üks kord.
api-tokens-created-on = Loodud { $date }
api-tokens-expires-on = Aegub { $date }
api-tokens-never-expires = Ei aegu kunagi
api-tokens-revoke-confirm = Kas tühistada { $name }? Seda kasutavad skriptid lakkavad kohe töötamast.
api-tokens-revoked = Võti tühistatud.
api-tokens-empty = API-võtmeid veel pole.
api-tokens-error-name = Anna võtmele kuni 100 märgi pikkune nimi.
api-tokens-error-scope = Vali vähemalt üks õigus.
api-tokens-error-limit = Sul on juba 20 võtit. Tühista enne üks.
api-tokens-docs = Võtme kasutamist kirjeldab calrsi dokumentatsiooni REST API peatükk.
api-docs-title = API viide
api-docs-subtitle = Kõik calrsi REST API otspunktid, nagu see keskkond neid ise kirjeldab.
api-docs-closed = Selles keskkonnas saavad REST API-t kasutada ainult haldajad.
api-docs-try = Päringu proovimiseks vali Authorize ja kleebi isiklik API-võti. See leht ei saada kunagi sinu seanssi API-le.
api-docs-tokens = API-võtmed
api-docs-spec = OpenAPI dokument (JSON)
api-docs-guide = REST API juhend
api-docs-noscript = Interaktiivne viide vajab JavaScripti. OpenAPI dokument kirjeldab sama API-t.
admin-api-tokens = API-võtmed
admin-api-tokens-allow-all = Luba kõigil kasutajatel REST API-t kasutada
admin-api-tokens-allow-all-help = Vaikimisi väljas: isiklikke juurdepääsuvõtmeid luua või rakendusi OAuthi kaudu REST API-ga ühendada saavad ainult haldajad, sest mõlemad loevad külaliste andmeid. Väljalülitamine peatab teiste kasutajate võtmed ja API-rakendused, kuni see uuesti sisse lülitatakse. MCP-kliente see ei mõjuta.
admin-revoke-apps = Tühista ühendatud rakendused ({ $count })

# Write destination per event type (#47)
etf-write-destination = Kirjuta kinnitatud broneeringud kalendrisse
etf-write-destination-default = Vaikimisi (allika seadistus)
etf-write-destination-help = Ainult selle sündmuse tüübi jaoks. Vaikimisi kirjutatakse need iga sinu allika kirjutuskalendrisse. Meeskonna sündmuse tüübi puhul kehtib see ainult broneeringutele, mida sina juhid.
etf-write-destination-team = Iga liige valib ise lehel { $link }, kuhu tema juhitavad broneeringud kirjutatakse.
sources-destinations-heading = Broneeringud sündmuse tüübi kaupa
sources-destinations-help = Vali iga sündmuse tüübi jaoks kalender, kuhu selle kinnitatud broneeringud kirjutatakse. Meeskonna sündmuse tüübi puhul kehtib see broneeringutele, mida sina juhid; teised liikmed valivad oma. Juba kirjutatud broneeringud liiguvad järgmisel kirjutamisel: ümberajastamisel, kinnitamisel, uuel katsel või ülevõtmisel.
sources-destinations-saved = Salvestatud. Uued broneeringud lähevad siin valitud kalendritesse.
write-destination-not-yours = Midagi ei salvestatud: vali üks oma kalendritest sündmuse tüübi jaoks, mida sa juhid.
write-destination-unavailable = { $name } (pole saadaval)
write-destination-refused = See kalender lükkas viimase broneeringu tagasi ({ $error }), mistõttu kirjutati see allika seadistuse järgi. Järgmine broneering proovib uuesti.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Veebihaagid
webhooks-back = Tagasi sündmuse tüüpide juurde
webhooks-subtitle = calrs saadab neile aadressidele allkirjastatud JSON-sõnumi, kui broneering tehakse, seda taotletakse, see kinnitatakse, lükatakse tagasi, aegub, tühistatakse või viiakse üle.
webhooks-not-allowed = Selles instantsis on veebihaagid ainult administraatoritele.
webhooks-endpoints = Sihtaadressid
webhooks-empty = Veebihaake veel pole. Lisa allpool üks, et calrs teavitaks teist süsteemi sinu broneeringutest.
webhooks-scope = Saada sündmused
webhooks-scope-personal = Kõik minu isiklikud sündmuse tüübid
webhooks-scope-event-type = Sündmuse tüüp: { $title }
webhooks-scope-team-event-type = Sündmuse tüüp: { $title } ({ $team })
webhooks-added-by = Lisas { $name }
webhooks-state-off = Välja lülitatud
webhooks-never-sent = Midagi pole veel saadetud
webhooks-state-ok = Viimane saatmine õnnestus
webhooks-state-failing = Viimane saatmine ebaõnnestus
webhooks-queued =
    { $count ->
        [one] 1 saadetis ootab uut katset
       *[other] { $count } saadetist ootavad uut katset
    }
webhooks-gave-up =
    { $count ->
        [one] 1 saadetisest loobuti pärast kõiki katseid
       *[other] { $count } saadetisest loobuti pärast kõiki katseid
    }
webhooks-send-test = Saada test
webhooks-enable = Lülita sisse
webhooks-disable = Lülita välja
webhooks-delete = Eemalda
webhooks-delete-confirm = Kas eemaldada see veebihaak? Veel ootavad saadetised jäetakse ära.
webhooks-edit = Muuda
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Allkirja saladus
webhooks-secret-hint = (vähemalt { $min } märki, allkirjastab iga päringu, seda ei näidata enam kunagi)
webhooks-save = Salvesta
webhooks-add = Lisa veebihaak
webhooks-add-submit = Lisa veebihaak
webhooks-privacy-note = Iga sõnum sisaldab külalise nime, e-posti, telefoninumbrit ja märkmeid. Saada see ainult süsteemile, mida usaldad nende andmetega.
webhooks-notice-created = Veebihaak lisatud. Kasuta nuppu „Saada test“, et kontrollida, kas see jõuab kohale.
webhooks-notice-updated = Veebihaak salvestatud.
webhooks-notice-deleted = Veebihaak eemaldatud.
webhooks-notice-enabled = Veebihaak sisse lülitatud.
webhooks-notice-disabled = Veebihaak välja lülitatud. Veel oodanud saadetised jäeti ära.
webhooks-notice-test-ok = Test kohale toimetatud: sihtaadress vastas olekuga 2xx.
webhooks-error-url = Sisesta täielik URL, näiteks https://hooks.example.com/calrs.
webhooks-error-https = URL peab algama https:// abil. Lihtne http töötab ainult lubatud privaathostide loendis oleva hosti puhul.
webhooks-error-credentials = Eemalda URL-ist kasutajanimi ja parool: calrsi autendib allkirja saladus.
webhooks-error-secret = Allkirja saladus peab olema 16 kuni 256 märki pikk.
webhooks-error-scope = Sa ei saa sellele sündmuse tüübile veebihaaki lisada.
webhooks-error-limit = Sellel ulatusel on juba maksimaalselt 10 veebihaaki.
webhooks-error-test = Testi ei toimetatud kohale. Põhjus on näha veebihaagi juures.
admin-webhooks = Broneeringute veebihaagid
admin-webhooks-help =
    { $count ->
        [one] Selles instantsis on seadistatud 1 veebihaak.
       *[other] Selles instantsis on seadistatud { $count } veebihaaki.
    }
admin-webhooks-allow-all = Luba igal kasutajal veebihaake lisada
admin-webhooks-allow-all-help = Vaikimisi väljas: veebihaak saadab külaliste nimed, e-posti aadressid ja telefoninumbrid kasutaja valitud aadressile, seega saavad neid lisada ainult administraatorid. Väljalülitamine peatab teiste kasutajate lisatud veebihaagid.
admin-webhooks-manage = Halda oma veebihaake
webhooks-events = Sündmused
webhooks-events-all = Kõik sündmused
webhooks-event-created = Broneeritud (kinnitatud)
webhooks-event-requested = Taotletud (ootab kinnitust)
webhooks-event-confirmed = Kinnitatud
webhooks-event-declined = Tagasi lükatud
webhooks-event-expired = Vastuseta aegunud
webhooks-event-cancelled = Tühistatud
webhooks-event-rescheduled = Üle viidud
webhooks-error-events = Vali vähemalt üks sündmus.
webhooks-error-test-limit = Liiga palju teste lühikese aja jooksul. Oota paar minutit ja proovi uuesti.
webhooks-added-by-former = Lisas endine liige
webhooks-signature-help = Iga päring on allkirjastatud: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> on töötlemata sisu HMAC-SHA256, mille võti on allkirja saladus. Sisu ja vastuvõtja kontrolle kirjeldab calrsi dokumentatsiooni leht Webhooks.
webhooks-state-suspended = Peatatud: selle lisaja ei saa enam seda sündmuse tüüpi hallata. Võta see üle, et seda jätkata.
webhooks-adopt = Võta üle
webhooks-notice-adopted = Veebihaak üle võetud ja jätkatud.
webhooks-event-claimed = Jälgija võttis üle
webhooks-error-address = Seda aadressi ei saa kasutada: calrs saadab ainult avalikele internetiaadressidele, välja arvatud juhul, kui host on lubatud privaathostide loendis.
webhooks-adopt-help = Ülevõtmine teeb selle sinu omaks ja jätkab seda. Kinnita aadress, kuhu see saadab, ja määra uus allkirja saladus: selle lisaja võib vana teada. Veel ootavad saadetised jäetakse ära.
webhooks-error-not-suspended = Üle võtta saab ainult peatatud veebihaaki.
webhooks-error-new-secret = URL osutab nüüd teisele hostile: sisesta ka uus allkirja saladus.
webhooks-url-masked-hint = (täielikku URL-i näeb ainult selle lisaja: salvestamiseks sisesta see uuesti)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Vali üks
book-question-pick-one = Märgi vähemalt üks kast.
book-question-read-policy = Loe põhimõtteid
book-question-new-tab = (avaneb uuel vahelehel)
answer-yes = Jah
answer-no = Ei
answer-agreed = Nõustus
answer-not-agreed = Ei nõustunud
answer-you-agreed = Sa nõustusid
answer-you-did-not-agree = Sa ei nõustunud
answer-agreed-recorded-by = Nõustus, salvestas { $name }
answer-recorded-for-you-by = Sinu eest salvestas { $name }
bookings-answers = Vastused
validate-notes-required = Palun lisa korraldajale märkus.
validate-question-required = Palun vasta küsimusele „{ $question }”.
validate-question-too-long = Vastus küsimusele „{ $question }” on liiga pikk.
validate-question-unknown-option = Vastus küsimusele „{ $question }” ei ole pakutud valikute seas.
validate-questions-invalid = Broneerimisküsimusi ei õnnestunud lugeda. Laadi leht uuesti ja proovi veel kord.
validate-questions-too-many = Sündmuse tüüp võib esitada kõige rohkem { $max } broneerimisküsimust.
validate-question-kind = Küsimus { $position }: see küsimuse liik pole saadaval.
validate-question-kind-change = Küsimus { $position }: salvestatud küsimus säilitab oma liigi. Eemalda see ja lisa uus.
validate-question-label-empty = Küsimus { $position }: küsimus on tühi.
validate-question-label-too-long = Küsimus { $position }: küsimus on liiga pikk (200 tähemärki, märkeruudu puhul 1000).
validate-question-help-too-long = Küsimus { $position }: abitekst on liiga pikk (kõige rohkem 500 tähemärki).
validate-question-options-few = Küsimus { $position }: anna vähemalt kaks valikut.
validate-question-options-many = Küsimus { $position }: kõige rohkem 30 valikut.
validate-question-option-empty = Küsimus { $position }: üks valik on tühi.
validate-question-option-too-long = Küsimus { $position }: üks valik on liiga pikk (kõige rohkem 200 tähemärki).
validate-question-option-duplicate = Küsimus { $position }: kahel valikul on sama tekst.
validate-question-link = Küsimus { $position }: põhimõtete link peab olema täielik aadress, mis algab https:// või http://.
etf-section-booking-form = Broneerimisvorm
etf-booking-form-help = Külalised annavad alati oma nime ja e-posti aadressi. Lisa küsimused, mida see sündmuse tüüp vajab: külalised vastavad neile broneerides ja vastused jõuavad sinuni koos broneeringuga.
etf-notes-mode = Märkuste väli
etf-notes-mode-off = Peidetud
etf-notes-mode-optional = Valikuline
etf-notes-mode-required = Kohustuslik
etf-q-empty = Küsimusi veel pole.
etf-q-add = Lisa küsimus
etf-q-kind = Liik
etf-q-kind-short-text = Lühike tekst
etf-q-kind-long-text = Pikk tekst
etf-q-kind-single-choice = Üks valik
etf-q-kind-multiple-choice = Mitu valikut
etf-q-kind-checkbox = Märkeruut
etf-q-label = Küsimus
etf-q-help = Abitekst
etf-q-required = Kohustuslik
etf-q-options = Valikud
etf-q-option = Valik %1
etf-q-add-option = Lisa valik
etf-q-remove-option = Eemalda see valik
etf-q-consent = See ruut salvestab nõusoleku (privaatsuspoliitika, salvestamine)
etf-q-link = Põhimõtete link
etf-q-link-help = Valikuline. Kuvatakse ruudu all ja avaneb uuel vahelehel.
etf-q-in-calendar = Kirjuta vastus kalendrisündmusesse
etf-q-in-calendar-help = Lülita tundlike vastuste puhul välja: kõik, kes saavad sinu kalendrit lugeda, näeksid neid.
etf-q-not-in-calendar = Ei ole kalendrisündmuses
etf-q-consent-word = Nõusolek
etf-q-edit = Muuda
etf-q-done = Valmis
etf-q-move-up = Liiguta üles
etf-q-move-down = Liiguta alla
etf-q-remove = Eemalda
etf-q-untitled = Pealkirjata küsimus
etf-q-kind-locked = Salvestatud küsimus säilitab oma liigi.
etf-q-limit = Kõige rohkem %1 küsimust.
etf-q-preview = Vaata broneerimislehte
etf-q-key = Veebikonksude võti: %1
etf-hint-questions-one = 1 küsimus
etf-hint-questions-other = %1 küsimust
etf-hint-no-questions = Küsimusi pole

# Language names, for the languages a host speaks (landing.rs).
language-name-en = inglise
language-name-fr = prantsuse
language-name-de = saksa
language-name-es = hispaania
language-name-it = itaalia
language-name-pt = portugali
language-name-nl = hollandi
language-name-pl = poola
language-name-et = eesti
language-name-ar = araabia
language-name-zh = hiina
language-name-ja = jaapani
language-name-ko = korea
language-name-ru = vene
language-name-uk = ukraina
language-name-sv = rootsi
language-name-da = taani
language-name-nb = norra
language-name-fi = soome
language-name-cs = tšehhi
language-name-ro = rumeenia
language-name-el = kreeka
language-name-tr = türgi
language-name-hi = hindi
language-name-he = heebrea
language-name-hu = ungari

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Jaotis
etf-section-placeholder = Alustuseks
etf-section-help = Sama jaotisega kohtumised on avalikul lehel selle alla koondatud, nii nagu see on kirjutatud.
etf-section-order-link = Muuda järjekorda
settings-based-in = Asukoht
settings-based-in-placeholder = Pariis, Prantsusmaa
settings-based-in-help = Linn või piirkond, mida näidatakse sinu avalikul lehel nime all.
settings-speaks = Keeled, mida räägid
settings-speaks-help = Näidatakse sinu avalikul lehel nime all, iga külastaja keeles.
page-order-heading = Sinu lehe järjekord
page-order-team-heading = Lehe { $team } järjekord
page-order-subtitle = Jaotised ja kohtumised on avalikul lehel selles järjekorras. Kohtumise jaotise saab määrata selle seadetes.
page-order-back = Tagasi
page-order-empty = Kohtumisi veel pole.
page-order-up = Liiguta üles
page-order-down = Liiguta alla
page-order-section-up = Liiguta { $section } üles
page-order-section-down = Liiguta { $section } alla
page-order-type-up = Liiguta { $title } üles
page-order-type-down = Liiguta { $title } alla
page-order-not-listed = Avalikul lehel pole (välja lülitatud, sisemine või privaatne)
# Lead capture: host dashboard (templates/dashboard_leads.html)

nav-leads = Liidid
leads-title = Liidid
leads-heading = Liidid
leads-purge-note = Kustutatakse automaatselt { $days } päeva pärast
leads-intro = Külalised, kes hakkasid broneerimisvormi täitma, kuid ei lõpetanud broneeringut. Uued kirjed ilmuvad ainult siis, kui jäädvustamine on sisse lülitatud nii üldiselt kui ka sündmuse tüübi juures.
leads-disabled = Liidide jäädvustamise on administraator praegu välja lülitanud.
leads-disabled-admin = Selle saab sisse lülitada <a href="/dashboard/admin" style="color: var(--accent);">administraatori paneelis</a>.
leads-stat-started = Alustatud
leads-stat-completed = Lõpetatud
leads-stat-open = Avatud liidid
leads-stat-conversion = Konversioon
leads-col-when = Millal
leads-col-event = Sündmuse tüüp
leads-col-name = Nimi
leads-col-email = E-post
leads-col-phone = Telefon
leads-col-slot = Ajavahemik
leads-col-source = Allikas
leads-contacted = Kontakteeritud
leads-uncontact = Eemalda kontakteeritud
leads-mark-contacted = Märgi kontakteeritud
leads-mark-not-contacted = Märgi kontakteerimata
leads-archive = Arhiveeri
leads-empty = Katkestatud broneeringuid pole registreeritud.

# Lead capture: slot picker gate (templates/slots.html)

slots-lead-gate-title = Enne kellaaja valimist
slots-lead-gate-subtitle = Anna { $host } teada, kuidas sinuga ühendust võtta. Andmed salvestatakse, et ta saaks sinuga ühendust võtta ka siis, kui broneeringut ei lõpeta.
slots-lead-gate-button = Jätka kellaaegade juurde

# Lead capture: event type form (templates/event_type_form.html)

event-type-form-lead-capture-heading = Liidide jäädvustamine
event-type-form-lead-capture-intro = Salvestab, mida külalised broneerimisvormi kirjutavad enne vormi saatmist, et saaksid järele küsida, kui nad broneeringut ei lõpeta.
event-type-form-lead-capture-admin-disabled = Liidide jäädvustamise on administraator praegu üldiselt välja lülitanud.
event-type-form-lead-capture-toggle = Jäädvusta selle sündmuse tüübi pooleli broneeringud
event-type-form-lead-capture-help = Jäädvustatud andmeid hoitakse { $days } päeva ja seejärel kustutatakse automaatselt.
event-type-form-lead-capture-ack-label = Kinnitan, et teavitan broneerijaid, et nende andmed salvestatakse enne vormi saatmist
event-type-form-lead-capture-acknowledged = Kinnitasid { $date }, et külalisi on teavitatud.
event-type-form-lead-capture-ack-required = Enne liidide jäädvustamise sisselülitamist kinnita, et broneerijaid teavitatakse.
event-type-form-lead-capture-save-failed = Liidide jäädvustamise seadet ei õnnestunud salvestada. Midagi ei muudetud.

# Lead capture: admin card and legal notice (templates/admin.html)

admin-legal-heading = Õiguslik teave
admin-legal-intro = Link sinu õigusliku teabe või privaatsuspoliitika lehele. Seda näidatakse külalistele seal, kus nende isikuandmeid kogutakse.
admin-legal-url-label = Õigusliku teabe URL
admin-legal-url-help = Sinu õigusliku teabe või privaatsuspoliitika lehe avalik URL.
admin-legal-save = Salvesta õiguslik teave
admin-legal-mentions-invalid = Õigusliku teabe URL peab algama http:// või https://.
admin-lead-heading = Liidide jäädvustamine
admin-lead-intro = Lülitab üldiselt sisse selle jäädvustamise, mida külalised broneerimisvormidesse kirjutavad enne saatmist. Iga sündmuse tüüp peab sellega ka ise nõustuma.
admin-lead-enable = Lülita liidide jäädvustamine üldiselt sisse
admin-lead-retention-label = Säilitamine
admin-lead-retention-hint = (päevi enne jäädvustatud liidide kustutamist)
admin-lead-rgpd-strong = GDPR:
admin-lead-rgpd-body = Sina vastutad selle eest, et broneerijaid teavitatakse andmete salvestamisest ja et õiguslik teave on olemas. Jäädvustatud andmed kustutatakse säilitusaja möödudes automaatselt.
admin-lead-save = Salvesta liidide jäädvustamise seaded
admin-lead-save-failed = Liidide jäädvustamise seadeid ei õnnestunud salvestada.

# Lead capture: public booking pages footer (templates/base.html)

lead-footer-legal = Sinu andmeid võidakse salvestada — privaatsusteave
lead-notice-summary = Sinu andmeid võidakse salvestada
book-lead-capture-notice = Seda, mida sellel lehel kirjutad, võib võõrustaja salvestada, et sinuga ühendust võtta ka siis, kui broneeringut ei lõpeta. Andmeid hoitakse { $days } päeva ja seejärel kustutatakse.
lead-notice-more = Loe lähemalt

# Lead capture: abandoned booking email (src/email/leads.rs)

email-lead-abandoned-subject = Katkestatud broneering: { $event }
email-lead-abandoned-heading = Katkestatud broneering
email-lead-abandoned-message = Külaline hakkas täitma üht sinu broneerimisvormi, kuid ei lõpetanud seda. Tema andmed on allpool, et saaksid järele küsida.
email-lead-detail-name = Nimi:
email-lead-detail-email = E-post:
email-lead-action-view = Vaata liide

# Lead capture: views, search and deletion (templates/dashboard_leads.html)

leads-tab-open = Avatud
leads-tab-completed = Broneeritud
leads-tab-archived = Arhiveeritud
leads-search-placeholder = Nimi, e-post või telefon
leads-search-button = Otsi
leads-unarchive = Taasta
leads-delete = Kustuta
leads-delete-confirm = Kas kustutada see liid jäädavalt? Jäädvustatud andmeid ei saa taastada.
leads-empty-search = Ükski liid ei vasta otsingule.
leads-empty-archived = Arhiveeritud liide pole.
leads-empty-completed = Ükski liid pole veel broneeringuks muutunud.
leads-delete-all = Kustuta kõik need
leads-delete-all-confirm = Kas kustutada jäädavalt kõik selle loendi liidid, ka need, mis esimesele ekraanile ei mahu? Jäädvustatud andmeid ei saa taastada.

# Lead capture: export, paging, digest and anonymise settings

admin-lead-anonymize = Kui külaline broneerib, tühjenda liidis tema nimi, e-post, telefon, märkmed ja IP (arv jääb statistika jaoks alles)
admin-lead-alert-after-label = Teavita võõrustajat pärast
admin-lead-alert-after-hint = (minutit ilma sisestamiseta, 5 kuni 1440)
admin-lead-digest-label = Grupeeri teavitused
admin-lead-digest-hint = (minutit kahe e-kirja vahel inimese kohta, 0 kuni 1440; 0 saadab ühe kirja liidi kohta)
leads-export = Ekspordi CSV
leads-page = Leht { $page } / { $pages }
leads-prev = Eelmine
leads-next = Järgmine
leads-anonymised = anonümiseeritud
leads-badge-title = Järgimist ootavad liidid
email-lead-digest-subject = Katkestatud broneeringud: { $count }
email-lead-digest-message = Külalised, kes alustasid broneerimist ja ei lõpetanud seda sinu viimasest kirjast saadik: { $count }. Nende andmed on allpool, et saaksid järele küsida.
email-lead-digest-more = Veel liidide lehel:
