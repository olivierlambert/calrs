# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Prenotazione in attesa
confirmed-page-title-booked = Prenotazione confermata

confirmed-heading-reschedule-requested = Riprogrammazione richiesta
confirmed-heading-rescheduled = Riprogrammato!
confirmed-heading-pending = In attesa di conferma
confirmed-heading-booked = Tutto pronto!

confirmed-subtitle-reschedule-requested = La tua richiesta di riprogrammazione è stata inviata a { $host }. Riceverai un'e-mail all'indirizzo { $email } una volta approvata.
confirmed-subtitle-rescheduled = La tua prenotazione è stata riprogrammata. È stata inviata un'e-mail di conferma a { $email }.
confirmed-subtitle-pending = La tua richiesta di prenotazione è stata inviata a { $host }. Riceverai un'e-mail all'indirizzo { $email } una volta confermata.
confirmed-subtitle-booked = È stata inviata un'e-mail di conferma a { $email }.

confirmed-detail-event = Evento:
confirmed-detail-date = Data:
confirmed-detail-time = Ora:
confirmed-detail-with = Con:
confirmed-detail-location = Luogo:
confirmed-detail-notes = Note:
confirmed-detail-additional-guests = Ospiti aggiuntivi:

confirmed-book-another = Prenota un altro orario

confirmed-add-to-calendar = Aggiungi al calendario

# Slot picker (templates/slots.html)

slots-location-video = Videochiamata
slots-location-phone = Chiamata telefonica
slots-location-google-meet = Google Meet

slots-tz-label = Il tuo fuso orario
slots-tz-fixed = Orari mostrati nel fuso orario: { $tz }
slots-time-format-label = Formato dell'ora
tz-group-common = Fusi orari comuni
tz-region-africa = Africa
tz-region-america = America
tz-region-antarctica = Antartide
tz-region-arctic = Artico
tz-region-asia = Asia
tz-region-atlantic = Oceano Atlantico
tz-region-australia = Australia
tz-region-europe = Europa
tz-region-indian = Oceano Indiano
tz-region-pacific = Oceano Pacifico
slots-offset-note-day = Gli orari di %1 sono in %2 (cambio dell'ora il %3).
slots-offset-note-range = Cambio dell'ora il %1: da quel giorno gli orari sono in %2.

slots-view-month = Vista mese
slots-view-week = Vista settimana
slots-view-column = Vista lista

slots-weekday-mon = Lun
slots-weekday-tue = Mar
slots-weekday-wed = Mer
slots-weekday-thu = Gio
slots-weekday-fri = Ven
slots-weekday-sat = Sab
slots-weekday-sun = Dom

slots-weekday-mon-short = L
slots-weekday-tue-short = M
slots-weekday-wed-short = M
slots-weekday-thu-short = G
slots-weekday-fri-short = V
slots-weekday-sat-short = S
slots-weekday-sun-short = D

slots-select-date = Seleziona una data
slots-loading-availability = Caricamento delle disponibilità...
slots-click-highlighted = Clicca su una data evidenziata per vedere gli orari disponibili
slots-bookable-range-both = Prenotabile dal { $from } al { $until }
slots-bookable-range-from = Prenotabile dal { $from }
slots-bookable-range-until = Prenotabile fino al { $until }
slots-no-longer-bookable = Questo evento non è più prenotabile.
slots-no-times-month = Nessun orario disponibile in questo mese
slots-no-times-day = Nessun orario disponibile in questo giorno
slots-no-availability-participants = Nessuna disponibilità comune per tutti i partecipanti in questo mese
slots-week-more = altri

# Booking form (templates/book.html)

book-page-title = Prenota { $title }
book-back-to-times = Torna agli orari
book-name-label = Il tuo nome
book-name-placeholder = Maria Rossi
book-email-label = E-mail
book-email-placeholder = maria@example.com
book-email-invalid = Per favore, inserisci un indirizzo e-mail completo, dominio incluso (per es. jane@example.com).
book-notes-label = Note
book-notes-optional = (opzionale)
book-notes-placeholder = C'è qualcosa di cui vorresti discutere?
book-additional-guests-label = Ospiti aggiuntivi
book-additional-guests-hint = (opzionale, fino a { $max })
book-add-guest-btn = + Aggiungi ospite
book-guest-email-placeholder = collega@example.com
book-phone-label = Numero di telefono
book-phone-placeholder = 312 345 6789
book-phone-help = I numeri locali vanno bene; senza il + iniziale si presume { $country }.
book-phone-optional-consequence = Lascialo vuoto se preferisci non ricevere SMS su questa prenotazione.
book-phone-required = Per questa prenotazione serve un numero di telefono.
book-phone-invalid-title = Numero di telefono non valido
book-phone-invalid = Per favore, inserisci un numero a cui possiamo inviare SMS, oppure lascia il campo vuoto.
book-phone-country-search = Cerca
book-phone-country-label = Scegli il paese
book-phone-country-none = Nessun paese selezionato
book-phone-country-no-results = Nessun paese corrisponde alla ricerca
captcha-label = Verifica di sicurezza
captcha-initial-state = Verifica di essere umano
captcha-verifying = Verifica in corso...
captcha-solved = Sei umano
captcha-error = Errore
captcha-troubleshooting = Risoluzione dei problemi
captcha-wasm-disabled = Abilita WASM per una risoluzione significativamente più rapida
captcha-verify-aria = Clicca per verificare di essere umano
captcha-verifying-aria = Verifica in corso, attendere prego
captcha-verified-aria = Verificato
captcha-required = Verifica di essere umano
captcha-error-aria = Si è verificato un errore, riprova
book-confirm-button = Conferma prenotazione

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Prenotazione confermata: { $event }, { $date } alle { $time } ({ $tz }).
sms-cancelled = Prenotazione annullata: { $event }, { $date } alle { $time } ({ $tz }).
sms-rescheduled = Prenotazione spostata: { $event } è ora il { $date } alle { $time } ({ $tz }).
sms-reminder = Promemoria: { $event } inizia il { $date } alle { $time } ({ $tz }).

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Ospite:
common-detail-reason = Motivo:
common-reason-optional = (opzionale)
common-close-page = Puoi chiudere questa pagina.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Annulla prenotazione
cancel-heading = Annulla prenotazione
cancel-subtitle = Stai per annullare la tua prenotazione.
cancel-reason-label = Motivo
cancel-reason-placeholder-host = Spiega all'organizzatore il motivo...
cancel-button = Annulla prenotazione
cancelled-heading = Prenotazione annullata
cancelled-subtitle = La tua prenotazione è stata annullata e l'organizzatore è stato notificato.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Rifiuta prenotazione
decline-heading = Rifiuta prenotazione
decline-subtitle = Stai per rifiutare questa richiesta di prenotazione.
decline-reason-placeholder-guest = Spiega all'ospite il motivo...
decline-button = Rifiuta prenotazione
declined-heading = Prenotazione rifiutata
declined-subtitle = La prenotazione è stata rifiutata e l'ospite è stato notificato.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Approva prenotazione
approve-heading = Approva prenotazione
approve-subtitle = Stai per approvare questa richiesta di prenotazione.
approve-button = Approva prenotazione
approved-heading = Prenotazione approvata
approved-subtitle = La prenotazione è stata confermata e un'e-mail di conferma è stata inviata a { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Prendi in carico la prenotazione
claim-heading = Prendi in carico la prenotazione
claim-subtitle = Stai per prendere in carico questa prenotazione. Sarai aggiunto come partecipante.
claim-assigned-to = Assegnata a:
claim-button = Prendi in carico
claimed-page-title = Prenotazione presa in carico
claimed-heading = Prenotazione presa in carico
claimed-subtitle = Hai preso in carico questa prenotazione. Un invito al calendario è stato inviato al tuo indirizzo e-mail.
already-claimed-page-title = Già presa in carico
already-claimed-heading = Già presa in carico
already-claimed-subtitle = Questa prenotazione è già stata presa in carico da { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Errore nell'azione di prenotazione

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Riprogramma prenotazione — calrs
host-resched-heading = Riprogramma prenotazione
host-resched-subtitle = Verrà inviata a { $guest } un'e-mail con la richiesta di scegliere un nuovo orario.
host-resched-currently = Attualmente:
host-resched-button = Invia richiesta di riprogrammazione
host-resched-cancel-link = Annulla

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Conferma riprogrammazione
resched-confirm-heading = Conferma riprogrammazione
resched-confirm-subtitle = Stai per spostare la tua prenotazione a un nuovo orario.
resched-was = Prima:
resched-new = Nuovo:
resched-button = Conferma riprogrammazione
resched-back-to-picker = Torna alla selezione dell'orario

# Base layout chrome (templates/base.html)

base-loader-checking = Verifica della disponibilità
base-loader-please-wait = Attendi, caricamento dei dati del calendario...
base-stop-impersonating = Termina impersonificazione
base-theme-toggle = Cambia tema
base-powered-by = Offerto da

# Profile (templates/profile.html)

profile-pick-event-type-invite = Scegli un tipo di evento per prenotare un orario.
profile-no-event-type = Ancora nessun tipo di evento disponibile.

duration-short-m = { $minutes } min
duration-short-h = { $hours } h
duration-short-hm = { $hours } h { $minutes } min
duration-long-m =
    { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minuti
    }
duration-long-h =
    { $hours ->
        [one] { $hours } ora
       *[other] { $hours } ore
    }
duration-long-hm =
    { $hours ->
        [one] { $hours } ora
       *[other] { $hours } ore
    } { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minuti
    }
duration-long-d =
    { $days ->
        [one] { $days } giorno
       *[other] { $days } giorni
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = con uno di
faces-and-more = e altri { $count }
landing-with-everyone = con tutti
landing-days-range = dal { $first } al { $last }
landing-days-every = tutti i giorni
landing-on-request-hint = Ogni richiesta viene confermata a mano prima della prenotazione.
landing-how-it-works = Scegli un argomento e un orario che ti va bene, poi riceverai una conferma via email.
landing-based-in = Sede: { $place }
landing-speaks = Parla { $languages }
landing-meetings = Appuntamenti
landing-hours-vary = Di solito disponibile { $days } (ora di { $zone }), con orari diversi a seconda del giorno
landing-time-range = dalle %1 alle %2
landing-time-range-next = dalle %1 alle %2 del giorno dopo
landing-other-meetings = Altri appuntamenti
landing-hours-heading = Di solito disponibile, ora di { $zone }
landing-hours-heading-yours = Di solito disponibile, nel tuo fuso orario
landing-hours-toggle = Il mio orario
landing-hours-toggle-hint = Mostra questi orari nel tuo fuso orario
landing-days-every-short = Tutti i giorni
landing-days-span = { $first }–{ $last }
landing-host-confirms = L'organizzatore conferma
list-and = { $first } e { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = gennaio
common-month-2 = febbraio
common-month-3 = marzo
common-month-4 = aprile
common-month-5 = maggio
common-month-6 = giugno
common-month-7 = luglio
common-month-8 = agosto
common-month-9 = settembre
common-month-10 = ottobre
common-month-11 = novembre
common-month-12 = dicembre
common-month-short-1 = gen
common-month-short-2 = feb
common-month-short-3 = mar
common-month-short-4 = apr
common-month-short-5 = mag
common-month-short-6 = giu
common-month-short-7 = lug
common-month-short-8 = ago
common-month-short-9 = set
common-month-short-10 = ott
common-month-short-11 = nov
common-month-short-12 = dic

common-weekday-long-mon = lunedì
common-weekday-long-tue = martedì
common-weekday-long-wed = mercoledì
common-weekday-long-thu = giovedì
common-weekday-long-fri = venerdì
common-weekday-long-sat = sabato
common-weekday-long-sun = domenica

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday } { $day } { $month } { $year }
common-format-date = { $day } { $month } { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = Riprogramma
email-action-cancel-booking = Annulla prenotazione

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Ciao { $name },
email-confirm-headline = La tua prenotazione è confermata!
email-confirm-ics-attached-plain = Un invito al calendario è in allegato.
email-confirm-ics-attached-html = Un invito al calendario è in allegato a questa e-mail.
email-confirm-need-to-cancel = Devi annullare? { $url }

# Email: guest reminder

email-reminder-subject = Promemoria: { $event } alle { $time }
email-reminder-headline = Il tuo appuntamento si avvicina.

# Email: guest cancellation

email-cancel-subject = Annullata: { $event } — { $date }
email-cancel-headline-by-host = La tua prenotazione è stata annullata da { $host }.
email-cancel-headline-by-guest = La tua prenotazione è stata annullata.
email-cancel-ics-attached-plain = Un'annullamento al calendario è in allegato.
email-cancel-ics-attached-html = Un'annullamento al calendario è in allegato a questa e-mail.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Nota: per annullare servono almeno { $duration } di preavviso.
email-confirm-reschedule-notice = Nota: per spostare servono almeno { $duration } di preavviso.

# Event type form: cancel/reschedule minimum notice (templates/event_type_form.html)

# Google Meet (templates/event_type_form.html, src/google_meet.rs)
event-type-form-location-google-meet = Google Meet (link generato automaticamente)
event-type-form-location-google-meet-hint = Alla conferma viene creato un link Google Meet dedicato, a nome dell'organizzatore assegnato. Ogni organizzatore (tu, o ogni membro del team idoneo) deve avere Google Calendar collegato con un calendario di scrittura selezionato.
google-meet-prereq-no-host = Google Meet richiede un organizzatore con Google Calendar collegato.
google-meet-prereq-no-eligible = Google Meet richiede almeno un membro del team idoneo con Google Calendar collegato.
google-meet-prereq-missing = Google Meet richiede che ogni organizzatore abbia Google Calendar collegato con un calendario di scrittura selezionato. Mancano ancora: { $names }. Collegali da Pannello → Origini calendario.
google-meet-unavailable-title = Google Meet non è disponibile
google-meet-dynamic-group-unavailable = L'organizzatore deve avere Google Calendar collegato con un calendario di scrittura selezionato.

event-type-form-cancel-notice-label = Preavviso minimo per annullare
event-type-form-reschedule-notice-label = Preavviso minimo per spostare
event-type-form-notice-help = Lascia vuoto per non porre limiti.
event-type-form-resources-label = Risorse necessarie
event-type-form-resources-hint = Gli slot vengono proposti solo quando le risorse selezionate sono disponibili, secondo la modalità qui sotto.
event-type-form-resources-mode-all = Tutte le risorse selezionate devono essere libere
event-type-form-resources-mode-round-robin = Basta una risorsa libera (viene assegnata alla prenotazione)
event-type-form-notice-unit-minutes = minuti
event-type-form-notice-unit-hours = ore
event-type-form-notice-unit-days = giorni
event-type-form-booking-horizon-label = Orizzonte di prenotazione
event-type-form-booking-horizon-help = Con quanti giorni di anticipo gli ospiti possono prenotare. Vuoto per nessun limite, 0 per il solo giorno corrente.
event-type-form-bookable-range-label = Periodo prenotabile
event-type-form-bookable-from = dal
event-type-form-bookable-until = al
event-type-form-bookable-range-help = Solo questi giorni sono prenotabili. Lascia vuoto per nessun limite. Usa le eccezioni per orari diversi in singoli giorni.
event-type-form-bookable-range-past-warning = Questo periodo è già terminato. Il tipo di evento non è più mostrato pubblicamente.
event-type-form-bookable-range-too-far-warning = Questo periodo inizia tra più di un anno. Gli ospiti possono prenotare al massimo con un anno di anticipo, quindi le prenotazioni si aprono il { $date }.
event-type-form-bookable-range-horizon-warning = L'orizzonte di prenotazione termina prima dell'inizio di questo periodo. Gli ospiti possono prenotare dal { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 prenotazione esistente cade fuori dal periodo prenotabile.
       *[other] { $count } prenotazioni esistenti cadono fuori dal periodo prenotabile.
    }
event-type-form-bookable-range-bookings-link = Vedi le prenotazioni
event-type-form-saved = Salvato.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = Per annullare servono almeno { $duration } di preavviso prima dell'incontro.
confirmed-reschedule-notice-info = Per spostare servono almeno { $duration } di preavviso prima dell'incontro.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = Questa prenotazione non può più essere annullata online
booking-blocked-title-reschedule = Questa prenotazione non può più essere spostata online
booking-blocked-body = L'organizzatore richiede almeno { $duration } di preavviso. Se non puoi partecipare, scrivi direttamente a <a href="mailto:{ $host_email }">{ $host_email }</a>.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Copia
dashboard-event-types-copied = Copiato!
dashboard-event-types-copy-title = Copia il link di prenotazione
dashboard-event-types-copy-failed = Copia non riuscita

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Pianificazione
nav-overview = Panoramica
nav-event-types = Tipi di evento
nav-bookings = Prenotazioni
nav-teams = Team
nav-section-shared-links = Link condivisi
nav-invite-links = Link di invito
nav-section-calendars = Calendari
nav-sources = Origini
nav-section-personal = Personale
nav-settings = Profilo e impostazioni
nav-troubleshoot = Diagnostica
nav-section-admin = Amministrazione
nav-admin-panel = Pannello di amministrazione
nav-sign-out = Esci
nav-release-notes = Vedi le note di rilascio
dash-skip-to-content = Vai al contenuto
dash-open-menu = Apri il menu
dash-shortcuts-title = Scorciatoie da tastiera
dash-shortcut-search = Cerca in questa pagina
dash-shortcut-new = Crea nuovo
dash-shortcut-save = Salva il modulo
dash-shortcut-close = Chiudi menu e finestre
dash-shortcut-help = Mostra questo aiuto
dash-shortcut-go = Vai a { $page }
dash-shortcut-then = poi
dash-close = Chiudi
dash-copied = Link copiato negli appunti
dash-copy-manual = Copia questo link:
dash-confirm-again = Fai di nuovo clic per confermare
dash-unsaved = Modifiche non salvate
dash-no-matches = Nessun risultato per questa ricerca.
dash-more-actions = Altre azioni

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = Il fuso orario del tuo browser è { $detected }, ma il tuo fuso orario di prenotazione è impostato su { $current }.
tz-banner-update = Aggiorna
tz-banner-dismiss = Ignora

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Inserisci l'URL:
editor-link-default-label = testo del link
editor-placeholder-text = testo
editor-nothing-to-preview = Niente da visualizzare in anteprima

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Pannello
overview-avail-banner-body = Il tuo orario di lavoro predefinito è stato impostato da lunedì a venerdì, 9:00–17:00. Viene usato quando altri ti includono in incontri di gruppo dinamici.
overview-avail-banner-cta = Controlla la tua disponibilità
overview-dismiss = Ignora
overview-step-connect-calendar = Collega un calendario
overview-step-first-event-type = Crea il tuo primo tipo di evento
overview-pending-approval = In attesa di approvazione
overview-confirm = Conferma
overview-decline = Rifiuta
overview-copy-link = Copia link di prenotazione
overview-chart-title = Riunioni a settimana
overview-chart-this-week = Questa settimana
overview-chart-week-of = Settimana del { $date }
overview-series-confirmed = Confermate
overview-series-pending = In attesa
overview-series-cancelled = Cancellate o rifiutate
overview-view-data = Mostra come tabella
overview-table-week = Settimana
overview-types-title = Per tipo di riunione
overview-types-other = Altri tipi
overview-agenda-title = Prossimi
overview-agenda-today = Oggi
overview-agenda-tomorrow = Domani
overview-agenda-join = Partecipa
overview-agenda-empty = Nessuna riunione nei prossimi 14 giorni. Condividi il tuo link di prenotazione per riceverne.
overview-agenda-all = Tutte le prenotazioni
nav-main-label = Navigazione principale
dash-shortcuts-short = Scorciatoie
dash-hint-to-decide = { $count } da decidere
dash-hint-failing = { $count } con errori
common-format-day-date = { $weekday } { $day } { $month }
common-format-short-date = { $day } { $month }
bookings-summary = In arrivo: { $upcoming }. In attesa della tua decisione: { $pending }. Orari in { $tz }.
sources-state-failing = In errore
troubleshoot-previous-day = Giorno precedente
troubleshoot-next-day = Giorno successivo
overview-new-meeting-type = Nuovo tipo di evento
overview-step-connect = Collega
overview-step-create = Crea
overview-links-title = I tuoi link di prenotazione
overview-open-calendar = Apri il tuo calendario
overview-week-title = Questa settimana
overview-week-closed = chiuso
overview-week-total = { $booked } prenotate
overview-week-short = S{ $week }
overview-time-range = dalle { $from } alle { $to }
overview-until = fino alle { $time }
overview-expires = Scade { $when }
overview-guest-and-more = { $name } e altri { $count }
overview-greeting-night = Ciao, { $name }
overview-greeting-morning = Buongiorno, { $name }
overview-greeting-afternoon = Buon pomeriggio, { $name }
overview-greeting-evening = Buonasera, { $name }
overview-mast-date = { $date }, settimana { $week }
overview-sum-now = La riunione con { $guest } è in corso fino alle { $time }.
overview-sum-today = Oggi incontri { $guest } alle { $time }.
overview-sum-tomorrow = Domani incontri { $guest } alle { $time }.
overview-sum-later = La tua prossima riunione è con { $guest }, { $day }, alle { $time }.
overview-sum-more-today = { $count ->
    [one] Poi oggi c'è ancora una riunione.
   *[other] Poi oggi ci sono ancora { $count } riunioni.
}
overview-sum-none = Niente di prenotato nei prossimi 14 giorni.
overview-sum-pending = { $count ->
    [one] Una richiesta attende la tua risposta.
   *[other] { $count } richieste attendono la tua risposta.
}
overview-sum-guests = { $count ->
    [one] { $name } e un'altra persona
   *[other] { $name } e altre { $count } persone
}
overview-hero-title = Prossimo appuntamento
overview-when-now = Ora, fino alle { $time }
overview-when-minutes = { $count ->
    [one] tra 1 minuto
   *[other] tra { $count } minuti
}
overview-when-hours = { $count ->
    [one] tra 1 ora
   *[other] tra { $count } ore
}
overview-when-today-night = più tardi stanotte
overview-when-today-morning = stamattina
overview-when-today-afternoon = oggi pomeriggio
overview-when-today-evening = stasera
overview-when-tomorrow-night = domani molto presto
overview-when-tomorrow-morning = domani mattina
overview-when-tomorrow-afternoon = domani pomeriggio
overview-when-tomorrow-evening = domani sera
overview-when-weekday-night = { $day } molto presto
overview-when-weekday-morning = { $day } mattina
overview-when-weekday-afternoon = { $day } pomeriggio
overview-when-weekday-evening = { $day } sera
overview-when-days = { $count ->
    [one] tra 1 giorno
   *[other] tra { $count } giorni
}
overview-pulse-held = { $count ->
    [one] Una riunione negli ultimi 30 giorni, { $time } con gli ospiti.
   *[other] { $count } riunioni negli ultimi 30 giorni, { $time } con gli ospiti.
}
overview-pulse-held-vs = { $count ->
    [one] Una riunione negli ultimi 30 giorni, { $time } con gli ospiti, contro { $prev } nei 30 giorni precedenti.
   *[other] { $count } riunioni negli ultimi 30 giorni, { $time } con gli ospiti, contro { $prev } nei 30 giorni precedenti.
}
overview-pulse-booked = { $count ->
    [one] Nello stesso periodo è arrivata una nuova prenotazione.
   *[other] Nello stesso periodo sono arrivate { $count } nuove prenotazioni.
}
overview-pulse-booked-only = { $count ->
    [one] Negli ultimi 30 giorni è arrivata una nuova prenotazione.
   *[other] Negli ultimi 30 giorni sono arrivate { $count } nuove prenotazioni.
}
overview-links-page = La tua pagina
overview-agenda-nothing-else = Nient'altro nei prossimi 14 giorni.
overview-setup-count = { $count ->
    [one] 1 cosa da configurare
   *[other] { $count } cose da configurare
}
overview-ruler-booked = Prenotato
overview-ruler-pending = In attesa di una decisione
overview-ruler-unavailable = Non disponibile (il tuo calendario)
overview-key-open = Aperto alle prenotazioni
overview-ruler-unreadable = Evento ricorrente che calrs non sa leggere
overview-ruler-unreadable-tip = Considerato occupato per prudenza. La diagnostica mostra di quale evento si tratta.
overview-figures-title = Ultimi 30 giorni

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Prenotazioni
bookings-pending-approval = In attesa di approvazione
bookings-available-to-claim = Da prendere in carico
bookings-upcoming = Prossime prenotazioni
bookings-guest-booked = Prenotato dall'ospite:
bookings-resource = Risorsa:
bookings-confirm = Conferma
bookings-reschedule = Sposta
bookings-decline = Rifiuta
bookings-claim = Prendi in carico
bookings-badge-awaiting-reschedule = spostamento in attesa
bookings-badge-writeback-failed = non nel tuo calendario
bookings-writeback-failed-detail = Scrittura nel calendario non riuscita: { $error }
bookings-cancel = Annulla
bookings-reason-placeholder = Motivo (facoltativo)
bookings-confirm-cancel = Conferma l'annullamento
bookings-back = Indietro
bookings-empty = Ancora nessuna prenotazione in arrivo.<br>Condividi i tuoi { $link } così gli altri possono prenotare con te.
bookings-empty-link-label = link ai tipi di evento
bookings-search-placeholder = Cerca ospiti, email o incontri
bookings-recent = Ultimi 30 giorni
bookings-cancelled = Annullate e rifiutate

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Note degli organizzatori
host-notes-hint = Le vedono gli organizzatori di questa prenotazione, un membro del team che l'ha presa in carico e un amministratore mentre agisce come uno dei suoi organizzatori. Non vengono mai mostrate all'ospite né aggiunte all'invito o all'evento del calendario.
host-notes-placeholder = Per esempio: cosa è stato detto in una chiamata, cosa preparare.
host-notes-save = Salva le note
host-notes-saved = Note salvate.
host-notes-too-long = Le note degli organizzatori possono contenere al massimo { $max } caratteri.
host-notes-conflict = Queste note sono state modificate dopo l'apertura di questa pagina. La versione salvata è mostrata sotto; salvando di nuovo viene sostituita dal testo del campo.
host-notes-current = Versione salvata:
host-notes-last-edit = Ultima modifica di { $name }, { $when }
host-notes-last-edit-anon = Ultima modifica: { $when }
host-notes-edit = Modifica la nota
host-notes-marker = Nota degli organizzatori
host-notes-cleared = (cancellate)
host-notes-last-edit-as = Ultima modifica di { $name } (amministratore, come { $host }), { $when }
dash-not-found-title = Non trovato
dash-not-found-body = Questa pagina non esiste, oppure questo account non può vederla.
host-notes-from-guest = Dall'ospite:
bookings-host-notes = Note degli organizzatori:
email-detail-host-notes = Note degli organizzatori:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Team
teams-heading = Team
teams-new = Nuovo
teams-badge-public = pubblico
teams-badge-private = privato
teams-settings = Impostazioni
teams-view = Vedi
teams-empty = Ancora nessun team.
teams-empty-admin = { $link } per collaborare con il tuo team.
teams-empty-admin-link-label = Creane uno
teams-empty-member = I team vengono creati dagli amministratori. Chiedi loro di crearne uno e di aggiungerti come membro.
teams-subtitle = Persone che condividono incontri, prenotati a rotazione o tutti insieme.
teams-search-placeholder = Filtra per nome o link

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Link di invito
invite-links-heading = Link di invito
invite-links-new = Nuovo evento interno
invite-links-help = Genera link di prenotazione monouso per i tipi di evento interni. Qualsiasi collega autenticato può creare e condividere link da qui.
invite-links-hosted-by = Organizzato da { $host }
invite-links-get-link = Ottieni il link
invite-links-invites = Inviti
invite-links-empty = Ancora nessun tipo di evento interno.<br>{ $link } con visibilità «Interno» per permettere a ogni collega di generare link di prenotazione.
invite-links-empty-link-label = Crea un tipo di evento
invite-links-js-generating = Generazione...
invite-links-js-copied = Copiato!
invite-links-js-error = Errore

teams-member-count =
    { $count ->
        [one] { $count } membro
       *[other] { $count } membri
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Origini calendario
sources-heading = Origini calendario
sources-add = Aggiungi
sources-last-sync = Ultima sincronizzazione:
sources-sync-failing = Sincronizzazione non riuscita dal { $since } UTC: { $error }
sources-sync-check-password = Il server del calendario ha rifiutato le tue credenziali. Seleziona «{ $edit }», verifica il nome utente e salva la password attuale.
sources-sync = Sincronizza
sources-full-resync = Risincronizzazione completa
sources-full-resync-title = Svuota la cache e riscarica tutti gli eventi dal server
sources-test = Prova
sources-reconnect = Ricollega
sources-reconnect-title = Ripeti la procedura di consenso Google
sources-edit = Modifica
sources-remove = Rimuovi
sources-remove-confirm = Rimuovere l'origine «{ $name }»? Verranno eliminati tutti gli eventi sincronizzati da questa origine.
sources-no-write-calendar = Nessun calendario di scrittura selezionato. Le prenotazioni confermate restano in calrs e non vengono inviate a questo calendario. Scegline uno qui sotto per attivare la scrittura.
sources-write-calendar-read-only = Il calendario in cui vengono scritte le prenotazioni ora è di sola lettura, quindi non ci arrivano più. Scegline qui sotto uno modificabile.
sources-write-calendar-refused = Quel calendario non può ricevere prenotazioni: non è uno dei calendari di questa fonte, oppure l'account non può scriverci. Scegline un altro.
sources-microsoft-not-ready = calrs non ha ancora finito di leggere questo calendario. Fino ad allora le tue pagine di prenotazione non mostrano orari liberi. Ci vuole fino a circa un minuto dopo il collegamento; se dura di più, l'errore di sincronizzazione qui sopra spiega perché.
sources-write-bookings-to = Scrivi le prenotazioni in:
sources-write-none = Nessuno (non scrivere)
sources-empty = Nessuna origine calendario collegata. { $link } per controllare la disponibilità.
sources-empty-link-label = Aggiungine una
sources-subtitle = Calendari che calrs legge per sapere quando sei occupato, e in cui scrive le nuove prenotazioni.
sources-never-synced = Mai sincronizzato
sources-calendars = Calendari
sources-calendars-synced = Calendari sincronizzati: { $synced } su { $total }
source-calendars-page-title = Calendari da sincronizzare
source-calendars-heading = Calendari da sincronizzare
source-calendars-back = Torna alle origini calendario
source-calendars-help = Scegli quali calendari di { $name } calrs sincronizza. I calendari non selezionati non vengono mai scaricati e non bloccano la tua disponibilità.
source-calendars-select-all = Seleziona tutti
source-calendars-select-none = Deseleziona tutti
source-calendars-write-badge = Prenotazioni scritte qui
source-calendars-write-hint = Le prenotazioni confermate vengono scritte in questo calendario, che sia sincronizzato o no.
source-calendars-save = Salva
source-calendars-saved = Salvato. I calendari appena selezionati vengono scaricati alla prossima sincronizzazione; usa Sincronizza nella pagina delle origini per scaricarli subito.
source-calendars-empty = Nessun calendario trovato per questa origine. Avvia una sincronizzazione per individuarli.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Tipi di evento
event-types-heading = Tipi di evento
event-types-new = Nuovo
event-types-badge-disabled = disattivato
event-types-badge-internal = interno
event-types-badge-private = privato
event-types-badge-resources = risorse
event-types-badge-active = attivo
event-types-badge-expired = scaduto
event-types-badge-range-from = dal { $date }
event-types-badge-range-until = fino al { $date }
event-types-send-invites = Invia inviti
event-types-mode-collective = collettivo
event-types-mode-round-robin = a rotazione
event-types-edit = Modifica
event-types-disable = Disattiva
event-types-enable = Attiva
event-types-embed = Incorpora
event-types-overrides = Eccezioni
event-types-team-settings = Impostazioni del team
event-types-invites = Inviti
event-types-view-public = Vedi la pagina pubblica
event-types-view-page = Vedi la pagina
event-types-delete = Elimina
event-types-delete-confirm = Eliminare il tipo di evento «{ $title }»? L'operazione non può essere annullata.
event-types-duplicate = Duplica
event-types-duplicate-title = { $title } (copia)
event-types-empty = Ancora nessun tipo di evento. { $link } per iniziare ad accettare prenotazioni.
event-types-empty-link-label = Creane uno
event-types-subtitle = Gli incontri che si possono prenotare con te. Copia un link o incorporalo nel tuo sito.
event-types-search-placeholder = Filtra per titolo o link
event-types-switch-label = Accetta prenotazioni

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Grassetto (Ctrl+B)
editor-italic = Corsivo (Ctrl+I)
editor-strikethrough = Barrato
editor-code = Codice inline
editor-link = Inserisci un link (Ctrl+K)
editor-toggle-preview = Mostra o nascondi l'anteprima
editor-preview = Anteprima

# Profile and settings (templates/settings.html)

settings-page-title = Impostazioni
settings-heading = Profilo e impostazioni
settings-subtitle = Il tuo profilo pubblico, lingua, fuso orario e orari di lavoro predefiniti.
settings-public-page-label = La tua pagina di prenotazione pubblica
settings-copy = Copia
settings-copied = Copiato!
settings-open = Apri
settings-avatar = Avatar
settings-upload = Carica
settings-remove = Rimuovi
settings-display-name = Nome visualizzato
settings-display-name-placeholder = Il tuo nome
settings-username = Nome utente
settings-username-hint = (usato nel tuo URL di prenotazione)
settings-username-pattern-title = Solo lettere minuscole, cifre e trattini
settings-username-help = La tua pagina di prenotazione pubblica:
settings-title = Ruolo
settings-title-placeholder = per es. Ingegnera del software, Product manager
settings-title-help = Compare sul tuo profilo pubblico e nella barra laterale.
settings-bio = Biografia
settings-bio-placeholder = Racconta qualcosa di te...
settings-bio-help = Compare sulla tua pagina di prenotazione pubblica. Supporta **grassetto**, *corsivo*, ~~barrato~~, `codice` e [link](url).
settings-booking-email = E-mail per le prenotazioni
settings-booking-email-help = Questo indirizzo comparirà sulle tue pagine di prenotazione pubbliche e nelle notifiche via e-mail. Lascialo vuoto per usare l'indirizzo di accesso.
settings-booking-email-warning = Assicurati che questo indirizzo esista presso il tuo provider di posta. Altrimenti le notifiche non verranno recapitate.
settings-timezone = Fuso orario
settings-timezone-help = Le tue regole di disponibilità e gli orari di prenotazione sono calcolati in questo fuso orario.
settings-language = Lingua
settings-language-auto = Automatico (lingua del browser)
settings-language-help = Scegli una lingua per l'interfaccia, o lascia su Automatico per seguire l'impostazione del browser.
settings-public-page-language = Lingua delle pagine di prenotazione pubbliche
settings-public-page-language-visitor = La lingua di ogni visitatore
settings-public-page-language-host = Sempre la mia lingua
settings-public-page-language-help = Lingua del tuo profilo pubblico, delle tue pagine di prenotazione e delle e-mail ricevute dai tuoi ospiti. «Sempre la mia lingua» usa la lingua scelta sopra.
settings-error-public-page-language = Scegli una lingua valida per le pagine di prenotazione pubbliche.
settings-dynamic-group = Consenti ad altri di includermi nei link di gruppo dinamici
settings-dynamic-group-help = Se attivo, altri utenti possono creare al volo URL di incontro collettivo che ti includono (per es. { $example }).
settings-lend-resource = Presta il mio accesso al calendario per le prenotazioni di risorse
settings-lend-resource-help = Quando una prenotazione deve riservare una risorsa condivisa (laboratorio demo, sala riunioni) su cui il tuo account calendario può scrivere, consenti a calrs di usare le tue credenziali salvate per quella scrittura.
settings-default-availability = Disponibilità predefinita
settings-default-availability-help = Il tuo orario di lavoro predefinito. Viene usato per i link di gruppo dinamici quando altri ti includono in un incontro.
settings-copy-to-all = Copia su tutti i giorni
settings-copy-to-all-title = Copia le fasce del primo giorno attivo su tutti gli altri giorni attivi
settings-add-window = Aggiungi una fascia oraria
settings-remove-window = Rimuovi la fascia
settings-save = Salva le impostazioni
settings-appearance = Aspetto
settings-card-profile = Profilo
settings-card-languages = Lingue
settings-theme-system = Sistema
settings-theme-light = Chiaro
settings-theme-dark = Scuro

# Sign in (templates/auth/login.html)

login-page-title = Accedi
login-heading = Accedi
login-subtitle = Accedi al tuo account calrs
login-sso = Accedi con SSO
login-or = oppure
login-email = E-mail
login-password = Password
login-submit = Accedi con l'e-mail
login-no-account = Non hai un account? { $link }
login-register-link = Registrati

# Registration (templates/auth/register.html)

register-page-title = Registrazione
register-heading = Crea un account
register-subtitle = Registra un nuovo account calrs
register-domains-limited = La registrazione è limitata a: { $domains }
register-name = Nome
register-name-placeholder = Il tuo nome
register-email = E-mail
register-password = Password
register-password-hint = (min. 12 caratteri)
register-submit = Crea un account
register-have-account = Hai già un account? { $link }
register-signin-link = Accedi

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Troppi tentativi di accesso. Per favore, riprova più tardi.
auth-error-invalid-credentials = E-mail o password non validi
auth-error-internal = Errore interno
auth-error-registration-disabled = La registrazione è disattivata.
auth-error-name-length = Il nome deve essere lungo tra 1 e 255 caratteri
auth-error-email-length = L'e-mail deve essere lunga tra 1 e 255 caratteri
auth-error-email-invalid = Per favore, inserisci un indirizzo e-mail valido
auth-error-email-domain = Dominio e-mail non consentito
auth-error-password-length = La password deve essere lunga almeno 12 caratteri
auth-error-email-taken = Questa e-mail è già registrata
auth-sso-linked-elsewhere = Un account con questo indirizzo e-mail è già collegato a un'altra identità SSO. Rivolgiti all'amministrazione.
auth-sso-local-mfa = Esiste già un account con questo indirizzo e-mail che usa l'autenticazione a due fattori, quindi non può essere collegato automaticamente a SSO. Rivolgiti all'amministrazione.
auth-sso-no-account = Non esiste alcun account per questo indirizzo e-mail e i nuovi account non vengono creati automaticamente. Rivolgiti all'amministrazione.
auth-sso-unverified = Il tuo provider di identità non ha verificato il tuo indirizzo e-mail. Chiedi all'amministrazione di verificarlo presso il provider, poi riprova.
auth-sso-no-email = Il tuo provider di identità non ha inviato alcun indirizzo e-mail. Chiedi all'amministrazione di condividerlo con calrs, poi riprova.
auth-error-create-failed = Impossibile creare l'account

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Origine calendario
source-test-sync-heading = Sincronizzazione: { $name }
source-test-heading = Prova di connessione
source-write-page-title = Configura la scrittura sul calendario
source-write-back = Torna al pannello
source-write-heading = Dove devono finire le prenotazioni?
source-write-help = Quando qualcuno prenota un incontro con te, calrs può creare automaticamente l'evento nel tuo calendario. Scegli in quale calendario scrivere le prenotazioni per { $name }.
source-write-save = Salva
source-write-skip = Salta per ora
source-write-sync-results = Esiti della sincronizzazione

source-write-event-count =
    { $count ->
        [one] { $count } evento
       *[other] { $count } eventi
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Eccezioni per data
overrides-heading = Eccezioni per data
overrides-back-teams = Torna ai team
overrides-back-event-types = Torna ai tipi di evento
overrides-intro = Aggiungi eccezioni per date specifiche a { $title }
overrides-add-heading = Aggiungi un'eccezione
overrides-date = Data
overrides-type = Tipo di eccezione
overrides-type-blocked = Blocca l'intera giornata
overrides-type-custom = Orario personalizzato
overrides-start-time = Ora di inizio
overrides-end-time = Ora di fine
overrides-add-submit = Aggiungi l'eccezione
overrides-existing = Eccezioni esistenti
overrides-badge-blocked = bloccata
overrides-badge-custom = orario personalizzato
overrides-delete = Elimina
overrides-delete-confirm = Eliminare questa eccezione?
overrides-empty = Ancora nessuna eccezione per data.<br>Usa il modulo qui sopra per bloccare date specifiche (festività, giorni liberi) o impostare un orario personalizzato.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Scegli un tipo di evento per prenotare un orario.
team-profile-empty = Ancora nessun tipo di evento disponibile.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Diagnostica
troubleshoot-empty = Nessun tipo di evento trovato. { $link } per iniziare a diagnosticare la disponibilità.
troubleshoot-empty-link-label = Creane uno
troubleshoot-subtitle = Scopri perché gli slot di { $title } sono disponibili o bloccati
troubleshoot-buffer-before = { $duration } di margine prima
troubleshoot-buffer-after = { $duration } di margine dopo
troubleshoot-min-notice = { $duration } di preavviso
troubleshoot-blocked-override = Bloccato da un'eccezione per data (giorno libero)
troubleshoot-custom-hours-active = Eccezione con orario personalizzato attiva (sostituisce le regole settimanali)
troubleshoot-microsoft-not-ready = Il tuo calendario Microsoft non ha ancora completato la prima sincronizzazione: fino ad allora ogni orario risulta occupato. Vedi Fonti di calendario.
troubleshoot-legend-available = Disponibile
troubleshoot-legend-calendar-event = Evento di calendario
troubleshoot-legend-booking = Prenotazione
troubleshoot-legend-resource = Risorsa occupata
troubleshoot-legend-outside = Fuori orario
troubleshoot-legend-buffer = Margine / preavviso minimo
troubleshoot-blocked-slots = Slot bloccati
troubleshoot-none-date-blocked = Questa data è bloccata da un'eccezione di disponibilità (giorno libero). Nessuno slot disponibile.
troubleshoot-none-custom-hours = Eccezione con orario personalizzato attiva, ma nessuna fascia corrispondente. Controlla le impostazioni dell'eccezione.
troubleshoot-none-no-rules = Nessuna regola di disponibilità per questo giorno della settimana. Questo tipo di evento non è prenotabile il { $date }.
troubleshoot-none-all-bookable = Nessuno slot bloccato durante l'orario di disponibilità. Tutti gli orari sono prenotabili.
troubleshoot-label-outside = Fuori disponibilità
troubleshoot-label-available = Disponibile
troubleshoot-label-min-notice = Preavviso minimo ({ $duration })
troubleshoot-label-beyond-horizon = Oltre l'orizzonte di prenotazione ({ $days } giorni)
troubleshoot-label-outside-date-range = Fuori dal periodo prenotabile
troubleshoot-label-buffer = Margine ({ $duration })
troubleshoot-label-resource-busy = Risorsa occupata: { $names }
troubleshoot-detail-around = Intorno a: { $label }
troubleshoot-detail-around-booking = Intorno alla prenotazione di { $guest }
troubleshoot-reason-calendar-event = Evento di calendario: { $label }
troubleshoot-reason-booking = Prenotazione: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Inviti
invites-back-teams = Torna ai team
invites-back-event-types = Torna ai tipi di evento
invites-intro = Invia link di invito per { $title }
invites-capped = <strong>L'inserimento è stato limitato a { $max } destinatari per invio.</strong> Invia i restanti in un altro giro.
invites-failed-hint = Controlla i log del server per i dettagli.
invites-quick-link = Link rapido
invites-quick-link-help = Genera un link monouso e copialo negli appunti.
invites-get-link = Ottieni il link
invites-or-email = Oppure invia per e-mail
invites-recipients = Destinatari
invites-recipients-hint = (un indirizzo per riga, al massimo { $max })
invites-message = Messaggio personale
invites-message-hint = (facoltativo, inviato a tutti i destinatari)
invites-message-placeholder = Non vedo l'ora di mostrarti una demo...
invites-expires-in = Scade tra
invites-expires-days = { $days } giorni
invites-expires-never = Mai
invites-allow-multiple = Consenti più prenotazioni per destinatario
invites-send = Invia gli inviti
invites-sent-heading = Inviti inviati
invites-badge-expired = scaduto
invites-badge-used = usato
invites-badge-active = attivo
invites-sent-by = Inviato da { $name }
invites-uses = { $used }/{ $max } utilizzi
invites-expires-at = Scade il { $date }
invites-copy-link = Copia il link
invites-delete = Elimina
invites-delete-confirm = Eliminare questo invito?
invites-empty = Ancora nessun invito inviato. Usa il modulo qui sopra per mandare a qualcuno un link di prenotazione.
invites-js-generating = Generazione...
invites-js-copied = Copiato!
invites-js-error = Errore

invites-sent-count =
    { $count ->
        [one] { $count } invito inviato.
       *[other] { $count } inviti inviati.
    }

invites-skipped-invalid =
    { $count ->
        [one] { $count } riga non valida ignorata:
       *[other] { $count } righe non valide ignorate:
    }

invites-skipped-duplicate =
    { $count ->
        [one] { $count } riga duplicata ignorata:
       *[other] { $count } righe duplicate ignorate:
    }

invites-failed =
    { $count ->
        [one] { $count } invito non riuscito (DB o SMTP):
       *[other] { $count } inviti non riusciti (DB o SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Modifica l'origine calendario
source-form-title-add = Aggiungi un calendario
source-form-heading-edit = Modifica l'origine calendario
source-form-heading-add = Collega un calendario
source-form-subtitle-edit = Aggiorna la connessione. Lascia la password vuota per mantenere quella esistente. Dopo aver cambiato URL o nome utente, esegui una sincronizzazione per aggiornare l'elenco dei calendari rilevati.
source-form-subtitle-add = Collega un server CalDAV o Microsoft Exchange (EWS) così calrs può controllare la disponibilità quando gli ospiti prenotano.
source-form-server-title = Server CalDAV o Exchange
source-form-backend = Backend
source-form-preset = Preimpostazione
source-form-connect-google = Collega con Google
source-form-google-unavailable = Google Calendar non è disponibile. Rivolgiti all'amministrazione.
source-form-name = Nome visualizzato
source-form-name-placeholder = Il mio calendario
source-form-url-caldav = URL CalDAV
source-form-url-ews = URL dell'endpoint EWS
source-form-username = Nome utente
source-form-password = Password
source-form-password-keep = Lascia vuoto per mantenere quella esistente
source-form-password-placeholder = Password per app o password dell'account
source-form-skip-test = Salta la prova di connessione
source-form-skip-test-help = Usalo se la prova si blocca (succede con alcune installazioni BlueMind o Zimbra). Puoi provare la connessione più tardi.
source-form-save = Salva le modifiche
source-form-add = Aggiungi l'origine calendario
source-form-help-google-configured = Premi il pulsante qui sotto per autorizzare calrs ad accedere al tuo Google Calendar.
source-form-help-google-unconfigured = L'integrazione con Google Calendar non è ancora configurata. Chiedi all'amministrazione di impostare le credenziali OAuth2 di Google nel pannello di amministrazione.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Usa l'endpoint DAV del tuo server BlueMind.<br> Di norma: <code>https://mail.yourcompany.com/dav/</code><br> Il nome utente è il tuo <strong>indirizzo e-mail</strong> (per es. <code>alice@yourcompany.com</code>), non solo il nome di accesso.<br> Se la prova di connessione si blocca, seleziona «Salta la prova di connessione» e sincronizza direttamente.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Usa la radice WebDAV, non l'URL di un singolo calendario.<br> Di norma: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Usa il tuo indirizzo completo nel percorso dell'URL.<br> Esempio: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Usa una password per app (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Usa <code>https://caldav.icloud.com/</code><br> Ti serve una password per app da <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Sicurezza &rarr; Password per app).
source-form-help-zimbra = <strong>Zimbra</strong> — Usa l'endpoint DAV del tuo server Zimbra.<br> Di norma: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Usa l'endpoint DAV di SOGo.<br> Di norma: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Usa l'URL radice del server.<br> Di norma: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: Usa l'endpoint DAV del tuo server Baikal.<br> Di norma: <code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: Usa l'endpoint CalDAV del tuo server Kerio Connect.<br> Di norma: <code>https://mail.example.com/caldav/</code><br> Kerio elenca tutti i calendari a cui sei iscritto. Dopo aver aggiunto la fonte, scegli quali sincronizzare con il pulsante <em>Calendari</em>.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Usa l'endpoint SOAP:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> Il nome utente è l'indirizzo della casella; la password deve accettare HTTP Basic su TLS (attivalo su una casella di servizio se il tuo tenant lo ha disabilitato).<br> Ricordati di scegliere anche <strong>Microsoft Exchange (EWS)</strong> nel menu Backend qui sopra.
source-form-help-google = <strong>Google Calendar</strong>: connessione tramite OAuth2. Nessuna password necessaria.<br>
source-form-help-other = Inserisci l'<strong>URL radice DAV</strong> del tuo server CalDAV, non quella di un singolo calendario né un link pubblico.<br> calrs rileverà i tuoi calendari automaticamente tramite PROPFIND (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Grassetto
editor-italic-short = Corsivo
editor-link-short = Inserisci un link

# Team creation (templates/team_form.html)

team-form-heading = Nuovo team
team-form-name = Nome del team
team-form-name-placeholder = Ingegneria
team-form-slug = Identificativo
team-form-slug-hint = (identificativo adatto agli URL)
team-form-slug-pattern-title = Solo lettere minuscole, cifre e trattini
team-form-description = Descrizione
team-form-optional = (facoltativo)
team-form-description-placeholder = Di cosa si occupa questo team...
team-form-description-help = Compare sulla pagina del team. Supporta **grassetto**, *corsivo* e [link](url).
team-form-visibility = Visibilità
team-form-public = Pubblico
team-form-private = Privato
team-form-visibility-help = I team privati ricevono un token di invito da condividere. I team pubblici compaiono sulla pagina del profilo del team.
team-form-members = Membri
team-form-members-help = Verrai aggiunto automaticamente come amministratore del team. Aggiungi singoli utenti o collega gruppi OIDC.
team-form-search-placeholder = Cerca utenti o gruppi...
team-form-search-users = Utenti
team-form-search-groups = Gruppi OIDC
team-form-you = (tu)
team-form-submit = Crea il team

# Team settings (templates/team_settings.html)

team-settings-page-title = Impostazioni
team-settings-subtitle = Impostazioni del team: possono modificarle gli amministratori del team.
team-settings-public-url = URL pubblico
team-settings-public-url-help = Con questo link chiunque può prenotare.
team-settings-invite-link = Link di invito
team-settings-invite-link-help = Condividi questo link per dare accesso alla pagina di prenotazione di questo team privato.
team-settings-avatar = Avatar del team
team-settings-profile = Profilo
team-settings-description-placeholder = Racconta qualcosa di questo team...
team-settings-description-help = Compare sulla pagina di prenotazione pubblica del team. Supporta **grassetto**, *corsivo* e [link](url).
team-settings-visibility-help = I team pubblici compaiono sulla pagina del profilo del team. Per quelli privati serve un link di invito.
team-settings-members-help = Gestisci chi fa parte di questo team. Aggiungi singoli utenti o collega gruppi OIDC per la sincronizzazione automatica.
team-settings-time-off-help = Assenze previste dei membri, nel tuo fuso orario, { $timezone }. Le loro note restano private.
team-settings-role-member = Membro
team-settings-role-admin = Amministratore
team-settings-oidc-group = Gruppo OIDC
team-settings-remove = Rimuovi
team-settings-save = Salva le modifiche
team-settings-danger-zone = Zona pericolosa
team-settings-danger-help = Elimina definitivamente questo team. I tipi di evento verranno scollegati, non eliminati. L'operazione non può essere annullata.
team-settings-delete = Elimina questo team
team-settings-delete-confirm = Eliminare il team «{ $name }»? L'operazione non può essere annullata.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Modifica il tipo di evento
etf-heading-new = Nuovo tipo di evento
etf-disabled-banner = Questo tipo di evento è disattivato, quindi nessuno può ancora prenotarlo.
etf-team = Team
etf-team-hint = (facoltativo: lascia vuoto per un tipo di evento personale)
etf-team-personal = Personale
etf-scheduling-mode = Modalità di assegnazione
etf-mode-round-robin = A rotazione: assegna a un membro disponibile
etf-mode-collective = Collettivo: tutti i membri devono essere disponibili
etf-scheduling-mode-help = «A rotazione» assegna la prenotazione a un membro disponibile (prima il meno impegnato). «Collettivo» richiede che tutti i membri siano liberi nello stesso momento.
etf-title = Titolo
etf-title-placeholder = Chiamata conoscitiva da 30 min
etf-slug = Identificativo
etf-slug-placeholder = generato dal titolo
etf-description-placeholder = Una breve chiamata conoscitiva per parlare di...
etf-description-help = Compare sulla pagina di prenotazione. Supporta **grassetto**, *corsivo* e [link](url).
etf-location = Luogo
etf-location-link = Videochiamata (URL fisso)
etf-location-jitsi = Jitsi (stanza generata automaticamente)
etf-location-webhook = Webhook (fornitore personalizzato)
etf-location-phone = Telefono
etf-location-in-person = Di persona
etf-location-custom = Personalizzato
etf-location-details = Dettagli
etf-location-details-placeholder = https://meet.example.com/mia-stanza
etf-pattern-placeholder = Lascia vuoto per usare lo schema predefinito dell'organizzazione
etf-duration = Durata (minuti)
etf-slot-interval = Intervallo tra gli slot (minuti)
etf-slot-interval-placeholder = Come la durata
etf-slot-interval-help = Ogni quanto iniziano gli slot. Lascia vuoto per seguire la durata.
etf-required-members = Membri necessari
etf-required-members-help = Tutti i membri selezionati devono essere liberi perché uno slot venga proposto. Deseleziona chi vuoi escludere (la sua disponibilità verrà ignorata).
etf-member-priority = Priorità dei membri
etf-member-priority-help = I membri con priorità più alta ricevono prima le prenotazioni, se disponibili. A parità di priorità si bilancia in base alle prenotazioni recenti.
etf-member-timezone-title = Fuso orario del membro. Il suo orario di lavoro personale è interpretato in questo fuso.
etf-priority-high = Alta
etf-priority-medium = Media
etf-priority-low = Bassa
etf-section-availability = Disponibilità
etf-timezone-help = Gli orari qui sotto sono interpretati in questo fuso orario. Per i tipi di evento di team, scegli il fuso di lavoro del team (non per forza quello di chi lo crea).
etf-reset-default = Ripristina i miei valori predefiniti
etf-reset-default-title = Sostituisci questi orari con la disponibilità predefinita del tuo profilo
etf-availability-prefilled = Precompilato dalla tua { $link }. Puoi modificarlo qui per questo tipo di evento.
etf-availability-prefilled-link = disponibilità predefinita
etf-section-buffers = Margini e preavviso
etf-buffer-before = Margine prima (min)
etf-buffer-after = Margine dopo (min)
etf-min-notice = Preavviso minimo
etf-min-notice-help = Con quanto anticipo si deve prenotare.
etf-section-limits = Limiti di prenotazione
etf-first-slot-only = Uno slot al giorno
etf-first-slot-only-help = Mostra solo il primo orario disponibile di ogni giorno.
etf-freq-limit = Limita la frequenza delle prenotazioni
etf-freq-limit-help = Limita quante volte questo evento può essere prenotato per periodo.
etf-add-limit = Aggiungi un limite
etf-section-options = Opzioni di prenotazione
etf-requires-confirmation = Richiede conferma
etf-requires-confirmation-help = Le prenotazioni resteranno in attesa finché non le approvi dal pannello.
etf-sms = Notifiche SMS
etf-sms-off = Disattivate, nessun numero richiesto
etf-sms-optional = Facoltativo, gli ospiti possono lasciare un numero
etf-sms-required = Obbligatorio, gli ospiti devono lasciare un numero
etf-sms-help = Invia un SMS all'ospite, oltre all'e-mail, quando la sua prenotazione viene confermata, spostata, annullata o sta per iniziare. Chi lascia il campo vuoto semplicemente non riceve SMS. Richiede un gateway SMS nel { $link }.
etf-admin-panel-link = pannello di amministrazione
etf-additional-guests = Ospiti aggiuntivi
etf-guests-none = Gli ospiti non possono aggiungerne altri
etf-additional-guests-help = Consenti a chi prenota di invitare altri partecipanti, che riceveranno l'invito nel calendario.
etf-default-view = Vista calendario predefinita
etf-view-month = Mese: griglia del calendario con elenco degli slot
etf-view-week = Settimana: colonne su 7 giorni con gli slot
etf-view-column = Colonna: giorni in elenco con i relativi slot
etf-view-week-short = settimanale
etf-view-column-short = a colonne
etf-default-view-help = La vista che gli ospiti vedono per prima. Possono cambiarla quando vogliono.
etf-conflict-calendars = Calendari per i conflitti
etf-conflict-calendars-help = Scegli quali calendari controllare per i conflitti. Se non ne selezioni nessuno, vengono controllati i tuoi calendari occupati, ma non quelli che i colleghi ti hanno condiviso: seleziona tutti i calendari che devono bloccare, compresi quelli condivisi.
etf-no-resources = Ancora nessuna risorsa condivisa configurata. Aggiungine una (laboratorio demo, sala riunioni) nel { $link } per richiederla qui.
etf-section-access = Accesso e notifiche
etf-visibility-public = Pubblico: visibile sul tuo profilo
etf-visibility-internal = Interno: ogni collega può generare link di invito
etf-visibility-private = Privato: solo tramite link di invito
etf-visibility-help = Determina chi può vedere e prenotare questo tipo di evento.
etf-vis-internal = Interno
etf-reminder = Promemoria della prenotazione
etf-reminder-none = Nessun promemoria
etf-reminder-help = Invia un'e-mail di promemoria a te e al tuo ospite prima dell'incontro.
etf-guest-footer = Piè di pagina delle e-mail
etf-guest-footer-placeholder = es. Domande? Telefono: +39 06 1234567
etf-guest-footer-help = Aggiunto in fondo a ogni e-mail che l'ospite riceve per questa prenotazione, in qualsiasi lingua. Sostituisce il piè di pagina predefinito impostato dall'amministratore. Solo grassetto, corsivo e link.
etf-dynamic-group = Link di gruppo dinamico
etf-dynamic-group-help = Crea un link d'incontro estemporaneo che controlla la disponibilità tua e di altri utenti.
etf-dynamic-group-search = Cerca un utente da aggiungere...
etf-dynamic-group-note = Vengono mostrati solo gli utenti che consentono i link di gruppo dinamici.
etf-dynamic-group-url = URL del link di gruppo
etf-watcher-teams = Team osservatori
etf-watcher-teams-help = I team selezionati riceveranno una notifica a ogni prenotazione. I loro membri possono prendere in carico una prenotazione per parteciparvi.
etf-watcher-team-locked = Non è uno dei tuoi team, resta assegnato
etf-watcher-team-private = Un team privato
etf-save = Salva le modifiche
etf-create = Crea il tipo di evento
etf-js-loading = Caricamento...
etf-js-no-default = Nessun valore predefinito
etf-js-reset-done = Ripristinato!
etf-js-error = Errore
etf-js-remove-limit = Rimuovi il limite
etf-period-day = Al giorno
etf-period-week = A settimana
etf-period-month = Al mese
etf-period-year = All'anno

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = Nessun giorno impostato
etf-hint-every-day = Tutti i giorni
etf-fmt-day-one = %1 giorno
etf-fmt-day-other = %1 giorni
etf-fmt-hours = %1 h
etf-fmt-minutes = %1 min
etf-hint-buffer-both = %1 min prima, %2 min dopo
etf-hint-buffer-before = %1 min di margine prima
etf-hint-buffer-after = %1 min di margine dopo
etf-hint-notice = %1 di preavviso
etf-hint-no-buffers = Nessun margine, prenotabile a qualsiasi ora
etf-hint-max = Max %1
etf-hint-period-day = /giorno
etf-hint-period-week = /settimana
etf-hint-period-month = /mese
etf-hint-period-year = /anno
etf-hint-no-limits = Nessun limite
etf-hint-confirmation-required = Richiede conferma
etf-hint-auto-confirmed = Conferma automatica
etf-hint-extra-guests-one = fino a %1 ospite in più
etf-hint-extra-guests-other = fino a %1 ospiti in più
etf-hint-view = vista %1
etf-hint-reminder = promemoria %1 prima
etf-hint-no-reminder = nessun promemoria

etf-guests-up-to =
    { $count ->
        [one] Fino a { $count } ospite aggiuntivo
       *[other] Fino a { $count } ospiti aggiuntivi
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } ora prima
       *[other] { $count } ore prima
    }

etf-reminder-days =
    { $count ->
        [one] { $count } giorno prima
       *[other] { $count } giorni prima
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Stai creando un tipo di evento <strong>pubblico</strong> &mdash; chiunque abbia il link può prenotare.
etf-preset-private = Stai creando un tipo di evento <strong>privato</strong> &mdash; possono prenotare solo le persone che inviti.
etf-preset-internal = Stai creando un tipo di evento <strong>interno</strong> &mdash; ogni collega può condividere il link di prenotazione.
etf-preset-team = Stai creando un tipo di evento <strong>di team</strong> &mdash; le prenotazioni vengono distribuite tra i membri del team.
etf-pattern-hint = Schema personalizzato facoltativo. Segnaposto: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Lascia vuoto per usare lo schema predefinito dell'organizzazione impostato dall'amministrazione.
etf-pattern-random-warning = Questo schema non contiene il segnaposto <code>{"{"}random{"}"}</code>. Due prenotazioni di questo tipo di evento nello stesso giorno condivideranno la stessa stanza, e il secondo ospite può ritrovarsi nell'incontro del primo. Usa stanze fisse solo se è proprio ciò che vuoi.
etf-webhook-hint = L'URL dell'incontro per ogni prenotazione viene recuperato dal webhook che l'amministrazione ha configurato in Amministrazione &rarr; Webhook incontri. Qui non serve alcun URL.

# Admin panel (templates/admin.html)

admin-page-title = Amministrazione
admin-action-refused = Azione rifiutata:
admin-error-last-admin = È l'ultimo amministratore attivo. Promuovi o riattiva prima un altro amministratore.
admin-logo = Logo aziendale
admin-logo-help = Compare sulle pagine di prenotazione pubbliche. PNG, JPEG, GIF o WebP, max 2 MB.
admin-logo-light = Tema chiaro
admin-logo-dark = Tema scuro
admin-logo-dark-help = Facoltativo. Compare quando il visitatore usa il tema scuro; senza di esso, il logo chiaro viene usato in entrambi i temi.
admin-logo-refused = Il logo non è stato salvato. Carica un'immagine PNG, JPEG, GIF o WebP di massimo 2 MB.
admin-favicon = Favicon
admin-favicon-help = Compare nelle schede del browser e nei segnalibri. Consigliato: un PNG quadrato di almeno 32×32 pixel, max 512 KB. Senza, viene mostrato il granchio di calrs.
admin-favicon-saved = Favicon salvata.
admin-favicon-refused = La favicon non è stata salvata. Carica un'immagine PNG, JPEG, GIF o WebP di massimo 512 KB.
admin-upload-save-failed = Impossibile scrivere il file nella cartella dati del server. I dettagli sono nel log del server.

# User and team avatar uploads (#307)
avatar-upload-refused = L'immagine non è stata salvata. Carica un'immagine PNG, JPEG, GIF o WebP di al massimo 2 MB.
avatar-upload-save-failed = Non è stato possibile salvare l'immagine sul server. Riprova più tardi o chiedi al tuo amministratore di controllare il log del server.
admin-company-link = Link aziendale
admin-company-link-help = Sulle pagine di prenotazione pubbliche il logo rimanda a questo URL. Lascia vuoto per non inserire alcun link.
admin-theme = Tema
admin-theme-help = Scegli un tema di colori per tutte le pagine. Il passaggio tra chiaro e scuro è indipendente: i temi si adattano a entrambe le modalità.
admin-theme-default = Predefinito
admin-theme-default-desc = Blu pulito
admin-theme-nord-desc = Brina artica
admin-theme-dracula-desc = Viola scuro
admin-theme-gruvbox-desc = Retrò caldo
admin-theme-solarized-desc = Il classico di Ethan
admin-theme-tokyo-desc = Città al neon
admin-theme-custom = Personalizzato
admin-theme-custom-desc = I tuoi colori
admin-custom-colors = Colori personalizzati
admin-color-accent = Colore d'accento
admin-color-accent-hover = Accento al passaggio del mouse
admin-color-bg = Sfondo
admin-color-surface = Superficie
admin-color-text = Testo
admin-save-theme = Salva il tema
admin-users = Utenti
admin-user-filter = Filtra per nome o e-mail…
admin-badge-admin = amministratore
admin-badge-disabled = disattivato
admin-impersonate = Impersona
admin-demote = Retrocedi
admin-promote = Promuovi
admin-disable = Disattiva
admin-enable = Attiva
admin-delete = Elimina
admin-no-users-match = Nessun utente corrisponde al filtro.
admin-no-users = Ancora nessun utente.
admin-groups = Gruppi
admin-group-filter = Filtra per nome del gruppo…
admin-group-name = Nome del gruppo
admin-weight = peso:
admin-no-groups-match = Nessun gruppo corrisponde al filtro.
admin-no-groups = Ancora nessun gruppo sincronizzato. I gruppi vengono sincronizzati automaticamente dal tuo provider OIDC.
admin-auth-settings = Impostazioni di accesso
admin-registration-enabled = Registrazione attiva
admin-allowed-domains = Domini e-mail consentiti
admin-allowed-domains-hint = (separati da virgole, vuoto per consentirli tutti)
admin-save-auth = Salva le impostazioni di accesso
admin-system-settings = Impostazioni di sistema
admin-base-url = URL di base
admin-base-url-help = URL pubblico di questa istanza. Viene usato per i reindirizzamenti OIDC e per i link nelle e-mail (approva/rifiuta, annulla, promemoria).
admin-private-hosts = Elenco di host privati consentiti
admin-private-hosts-help = Nomi host, separati da virgole, a cui è consentito risolvere su IP privati o riservati per le origini CalDAV/EWS (deroga alla protezione SSRF). Aggiungi solo host che controlli (per esempio un server calendario sulla stessa rete Docker). Lascia vuoto per mantenere la protezione attiva su tutti gli host.
admin-trusted-proxies = Proxy attendibili
admin-trusted-proxies-help = Indirizzi o intervalli CIDR dei reverse proxy di cui si accetta l'intestazione X-Forwarded-For per distinguere i client nei limiti di frequenza. Lascia vuoto per il valore predefinito (intervalli di loopback, privati, locali univoci e link-local: un proxy sullo stesso host o sulla stessa rete Docker). Inserisci none se calrs è raggiunto direttamente, così un client non può spacciarsi per un altro indirizzo.
admin-trusted-proxies-everyone = Proxy attendibili: «{ $entry }» darebbe fiducia a ogni indirizzo, e qualsiasi client potrebbe spacciarsi per un altro. Indica invece l’indirizzo o l’intervallo del tuo proxy.
admin-trusted-proxies-invalid = Proxy attendibili: «{ $entry }» non è un indirizzo IP né un intervallo CIDR.
admin-german-formal = Forma di cortesia in tedesco
admin-german-formal-du = Informale (du)
admin-german-formal-sie = Formale (Sie)
admin-german-formal-help = Come le pagine e le email si rivolgono ai visitatori il cui browser chiede il tedesco. Chi ha scelto una lingua in Profilo e impostazioni mantiene la propria.
admin-unset-env = Rimuovi la variabile d'ambiente per poter modificare questo valore da qui.
admin-save-system = Salva le impostazioni di sistema
admin-status = Stato:
admin-status-enabled = attivo
admin-status-disabled = disattivato
admin-status-disabled-paren = (disattivato)
admin-status-configured = configurato
admin-status-not-configured = non configurato
admin-via-environment = (tramite l'ambiente)
admin-issuer = Emittente:
admin-client-id = ID client:
admin-instance = Istanza:
admin-oidc-settings = Impostazioni OIDC
admin-oidc-enabled = OIDC attivo
admin-issuer-url = URL dell'emittente
admin-client-id-label = ID client
admin-client-secret = Client secret
admin-keep-current-hint = (lascia vuoto per mantenere quello attuale)
admin-keep-current-set-hint = (lascia vuoto per mantenere quello attuale: ne è già impostato uno)
admin-keep-unchanged = Lascia vuoto per non modificarlo
admin-oidc-auto-register = Registra automaticamente i nuovi utenti da OIDC
admin-save-oidc = Salva le impostazioni OIDC
admin-google = Google Calendar (OAuth2)
admin-save-google = Salva le impostazioni OAuth2 di Google
admin-captcha = Captcha
admin-instance-url = URL dell'istanza
admin-site-key = Chiave del sito
admin-secret = Secret
admin-widget-url = URL dello script del widget
admin-widget-url-help = Cambialo se il CDN è bloccato. Le modifiche hanno effetto subito dopo il salvataggio.
admin-wasm-url = URL del WASM del widget
admin-wasm-url-help = Da dove il widget carica il suo risolutore. Indica il file WASM servito dal tuo server Cap perché le pagine di prenotazione non contattino più cdn.jsdelivr.net. Lascia vuoto per il valore predefinito.
admin-captcha-wasm-url-invalid = L'URL del WASM del widget deve essere un URL http(s) assoluto.
admin-captcha-disable-help = Lascia vuoti URL dell'istanza, chiave del sito e secret per disattivare il captcha sulle pagine di prenotazione.
admin-save-captcha = Salva le impostazioni del captcha
admin-resources = Risorse
admin-resources-help = Risorse condivise prenotabili (laboratorio demo, sale riunioni) basate su un feed di calendario. Collegate ai tipi di evento, una risorsa occupata blocca le prenotazioni.
admin-resource-stats = Eventi in cache: { $events } &middot; Collegata a { $attached } tipo/i di evento
admin-never = mai
admin-resource-sync-failed = (ultimo tentativo non riuscito: { $error })
admin-writeback-enabled = Scrittura: attiva ({ $via })
admin-writeback-readonly = Scrittura: sola lettura
admin-teams-allowed = Team autorizzati:
admin-teams-allowed-none = nessuno (solo amministratori globali)
admin-sync-now = Sincronizza ora
admin-test-write = Prova la scrittura
admin-delete-resource-confirm = Eliminare questa risorsa? I tipi di evento che la usano smetteranno di controllarla.
admin-name = Nome
admin-name-help = Lascia vuoto per prendere il nome dal feed.
admin-feed-url = URL del feed ICS (indirizzo di pubblicazione)
admin-feed-url-help = BlueMind: l'indirizzo di calendario pubblico o privato del calendario della risorsa.
admin-caldav-url = URL della collezione CalDAV (per la scrittura)
admin-caldav-url-help = Facoltativo. Con BlueMind viene ricavato automaticamente dall'URL del feed.
admin-caldav-username = Nome utente CalDAV
admin-caldav-password = Password CalDAV
admin-resource-teams = Team autorizzati a usare questa risorsa
admin-resource-teams-help = Gli amministratori di questi team possono collegare la risorsa ai loro tipi di evento di team. Vuoto: solo amministratori globali.
admin-no-teams = Ancora nessun team.
admin-save-resource = Salva la risorsa
admin-add-resource = Aggiungi una risorsa
admin-jitsi = Jitsi (link d'incontro generati automaticamente)
admin-jitsi-help = Quando il luogo di un tipo di evento è «Jitsi (stanza generata automaticamente)», calrs costruisce per ogni prenotazione un URL di stanza nuovo aggiungendo lo schema qui sotto al tuo URL di base Jitsi. Non serve alcuna chiamata a un'API esterna.
admin-display-name = Nome visualizzato
admin-jitsi-display-name-placeholder = per es. Meet DYB
admin-jitsi-display-name-help = Viene mostrato agli ospiti nel selettore degli slot e nel modulo di prenotazione. Se lasciato vuoto, si usa «Videochiamata».
admin-room-pattern = Schema del nome della stanza
admin-jitsi-disable-help = Lascia vuoto l'URL di base per disattivare la generazione automatica di Jitsi.
admin-save-jitsi = Salva le impostazioni di Jitsi
admin-meeting-webhook = Webhook incontri (fornitore personalizzato)
admin-webhook-url = URL del webhook
admin-webhook-display-name-placeholder = per es. Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Viene mostrato agli ospiti al posto dell'etichetta generica «Videochiamata».
admin-authentication = Autenticazione
admin-auth-none = Nessuna
admin-auth-hmac = HMAC-SHA256 (intestazione X-Calrs-Signature)
admin-shared-secret = Secret condiviso
admin-webhook-disable-help = Lascia vuoto l'URL per disattivare il webhook incontri.
admin-save-webhook = Salva le impostazioni del webhook
admin-smtp = Impostazioni SMTP
admin-smtp-test-sent = E-mail di prova inviata.
admin-smtp-test-failed = Non è stato possibile inviare l'e-mail di prova. Controlla i log del server e le tue impostazioni SMTP.
admin-smtp-env-error = Errore nella configurazione SMTP dell'ambiente:
admin-smtp-host = Host:
admin-smtp-from = Mittente:
admin-smtp-enabled = SMTP attivo
admin-host = Host
admin-port = Porta
admin-tls-mode = Modalità TLS
admin-tls-starttls = STARTTLS (porta 587)
admin-tls-implicit = TLS implicito (porta 465)
admin-tls-none = Nessuna, non cifrata (solo MTA locale)
admin-smtp-username-hint = (lascia vuoto per un relay senza autenticazione)
admin-from-email = E-mail del mittente
admin-from-name = Nome del mittente
admin-save-smtp = Salva le impostazioni SMTP
admin-send-test-email = Invia un'e-mail di prova a
admin-send-test-email-hint = (per impostazione predefinita, l'e-mail del tuo account)
admin-send-test-email-btn = Invia l'e-mail di prova
admin-smtp-clear-confirm = Eliminare la configurazione SMTP salvata nel database?
admin-clear-db-config = Cancella la configurazione dal database
admin-sms = Impostazioni SMS
admin-sms-help = Facoltativo. Gli SMS vengono inviati solo per le prenotazioni di tipi di evento con le «Notifiche SMS» attive, e solo se l'ospite ha lasciato un numero di telefono.
admin-sms-test-sent = Messaggio di prova inviato.
admin-sms-test-checked = Credenziali accettate.
admin-sms-test-error = Il gateway SMS ha rifiutato la richiesta.
admin-sms-captcha-warning = Il modulo di prenotazione è pubblico e il numero del destinatario lo indica l'ospite, quindi gli SMS senza captcha sono un relay aperto che qualcun altro può farti pagare. Configura il captcha qui sopra e limita i paesi di destinazione nelle impostazioni del tuo gateway.
admin-sms-sent-today = Inviati oggi:
admin-sms-segments-today = Segmenti fatturati oggi:
admin-sms-unknown-today = Senza risposta dal gateway, conteggiati nel limite:
admin-sms-of-cap = su { $cap }
admin-sms-config-error = Errore nella configurazione SMS:
admin-sms-gateway = Gateway:
admin-sms-account = Account:
admin-sms-sender = Mittente:
admin-sms-enabled = SMS attivi
admin-sms-gateway-label = Gateway
admin-required-on-switch = Obbligatorio quando si cambia gateway
admin-sms-docs = Documentazione dell'API di { $provider }
admin-sms-country = Prefisso internazionale predefinito
admin-sms-country-hint = (usato quando gli ospiti inseriscono un numero locale)
admin-sms-daily-cap = Limite giornaliero
admin-sms-daily-cap-hint = (segmenti SMS fatturati per giorno UTC per l'intera istanza, 0 per nessun limite)
admin-sms-daily-cap-help = Un messaggio fino a 160 caratteri è un segmento, o fino a 70 se contiene un carattere fuori dall'alfabeto GSM; uno più lungo viene fatturato un segmento ogni 153 caratteri (67), e contano anche i messaggi di prova. Superato il limite, calrs smette di inviare SMS e continua a inviare e-mail, così nessuna prenotazione fallisce perché il budget SMS è esaurito.
admin-save-sms = Salva le impostazioni SMS
admin-send-test-sms = Invia un messaggio di prova a
admin-send-test-sms-hint-check = (lascia vuoto per verificare solo le credenziali)
admin-send-test-sms-hint-e164 = (formato E.164)
admin-test-gateway = Prova il gateway
admin-sms-clear-confirm = Eliminare la configurazione SMS salvata nel database?
admin-sms-allow-all = Consenti a ogni utente di attivare gli SMS sui propri tipi di evento
admin-sms-allow-all-help = Disattivato per impostazione predefinita: gli SMS consumano il credito dell'account configurato qui, quindi solo gli amministratori possono mettere un tipo di evento in modalità SMS.
admin-save-policy = Salva la politica
admin-guest-footer = Piè di pagina delle e-mail agli ospiti
admin-guest-footer-help = Un breve testo aggiunto in fondo a ogni e-mail inviata a ospiti e partecipanti: conferme, promemoria, annullamenti e così via. Le e-mail all'organizzatore e al membro del team che ha preso in carico la prenotazione non cambiano.
admin-guest-footer-default = Piè di pagina predefinito
admin-guest-footer-default-help = Usato quando un tipo di evento non ha un piè di pagina proprio. Lo stesso testo viene inviato in tutte le lingue. Solo grassetto, corsivo e link.
admin-guest-footer-allow-all = Consenti a ogni utente di impostare un piè di pagina sui propri tipi di evento
admin-guest-footer-allow-all-help = Disattivato per impostazione predefinita: il piè di pagina parte a nome di questa istanza, quindi solo gli amministratori possono scriverne uno. Un piè di pagina impostato su un tipo di evento sostituisce quello predefinito qui sopra.
admin-save-guest-footer = Salva il piè di pagina

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Copia
admin-copied = Copiato
admin-sections = Sezioni di amministrazione
admin-tab-overview = Panoramica
admin-tab-users = Utenti
admin-tab-access = Accesso e sicurezza
admin-tab-notifications = Email e SMS
admin-tab-meetings = Link delle riunioni
admin-tab-resources = Risorse
admin-tab-branding = Aspetto
admin-tab-system = Sistema
admin-att-title = Richiede attenzione
admin-mast-users = { $count ->
    [one] { $count } utente
   *[other] { $count } utenti
}
admin-mast-bookings = { $count ->
    [one] { $count } prenotazione
   *[other] { $count } prenotazioni
}
admin-mast-attention = { $count ->
    [one] { $count } punto richiede attenzione.
   *[other] { $count } punti richiedono attenzione.
}
admin-mast-clear = Niente richiede attenzione.
admin-sev-failing = In errore
admin-sev-missing = Mancante
admin-sev-off = Spento
admin-sev-exposed = Esposto
admin-sev-expiring = In scadenza
admin-sev-stale = In ritardo
admin-fig-title = Cifre chiave
admin-chart-week-short = Sett. { $week }
admin-chart-now = ora
admin-chart-ended-key = Annullate o rifiutate, contate sotto ogni settimana
admin-pct = { $value }%
admin-att-review = Controlla
admin-att-smtp-error = La configurazione SMTP dall'ambiente non è valida: nessuna email viene inviata.
admin-att-smtp-missing = L'email non è configurata: ospiti e organizzatori non ricevono conferme, promemoria né cancellazioni.
admin-att-smtp-disabled = L'invio delle email è disattivato.
admin-att-sources-failing = Origini di calendario che non si sincronizzano
admin-att-writeback = Prenotazioni future assenti dal calendario dell'organizzatore
admin-att-sms-captcha = Gli SMS sono configurati senza captcha: il modulo pubblico di prenotazione può essere usato per inviare messaggi a pagamento.
admin-att-resources-failing = Feed delle risorse che non si sincronizzano
admin-att-pending-expiring = Richieste in attesa che scadono entro 24 ore
admin-att-sources-stale = Origini di calendario non sincronizzate da oltre 24 ore
admin-att-base-url = L'URL di base pubblico non è impostato: i link nelle email e i reindirizzamenti dell'accesso unico potrebbero non funzionare.
admin-kpi-bookings = Prenotazioni, ultimi 30 giorni
admin-kpi-prev = 30 giorni precedenti: { $count }
admin-kpi-upcoming = Riunioni in programma
admin-kpi-upcoming-week = Prossimi 7 giorni: { $count }
admin-kpi-pending = Richieste in attesa
admin-kpi-pending-expiring = Scadono entro 24 ore: { $count }
admin-kpi-pending-none = Nulla in attesa di approvazione
admin-kpi-pending-ok = Nessuna scade entro 24 ore
admin-kpi-active = Utenti attivi
admin-kpi-active-sub = Accesso negli ultimi 30 giorni, su tutti gli account attivi
admin-chart-weekly = Prenotazioni per settimana
admin-chart-weekly-help = Prenotazioni effettuate ogni settimana nelle ultime 12 settimane, secondo il loro stato attuale.
admin-series-confirmed = Confermate
admin-series-pending = In attesa
admin-series-ended = Annullate o rifiutate
admin-chart-bar-label = Settimana del { $week }: { $confirmed } confermate, { $pending } in attesa, { $ended } annullate o rifiutate
admin-chart-table = Mostra come tabella
admin-chart-week = Settimana del
admin-chart-total = Totale
admin-chart-empty = Nessuna prenotazione nelle ultime 12 settimane.
admin-status-title = Prenotazioni per stato
admin-status-empty = Ancora nessuna prenotazione.
admin-st-cancelled = Annullate
admin-st-declined = Rifiutate
admin-svc-title = Servizi
admin-svc-email = Email (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Accesso unico (OIDC)
admin-svc-google = Google Calendar
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Registrazione autonoma
admin-svc-jitsi = Link delle riunioni Jitsi
admin-svc-webhook = Webhook delle riunioni
admin-svc-base-url = URL di base pubblico
admin-state-error = errore
admin-top-event-types = Tipi di evento più prenotati
admin-top-hosts = Organizzatori più richiesti
admin-top-help = Prenotazioni confermate effettuate negli ultimi 90 giorni.
admin-top-empty = Nessuna prenotazione confermata negli ultimi 90 giorni.
admin-top-team = team
admin-health-title = Stato dei calendari
admin-health-help = Stato di sincronizzazione di ogni origine di calendario e prenotazioni che non è stato possibile scrivere nel calendario di un organizzatore.
admin-health-healthy = Funzionanti
admin-health-failing = In errore
admin-health-stale = Non sincronizzate da 24 h
admin-health-disabled = Disattivate
admin-health-writeback-count = Scritture non riuscite
admin-health-no-sources = Nessuna origine di calendario è ancora collegata.
admin-health-failing-title = Origini che non si sincronizzano
admin-health-col-source = Origine
admin-health-col-owner = Proprietario
admin-health-col-error = Ultimo errore
admin-health-col-since = In errore da
admin-health-attempts = Tentativi falliti: { $count }
admin-health-owner-hint = La disponibilità continua a essere calcolata dall'ultima sincronizzazione riuscita. Il proprietario vede l'errore nella sua pagina delle origini di calendario e riceve un'email se persiste.
admin-health-writeback-title = Prenotazioni assenti dal calendario dell'organizzatore
admin-health-col-booking = Prenotazione
admin-health-col-host = Organizzatore
admin-health-col-retry = Nuovo tentativo
admin-health-retrying = nuovo tentativo previsto
admin-health-retry-exhausted = tentativi esauriti
admin-health-resources-title = Feed delle risorse che non si sincronizzano
admin-inv-title = Inventario
admin-inv-users = Account utente
admin-inv-users-sub = Amministratori: { $admins }, disattivati: { $disabled }
admin-inv-signin-sub = Password: { $local }, SSO: { $sso }
admin-inv-new-users = Nuovi account, 30 giorni
admin-inv-mfa-sub = Account locali con due fattori attivo
admin-inv-teams = Team
admin-inv-groups-sub = Gruppi OIDC: { $count }
admin-inv-event-types = Tipi di evento
admin-inv-event-types-sub = Attivi: { $enabled }, di team: { $team }
admin-inv-bookings = Prenotazioni
admin-inv-bookings-sub = Confermate: { $count }
admin-inv-sources = Origini di calendario
admin-inv-sources-sub = Attive: { $count }
admin-inv-resources-failing = Feed in errore: { $count }
admin-inv-sms = SMS, ultimi 30 giorni
admin-inv-sms-today = oggi: { $count }
admin-users-filter-label = Filtra gli utenti
admin-filter-all = Tutti
admin-filter-admins = Amministratori
admin-filter-disabled = Disattivati
admin-filter-never = Mai entrati
admin-provider-local = Password
admin-provider-oidc = SSO
admin-col-user = Utente
admin-col-role = Ruolo
admin-col-signin = Accesso
admin-col-last = Ultimo accesso
admin-col-created = Iscritto
admin-col-actions = Azioni
admin-user-actions = Azioni per { $name }
admin-role-user = membro
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Elimina definitivamente
admin-users-shown = %1 di %2 utenti

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = Eliminare definitivamente l'utente { $email }?{"\u000A"}{"\u000A"}Verranno rimossi il suo account, il suo profilo di pianificazione, le sue origini calendario, i suoi tipi di evento e tutti i dati di sua esclusiva proprietà. Le prenotazioni passate verranno eliminate insieme ai suoi tipi di evento.{"\u000A"}{"\u000A"}Per gli utenti OIDC/SSO: se la registrazione automatica è attiva, questa persona verrà ricreata al prossimo accesso.{"\u000A"}{"\u000A"}L'operazione non può essere annullata.
admin-system-settings-help = URL pubblico e impostazioni di sicurezza di rete. Si possono definire anche con le variabili d'ambiente <code>CALRS_BASE_URL</code> e <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. Quando una variabile d'ambiente è impostata, <strong>ha la precedenza</strong> sul valore qui sotto.
admin-set-by-env = impostato dall'ambiente ({ $var }), ha la precedenza sul valore salvato
admin-google-help = Per attivare l'integrazione con Google Calendar, crea delle credenziali OAuth2 nella <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. Attiva la <strong>CalDAV API</strong> (lettura degli orari occupati e scrittura delle prenotazioni) e la <strong>Google Calendar API</strong> (link Google Meet), poi aggiungi { $redirect_uri } come URI di reindirizzamento autorizzato.
admin-room-pattern-help = Segnaposto disponibili: <code>{"{"}username{"}"}</code> (organizzatore), <code>{"{"}event{"}"}</code> (identificativo del tipo di evento), <code>{"{"}date{"}"}</code> (AAAAMMGG), <code>{"{"}random{"}"}</code> (8 caratteri). Predefinito: { $default }.
admin-room-pattern-warning = Senza <code>{"{"}random{"}"}</code> il nome della stanza è prevedibile: due ospiti che prenotano lo stesso tipo di evento nello stesso giorno finiscono nella stessa stanza e possono vedere l'incontro dell'altro. Le stanze fisse sono ammesse (per esempio una stanza personale per ogni organizzatore), ma attivale solo se sei consapevole del compromesso.
admin-meeting-webhook-help = Quando il luogo di un tipo di evento è «Webhook (fornitore personalizzato)», al momento della conferma calrs invia i dati della prenotazione in POST a questo URL e si aspetta in risposta un corpo JSON <code>{"{"}"url": "https://..."{"}"}</code>.
admin-auth-hmac-help = Con HMAC, calrs invia <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> calcolato sul corpo grezzo della richiesta.
admin-tls-none-warning = Scegli <strong>Nessuna</strong> solo per un relay su questa macchina che non offre STARTTLS, o il cui certificato è autofirmato. La posta, e le eventuali credenziali, viaggeranno in chiaro.
admin-smtp-env-error-help = Correggi le variabili d'ambiente <code>CALRS_SMTP_*</code>, oppure rimuovile per gestire l'SMTP dal database qui.
admin-smtp-env-managed = Gestito tramite <strong>variabili d'ambiente</strong> (hanno la precedenza sul database). Modifica le variabili <code>CALRS_SMTP_*</code>, oppure rimuovile per gestire l'SMTP da qui.
admin-smtp-env-help = In alternativa puoi configurarlo con variabili d'ambiente (che hanno la precedenza su questo): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> o <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Solo <code>CALRS_SMTP_HOST</code> e <code>CALRS_SMTP_FROM_EMAIL</code> sono obbligatorie; ometti nome utente e password per instradare tramite un MTA locale senza autenticazione.
admin-sms-env-error-help = Correggi le variabili d'ambiente <code>CALRS_SMS_*</code>, oppure rimuovile per gestire gli SMS dal database qui.
admin-sms-env-managed = Gestito tramite <strong>variabili d'ambiente</strong> (hanno la precedenza sul database). Modifica le variabili <code>CALRS_SMS_*</code>, oppure rimuovile per gestire gli SMS da qui.
admin-sms-env-help = In alternativa puoi configurarlo con variabili d'ambiente (che hanno la precedenza su questo): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>La modalità di prova Twilio è attiva</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Gli ospiti ricevono il modello predefinito di Twilio <code>sms_appointment_reminders</code> invece del messaggio vero, e vengono raggiunti solo i numeri verificati nella tua console Twilio. È un ausilio per provare con account di prova. Rimuovi la variabile prima di accettare prenotazioni.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Scegli il protocollo parlato dal tuo server. EWS è pensato per Exchange 2019/2016/2013 installato in sede.

admin-sms-going-live = <strong>Prima di andare in produzione:</strong> limita i paesi di destinazione nel tuo gateway (in Twilio si chiama Geo Permissions), tieni l'account prepagato senza ricarica automatica, e lascia il captcha attivo. Insieme, queste tre misure limitano quanto può costarti un tentativo di SMS pumping.

troubleshoot-heading = Diagnostica della disponibilità

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = Nome e identificativo sono obbligatori.
form-error-team-name-length = Il nome non può superare i 255 caratteri.
form-error-team-description-length = La descrizione non può superare i 5000 caratteri.
form-error-slug-charset = L'identificativo può contenere solo lettere minuscole, cifre e trattini.
form-error-slug-reserved = Questo identificativo è riservato. Per favore, scegline un altro.
form-error-team-slug-taken = Esiste già un team con questo identificativo.
form-error-title-required = Serve un titolo per generare l'identificativo.
form-error-event-type-slug-taken = Esiste già un tipo di evento con questo identificativo.
form-error-event-type-slug-taken-team = In questo team esiste già un tipo di evento con questo identificativo.
form-error-event-type-title-required = Il titolo è obbligatorio.
form-error-event-type-title-length = Il titolo può avere al massimo 255 caratteri.
form-error-event-type-duration = La durata deve essere un numero intero di minuti, da 1 a 1440 (24 ore).
form-error-event-type-number = Margini, preavviso minimo, promemoria e ospiti aggiuntivi devono essere numeri interi, 0 o più.
form-error-event-type-horizon = L'orizzonte di prenotazione deve essere un numero intero di giorni, 0 o più. Lascialo vuoto per non porre limiti.
form-error-location-required = I dettagli del luogo sono obbligatori (per esempio un link a una videochiamata, un numero di telefono o un indirizzo).
form-error-bookable-range-order = La data di fine deve essere uguale o successiva alla data di inizio.
form-error-bookable-range-invalid = Inserisci le date nel formato AAAA-MM-GG.
form-error-not-team-admin = Non sei amministratore di questo team.
form-error-no-account = Nessun profilo di pianificazione trovato. Per favore, rivolgiti all'amministrazione.
form-error-all-fields-required = Tutti i campi sono obbligatori.
form-error-encryption = Errore di cifratura.
form-error-connection-failed = Connessione non riuscita: { $error }. Controlla URL e credenziali, oppure seleziona «Salta la prova di connessione» per salvare comunque.

# Settings page flash (src/web/mod.rs)

settings-saved = Impostazioni salvate.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = Il nome deve essere lungo tra 1 e 255 caratteri.
settings-error-username-length = Il nome utente deve essere lungo almeno 2 caratteri.
settings-error-username-taken = Questo nome utente è già in uso.
settings-error-booking-email = Per favore, inserisci un indirizzo e-mail valido per le prenotazioni.
settings-error-save-failed = Non è stato possibile salvare le impostazioni.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = Team non trovato, oppure non ne sei amministratore.
error-team-not-found = Team non trovato.
error-event-type-not-found = Tipo di evento non trovato.
error-decrypt-failed = Non è stato possibile decifrare le credenziali salvate.
error-source-not-found = Origine non trovata.
error-source-no-password = Per questa origine non è salvata alcuna password.
error-oauth-invalid-state = Parametro di stato non valido. Per favore, riprova.
error-oauth-no-code = Nessun codice di autorizzazione ricevuto.
error-oauth-not-configured = Google OAuth2 non è configurato.
error-no-scheduling-account = Nessun profilo di pianificazione trovato.
error-private-event-type-not-found = Tipo di evento privato non trovato.
error-access-denied = Accesso negato.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = Questo slot non è più disponibile.
error-slot-too-soon = Questo slot non è più disponibile (troppo a ridosso).
error-slot-beyond-horizon = Questo slot è oltre la finestra di prenotazione.
error-slot-not-yet-bookable = Questo orario non è ancora prenotabile.
error-invite-required = Questo tipo di evento richiede un link di invito.
error-invite-invalid = Link di invito non valido.
error-invite-expired = Questo link di invito è scaduto.
error-invite-used = Questo link di invito è già stato usato.
error-invalid-date = Data non valida.
error-invalid-time = Ora non valida.
error-invalid-date-format = Formato della data non valido.
error-invalid-time-format = Formato dell'ora non valido.
error-too-many-bookings = Troppi tentativi di prenotazione. Per favore, riprova tra qualche minuto.
error-too-many-requests = Troppe richieste. Per favore, riprova più tardi.
error-no-members-available = Nessun membro del team è disponibile per questo slot.
error-dynamic-group-public-only = I link di gruppo dinamici sono disponibili solo per i tipi di evento pubblici.
error-user-not-found = Utente non trovato.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Verifica captcha non riuscita
bae-title-invalid-booking = Dati della prenotazione non validi
bae-title-unavailable = Non disponibile al momento
bae-title-cannot-approve = Impossibile approvare questa prenotazione
bae-title-invalid-link = Link non valido
bae-title-invalid-or-expired = Link non valido o scaduto
bae-title-booking-not-found = Prenotazione non trovata
bae-title-already-approved = Già approvata
bae-title-already-declined = Già rifiutata
bae-title-already-cancelled = Già annullata
bae-title-booking-cancelled = Prenotazione annullata
bae-title-booking-declined = Prenotazione rifiutata

# Booking action error page: bodies

bae-body-go-back = Per favore, torna indietro e riprova.
bae-body-unavailable = L'organizzatore non accetta altre prenotazioni per questa data. Per favore, scegli un'altra data o riprova più tardi.
bae-body-resource-gone = Una risorsa necessaria non è più disponibile a quest'ora. Chiedi all'ospite di scegliere un altro slot.
bae-body-no-claim-token = Nessun token fornito.
bae-body-claim-invalid = Questo link non è più valido.
bae-body-booking-gone = Questa prenotazione non esiste più.
bae-body-decline-link-invalid = Questo link di rifiuto non è valido, è scaduto, oppure la prenotazione è già stata elaborata.
bae-body-cancel-link-invalid = Questo link di annullamento non è valido, è scaduto, oppure la prenotazione è già stata annullata.
bae-body-cancel-link-invalid-short = Questo link di annullamento non è valido o è scaduto.
bae-body-reschedule-link-invalid = Questo link di spostamento non è valido, è scaduto, oppure la prenotazione è già stata elaborata.
bae-body-approval-link-invalid = Questo link di approvazione non è valido o è scaduto.
bae-body-already-approved = Questa prenotazione è già stata approvata.
bae-body-already-declined = Questa prenotazione è già stata rifiutata.
bae-body-already-cancelled = Questa prenotazione è già stata annullata.
bae-body-was-cancelled = Questa prenotazione è stata annullata.
bae-body-declined-by-host = Questa prenotazione è stata rifiutata dall'organizzatore.

# Booking form validation (src/web/mod.rs)

validate-name-length = Il nome deve essere lungo tra 1 e 255 caratteri.
validate-email-length = L'e-mail deve essere lunga tra 1 e 255 caratteri.
validate-email-invalid = Per favore, inserisci un indirizzo e-mail valido.
validate-notes-length = Le note non possono superare i 5000 caratteri.
validate-date-too-far = Non è possibile prenotare con più di un anno di anticipo.
validate-guest-footer-too-long = Il piè di pagina dell'e-mail non può superare i 500 caratteri.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = Questo tipo di evento non ammette ospiti aggiuntivi.
guests-too-many =
    { $max ->
        [one] Puoi aggiungere al massimo un ospite aggiuntivo.
       *[other] Puoi aggiungere al massimo { $max } ospiti aggiuntivi.
    }
guests-invalid-email = E-mail dell'ospite aggiuntivo non valida: { $email }
dynamic-group-min-usernames = I link di gruppo dinamico richiedono almeno due nomi utente.
dynamic-group-user-not-found = Utente «{ $username }» non trovato.
dynamic-group-user-opted-out = L'utente «{ $username }» non ha attivato i link di gruppo dinamico.

error-slot-unavailable-member = Questo slot non è più disponibile ({ $username } ha un conflitto).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Richiesta scaduta: { $event }, { $date } alle { $time } ({ $tz }). Nessuna risposta, scegli un altro orario.
email-pending-expired-status = Richiesta scaduta
email-pending-expired-headline = La tua richiesta di prenotazione è scaduta: l'organizzatore non ha risposto in tempo. Scegli un altro orario.
email-pending-expired-action = Scegli un altro orario
bae-body-host-busy = L'organizzatore (o un membro necessario del team) non è più libero a quest'ora. Chiedi all'ospite di scegliere un altro slot.
bae-body-host-not-synced = Il calendario Microsoft di un organizzatore non ha ancora completato la prima sincronizzazione, quindi calrs non può sapere se quest'ora è libera. Riprova tra un minuto o controlla l'errore di sincronizzazione della fonte in Fonti di calendario.
bookings-error-generic = Qualcosa è andato storto.
bookings-error-no-bookable-dates = Questo tipo di evento non ha più date prenotabili, quindi l'ospite non potrebbe scegliere un nuovo orario. Estendi prima il suo periodo di prenotazione.
bookings-error-reschedule-pending = All'ospite è già stato chiesto di scegliere un nuovo orario e non ha ancora risposto.
bookings-error-reschedule-resend-too-soon = La richiesta è stata inviata all'ospite meno di un'ora fa. Riprova più tardi.
bookings-resend-reschedule = Invia di nuovo la richiesta
bookings-resend-reschedule-hint = Invia di nuovo all'ospite lo stesso link (al massimo una volta all'ora)
troubleshoot-detail-pending-request = { $title } (richiesta in attesa)
troubleshoot-detail-claimed-booking = { $title } (prenotazione presa in carico)
troubleshoot-detail-unsupported-recurrence = { $calendar } (regola di ripetizione che calrs non sa leggere, considerata occupata dal suo inizio)
etf-pending-blocks-slot = Le richieste in attesa bloccano lo slot
etf-pending-blocks-slot-help = Finché una richiesta attende la tua risposta, nessun altro può prenotare quell'orario, né in questo né negli altri tuoi tipi di evento.
etf-pending-expiry = Scadenza delle richieste
etf-pending-expiry-help = Una richiesta a cui non hai risposto entro quel momento viene rifiutata automaticamente e all'ospite viene chiesto di scegliere un altro orario. Scade prima se la riunione è troppo vicina perché qualcun altro possa ancora prenotare lo slot. A metà tempo ricevi un promemoria.
etf-pending-expiry-never = Mai

etf-pending-expiry-hours =
    { $hours ->
        [one] Dopo { $hours } ora
       *[other] Dopo { $hours } ore
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Inviato da
email-sender-via = { $host } tramite { $instance }
email-date-at-time = { $date } alle { $time }
email-detail-phone = Telefono:
email-detail-expires = Scade:
email-detail-new-date = Nuova data:
email-detail-new-time = Nuovo orario:
email-detail-previous = Precedente:
email-detail-requested = Richiesto:
email-detail-originally = Originariamente:
email-detail-organizer = Organizzatore:
email-detail-booked-by = Prenotato da:
email-detail-invited-by = Invitato da:
email-detail-message = Messaggio:
email-action-approve = Approva
email-action-decline = Rifiuta
email-action-pick-new-time = Scegli un nuovo orario
email-host-approve-line = Approva: { $url }
email-host-decline-line = Rifiuta: { $url }
email-host-approval-dashboard = Accedi alla tua dashboard per confermare o rifiutare questa prenotazione.
email-host-new-subject = Nuova prenotazione: { $event }, { $guest } ({ $date })
email-host-new-heading = Nuova prenotazione!
email-host-new-message = { $guest } ha prenotato un appuntamento con te.
email-host-confirmed-subject = Confermata: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Prenotazione confermata
email-host-confirmed-message = Hai approvato la prenotazione con { $guest }.
email-host-confirmed-footer = L'evento è stato aggiunto al tuo calendario.
email-host-sync-failure-subject = Azione necessaria: calendario non aggiornato per { $event } ({ $date })
email-host-sync-failure-heading = Il tuo calendario non è stato aggiornato
email-host-sync-failure-intro = Questa prenotazione è stata spostata, ma calrs non è riuscito ad aggiornare l'evento nel tuo Google Calendar. L'ospite ha il nuovo orario; il tuo calendario mostra ancora quello vecchio.
email-host-sync-failure-action = Apri l'evento in Google Calendar e spostalo all'orario indicato sopra. Sposta l'evento esistente invece di ricrearlo, altrimenti il link Google Meet che l'ospite ha già smetterà di funzionare.
email-writeback-failure-subject = Azione richiesta: { $event } ({ $date }) non è nel tuo calendario
email-writeback-failure-heading = Manca una prenotazione nel tuo calendario
email-writeback-failure-intro = calrs non è riuscito ad aggiungere questa prenotazione al tuo calendario, nemmeno dopo diversi tentativi. La prenotazione è confermata e l'ospite ha ricevuto l'invito.
email-writeback-failure-action = Aggiungi tu l'evento al calendario per non perderlo e controlla l'origine del calendario in calrs. calrs continua a riprovare per qualche altra ora; non riceverai più questa email per questa prenotazione.
email-detail-error = Errore:
email-source-failure-subject = Azione richiesta: l'origine del calendario «{ $source }» non si sincronizza
email-source-failure-heading = Un'origine del calendario non si sincronizza più
email-source-failure-intro = calrs non riesce a sincronizzare questa origine del calendario da più di un'ora. Le tue pagine di prenotazione continuano a proporre orari, ma si basano sull'ultima sincronizzazione riuscita: gli eventi aggiunti o spostati da allora non vengono considerati.
email-source-failure-action = Controlla l'origine nella pagina Origini calendario: di solito la causa è una password scaduta o un accesso revocato. Riceverai notizie su questa origine solo se torna a funzionare e poi si guasta di nuovo.
email-detail-source = Origine calendario:
email-detail-failing-since = In errore da:
email-host-reminder-subject = Promemoria: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Prenotazione in arrivo
email-host-reminder-message = Promemoria: hai a breve una prenotazione con { $guest }.
email-host-cancel-subject = Annullata: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = Hai annullato questa prenotazione.
email-host-cancel-message-by-guest = { $guest } ha annullato la sua prenotazione.
email-host-approval-subject = Azione richiesta: { $event }, { $guest } ({ $date })
email-host-approval-heading = Azione richiesta
email-host-approval-message = { $guest } vuole prenotare un appuntamento con te.
email-host-approval-reminder-subject = Promemoria: { $guest } attende la tua risposta ({ $event }, { $date })
email-host-approval-reminder-heading = Promemoria: azione richiesta
email-host-approval-reminder-message = { $guest } attende ancora la tua risposta. Se non rispondi, la richiesta verrà rifiutata automaticamente il { $deadline }.
email-host-approval-footer = Puoi gestirla anche dalla tua dashboard.
email-host-expired-subject = Scaduta: { $event } con { $guest } ({ $date })
email-host-expired-heading = Richiesta di prenotazione scaduta
email-host-expired-message = Nessuno ha risposto alla richiesta di { $guest } entro la scadenza, quindi è stata rifiutata automaticamente e all'ospite è stato chiesto di scegliere un altro orario.
email-host-expired-footer = Puoi cambiare quanto attendono le richieste nelle impostazioni del tipo di evento.
email-host-reschedule-request-subject = Richiesta di riprogrammazione: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } vuole riprogrammare la sua prenotazione.
email-watcher-claim-subject = Da prendere in carico: { $event }, { $guest } ({ $date })
email-watcher-claim-message = Una nuova prenotazione può essere presa in carico. Clicca qui sotto per unirti come partecipante.
email-watcher-claim-link = Prendi in carico questa prenotazione: { $url }
email-watcher-claim-footer = Puoi prenderla in carico anche dalla tua dashboard.
email-claim-confirmed-subject = Prenotazione presa in carico: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = Sarai aggiunto come partecipante a questa riunione.
email-attendee-greeting = Ciao,
email-attendee-message = Sei stato aggiunto come partecipante a una prenotazione.
email-attendee-rescheduled-message = Una prenotazione a cui partecipi è stata spostata a un nuovo orario.
email-attendee-cancelled-message = Una prenotazione a cui partecipi è stata annullata.
email-attendee-cancelled-subject = Annullata: { $event }
email-original-booking-cancelled = Anche la tua prenotazione originale è annullata.
email-pick-new-time-subject = Riprogrammazione: { $event }, scegli un nuovo orario
email-pick-new-time-message = { $host } deve riprogrammare la tua prenotazione. Scegli un nuovo orario.
email-pick-new-time-link = Scegli un nuovo orario: { $url }
email-rescheduled-message = La tua prenotazione è stata riprogrammata da { $host }.
email-reschedule-approved-message = { $host } ha confermato il nuovo orario della tua prenotazione.
email-rescheduled-ics-attached-plain = In allegato trovi un invito al calendario aggiornato.
email-rescheduled-ics-attached-html = In allegato a questa e-mail trovi un invito al calendario aggiornato.
email-need-to-reschedule = Devi riprogrammare? { $url }
email-invite-subject = { $host } ti ha invitato a prenotare: { $event }
email-invite-message = { $host } ti ha invitato a prenotare: { $event }
email-invite-link = Clicca sul link qui sotto per scegliere un orario:
email-invite-action = Scegli un orario
email-cancel-reason-calendar-deleted = L'evento è stato eliminato dal calendario dell'organizzatore.

# Embed snippet generator (templates/embed.html)
embed-page-title = Incorpora — { $title }
embed-heading = Incorpora: { $title }
embed-subtitle = Genera uno snippet per incorporare questo tipo di evento nel tuo sito web.
embed-warn-internal = Attenzione: questo tipo di evento è <strong>interno</strong>. I visitatori della pagina incorporata avranno bisogno di un link di invito valido per prenotare, e lo snippet generato non lo contiene. Valuta di renderlo pubblico per incorporarlo direttamente.
embed-warn-private = Attenzione: questo tipo di evento è <strong>privato</strong>. I visitatori della pagina incorporata avranno bisogno di un link di invito valido per prenotare, e lo snippet generato non lo contiene. Valuta di renderlo pubblico per incorporarlo direttamente.
embed-warn-private-team = Attenzione: questo team è <strong>privato</strong>. I visitatori della pagina incorporata non possono prenotare senza il link di invito del team, e lo snippet generato non lo contiene. Valuta di rendere pubblico il team per incorporarlo direttamente.
embed-need-username = Devi impostare un <strong>nome utente</strong> prima di poter incorporare questo tipo di evento: il link di incorporamento è { $path }. { $link } e poi torna qui.
embed-need-username-link = Imposta un nome utente nelle impostazioni
embed-username-placeholder = nome-utente
embed-tab-inline = In linea
embed-tab-floating = Pulsante flottante
embed-tab-element = Clic su un elemento
embed-layout = Layout
embed-theme = Tema
embed-theme-auto = Automatico (come il visitatore)
embed-brand-color = Colore del brand
embed-use-org-color = Usa il colore dell'organizzazione
embed-fix-time-format = Formato orario fisso (nasconde il selettore 12h/24h)
embed-fixed-tz = Mostra gli orari nel fuso orario dell'evento (nasconde il selettore del fuso orario)
embed-fixed-tz-hint = Ideale per appuntamenti di persona. I visitatori vedono l'ora locale dell'evento, con il fuso orario indicato.
embed-button-text = Testo del pulsante
embed-button-default = Prenota un incontro
embed-button-position = Posizione del pulsante
embed-pos-bottom-right = In basso a destra
embed-pos-bottom-left = In basso a sinistra
embed-pos-top-right = In alto a destra
embed-pos-top-left = In alto a sinistra
embed-button-colors = Colori del pulsante
embed-button-fg-placeholder = testo
embed-button-colors-hint = Sfondo / testo
embed-show-icon = Mostra l'icona del calendario
embed-element-help = Inserisci lo snippet una sola volta nel tuo sito, poi aggiungi gli attributi data indicati a qualsiasi elemento cliccabile (pulsante, link, div) che deve aprire la finestra di prenotazione.
embed-snippet = Snippet
embed-loading = Caricamento…
embed-preview = Anteprima dal vivo
embed-preview-back = torna all'anteprima
embed-preview-floating-hint = Fai clic sul pulsante per simulare la finestra di prenotazione
embed-preview-element-hint = Attivatori dimostrativi: nel tuo sito, aggiungi gli attributi data dello snippet a qualsiasi elemento. Fai clic su uno dei due per provare la finestra:
embed-preview-text-link = oppure fai clic su questo link testuale
embed-snippet-attr-comment = Aggiungi questi attributi a qualsiasi elemento cliccabile della tua pagina:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date } alle { $start } – { $end }
base-impersonating = Stai impersonando { $name }
slots-rescheduling-banner = Riprogrammazione: { $title } (attualmente { $date } alle { $time })
slots-invite-required-title = Per prenotare serve un link di invito
team-settings-slug-url = Usato nell'URL del team: { $url }
team-event-type-no-teams = Non esiste ancora nessun team.
team-event-type-not-team-admin = Non sei amministratore di nessun team.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = L'integrazione con Google Calendar non è configurata. Chiedi al tuo amministratore di impostare le credenziali OAuth2 di Google nel pannello di amministrazione.
google-error-no-base-url = L'URL di base pubblico non è configurato. Impostalo tramite la variabile d'ambiente CALRS_BASE_URL o nel pannello di amministrazione, in Impostazioni di sistema, prima di usare i flussi OAuth2.
google-error-authorization = Autorizzazione Google non riuscita: { $error }
google-error-token-exchange = Scambio del token non riuscito: { $error }
google-error-account-email = Impossibile recuperare l'e-mail dell'account Google: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = URL del feed non valido: { $error }
admin-resource-feed-check-failed = Verifica del feed non riuscita: { $error }
admin-resource-caldav-invalid = URL CalDAV non valido: { $error }
admin-resource-credentials-failed = Impossibile salvare le credenziali: { $error }
admin-resource-added = Risorsa «{ $name }» aggiunta. Eventi in cache: { $count }.
admin-resource-updated = Risorsa aggiornata. Eventi in cache: { $count }.
admin-resource-deleted = Risorsa eliminata.
admin-resource-not-found = Risorsa non trovata.
admin-resource-synced = Feed sincronizzato. Eventi in cache: { $count }.
admin-resource-sync-error = Sincronizzazione non riuscita: { $error }
admin-resource-no-caldav-url = Nessun URL CalDAV configurato e non è stato possibile ricavarne uno dall'URL del feed.
admin-resource-no-write-credentials = Nessuna credenziale di scrittura disponibile (nessun account di servizio, e nessun membro che ha dato il consenso ha una sorgente di calendario corrispondente).
admin-resource-write-passed = Test di scrittura riuscito con { $user } (creato: { $created }, ripulito: { $cleaned }).
admin-resource-write-verified = verificato
admin-resource-write-unverified = non verificato
admin-resource-write-check-calendar = controlla il calendario della risorsa
admin-resource-write-failed = Test di scrittura non riuscito. Ultimo errore: { $error }
admin-base-url-invalid = L'URL di base deve essere un URL http(s) assoluto, ad es. https://cal.example.com
admin-company-link-invalid = Il link aziendale deve iniziare con http:// o https://
admin-smtp-host-required = L'host SMTP è obbligatorio.
admin-smtp-from-invalid = Inserisci un indirizzo e-mail mittente valido.
admin-smtp-port-invalid = La porta SMTP deve essere un numero tra 1 e 65535.
admin-smtp-tls-invalid = La modalità TLS deve essere «starttls», «tls» o «none».
admin-smtp-password-required = È necessaria una password quando si configura SMTP per la prima volta.
admin-sms-switch-needs-secret = Per cambiare gateway SMS devi inserire la credenziale di quel gateway.
admin-sms-settings-invalid = Impostazioni SMS: { $error }.
admin-sms-sender-format = Un mittente SMS numerico deve essere in formato internazionale, ad es. +393123456789.
admin-sms-not-configured = Gli SMS non sono configurati.
admin-sms-load-failed = Impossibile caricare la configurazione SMS.
admin-sms-check-accepted = Credenziali accettate dal gateway.
admin-sms-bad-number = Questo numero di telefono non è utilizzabile.
admin-sms-test-body = Messaggio di prova di calrs. Il tuo gateway SMS funziona.
admin-sms-test-accepted = Messaggio di prova accettato dal gateway.
admin-sms-test-over-cap = Il limite giornaliero di SMS è stato raggiunto, quindi il messaggio di prova non è stato inviato. I messaggi di prova contano nel limite giornaliero come tutti gli altri.
admin-sms-test-ledger-failed = Non è stato possibile registrare l'utilizzo degli SMS, quindi il messaggio di prova non è stato inviato.

## Local multi-factor authentication

mfa-title = Autenticazione a due fattori
mfa-invalid = Verifica non riuscita. Controlla la password o il codice. Ogni codice può essere usato una sola volta; attendine uno nuovo se necessario. Dopo troppi tentativi, attendi 15 minuti. Se la configurazione è scaduta, ricomincia.
mfa-restart = Torna all’accesso
mfa-manage = Gestisci l’autenticazione a due fattori
mfa-recovery-help = Conserva questi codici di recupero in un luogo sicuro. Vengono mostrati una sola volta. Ogni codice sostituisce un codice dell’app per un solo utilizzo. I nuovi codici sostituiscono tutti quelli precedenti.
mfa-continue = Continua alla dashboard
mfa-continue-consent = Continua alla pagina di approvazione
mfa-enabled = L’autenticazione a due fattori è attiva.
mfa-disabled = L’autenticazione a due fattori è disattivata.
mfa-required-help = Il tuo amministratore richiede l’autenticazione a due fattori per gli account locali. Non puoi disattivarla.
mfa-code = Codice dell’app o codice di recupero
mfa-regenerate = Genera nuovi codici di recupero
mfa-disable = Disattiva l’autenticazione a due fattori
mfa-enable = Configura l’autenticazione a due fattori
mfa-changes-help = Le modifiche richiedono la tua password. La disattivazione o la sostituzione dei codici richiede anche un codice e disconnette le altre sessioni.
mfa-back = Torna alle impostazioni
mfa-setup-help = Scansiona questo codice QR con la tua app di autenticazione oppure inserisci manualmente la chiave qui sotto. Inserisci un codice a sei cifre per terminare. La configurazione scade dopo 10 minuti.
mfa-qr-alt = Codice QR per configurare l’app
mfa-login-help = Inserisci un codice della tua app di autenticazione o uno dei codici di recupero salvati. Questo accesso scade dopo 10 minuti.
mfa-totp-code = Codice a sei cifre dell’app
mfa-verify = Verifica
mfa-policy-help = Questa regola riguarda gli account locali. SSO usa la MFA del fornitore di identità. Gli amministratori locali devono configurare MFA prima di modificare questa regola. Rendere MFA obbligatoria disconnette le sessioni locali senza verifica MFA e richiede la configurazione al prossimo accesso.
mfa-policy = Regola MFA per gli account locali
mfa-optional = Facoltativa
mfa-required = Obbligatoria
mfa-save-policy = Salva regola MFA

# First day of the week (#330)
week-start-label = Primo giorno della settimana
week-start-inherit-site = Usa il valore predefinito del sito
week-start-inherit-owner = Usa il valore predefinito del proprietario

## Booking directory and personal favorites

directory-title = Elenco degli appuntamenti
directory-help = Trova il link di un appuntamento di un collega o di un team. Aggiungi ai preferiti gli appuntamenti che condividi spesso per ritrovarli nella dashboard.
directory-search = Cerca per persona, team o titolo dell’appuntamento
directory-find = Cerca
directory-favorites-only = Solo preferiti
directory-favorites = Appuntamenti preferiti
directory-browse = Sfoglia l’elenco
directory-generate = Genera link di invito
directory-invite-help = Invito monouso, valido per 7 giorni.
directory-add = Aggiungi { $title } ai preferiti
directory-remove = Rimuovi { $title } dai preferiti
directory-added = Aggiunto ai preferiti.
directory-removed = Rimosso dai preferiti.
directory-error = Impossibile completare questa azione. Aggiorna la pagina e riprova.
directory-manual-copy = Copia questo link manualmente:
directory-empty = Nessun appuntamento trovato. Prova un’altra ricerca.
directory-favorites-empty = Nessun preferito trovato. Aggiungi appuntamenti ai preferiti dall’elenco per vederli qui.
directory-with-hosts = Con { $names }

microsoft-calendar-title = Calendario Microsoft 365 / Outlook.com
microsoft-calendar-help = Collega il calendario Microsoft con consenso delegato. Il tuo account Microsoft può essere diverso da quello di accesso a calrs. Per Exchange locale, usa EWS qui sotto.
microsoft-calendar-connect = Collega calendario Microsoft
microsoft-calendar-unconfigured = Un amministratore deve prima configurare l'applicazione Microsoft.
microsoft-admin-help = Registra un'applicazione Web con questo esatto URI di reindirizzamento. Richiedi autorizzazioni delegate Calendars.ReadWrite, User.Read e offline_access, non autorizzazioni applicative. Ogni utente collega il proprio account. Non servono flussi impliciti o client pubblici.
microsoft-tenant-label = Tenant Microsoft
microsoft-tenant-help = common consente volutamente account aziendali, scolastici e personali se la registrazione dell'app supporta entrambe le categorie. Usa organizations per account aziendali/scolastici, consumers per quelli personali, oppure un UUID del tenant / dominio verificato per limitare l'accesso.
microsoft-admin-save = Salva impostazioni Microsoft
microsoft-error-impersonation = Non puoi collegare il calendario Microsoft mentre agisci come un altro utente.
microsoft-error-start = Impossibile avviare l'autorizzazione Microsoft. Controlla la configurazione dell'app, l'URL pubblico HTTPS e che l'origine appartenga al tuo account.
microsoft-error-state = Lo stato di autorizzazione Microsoft non è valido, è scaduto, è già stato usato oppure la sessione è cambiata. Riavvia il collegamento.
microsoft-error-consent = L'autorizzazione Microsoft non è stata completata. Riprova e consenti lettura e scrittura del calendario, accesso al profilo e accesso offline.
microsoft-error-connect = Impossibile collegare il calendario Microsoft. Controlla impostazioni e autorizzazioni. Per ricollegarlo, scegli l'account Microsoft originale; per un altro account, aggiungi una nuova origine.
microsoft-error-sync = Microsoft è collegato, ma la sincronizzazione è fallita. Verifica che l'account abbia un calendario Exchange Online o Outlook.com. Torna alle origini calendario per riprovare o ricollegare l'account.
microsoft-error-selection = Microsoft è collegato, ma non è stato possibile caricare la selezione del calendario. Torna alle origini calendario.
microsoft-error-settings = Le impostazioni Microsoft non sono state salvate. Controlla UUID del client, tenant e accesso al database. Un segreto vuoto conserva quello esistente.
microsoft-error-heading = Calendario Microsoft non collegato
microsoft-error-settings-heading = Impostazioni Microsoft non salvate
microsoft-error-back-admin = Torna al pannello di amministrazione
source-test-microsoft-ok = Connessione al calendario Microsoft riuscita.
source-test-microsoft-failed = Connessione al calendario Microsoft non riuscita. Controlla l'accesso al calendario o ricollegalo.
source-test-microsoft-credentials = Impossibile caricare le credenziali del calendario Microsoft. Ricollega il tuo account.
microsoft-callback-needs-https = Imposta come URL di base pubblico un'origine HTTPS, senza percorso, per vedere l'URL di callback da registrare.
source-form-backend-ews = Microsoft Exchange locale (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Gestita dall'admin
sources-admin-managed-title = Predisposta dall'amministratore
sources-locked-notice = Il tuo amministratore gestisce Exchange in modo centralizzato. L'aggiunta di altre fonti di calendario è disattivata.
sources-locked-by-admin = L'amministratore ha disattivato l'aggiunta di fonti di calendario personali. Il tuo calendario Exchange è gestito in modo centralizzato.
sources-managed-no-edit = Questa fonte di calendario è predisposta dall'amministratore e non può essere modificata.
sources-managed-no-remove = Questa fonte di calendario è predisposta dall'amministratore e non può essere rimossa.
sources-managed-global-disabled = Questa fonte è gestita dall'amministratore, ma Exchange globale è disattivato.
admin-ews-title = Exchange (EWS): impersonificazione globale
admin-ews-help = Configura un unico endpoint di Exchange Web Services e un account di servizio con il ruolo RBAC <code>ApplicationImpersonation</code>. Il calendario di ogni utente viene quindi letto tramite impersonificazione, senza che inserisca credenziali. PowerShell su Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@tuodominio</code>.
admin-ews-endpoint = Endpoint
admin-ews-managed-count = Fonti gestite:
admin-ews-enable = Attiva Exchange globale tramite impersonificazione
admin-ews-url = URL dell'endpoint EWS
admin-ews-username = Nome utente dell'account di servizio
admin-ews-password = Password dell'account di servizio
admin-ews-password-keep = (lascia vuoto per mantenere quella attuale)
admin-ews-password-unchanged = (invariata)
admin-ews-password-placeholder = password dell'account di servizio
admin-ews-domain = Dominio delle caselle
admin-ews-optional = (facoltativo)
admin-ews-domain-help = Compila entrambi quando gli indirizzi noti a calrs (UPN di AD, e-mail OIDC) sono su un dominio diverso da quello delle caselle Exchange. Viene riscritto solo un indirizzo esattamente nel dominio degli utenti, mantenendo la parte locale: <code>alice@example.local</code> → <code>alice@example.com</code>. Gli indirizzi di qualsiasi altro dominio vengono usati così come sono. Lascia entrambi vuoti per usare l'indirizzo calrs di ogni utente così com'è.
admin-ews-auto = Predisponi per tutti gli utenti (esistenti + futuri)
admin-ews-auto-help = Se selezionata, ogni utente attivo con un indirizzo affidabile riceve una fonte Exchange gestita: account creati con calrs user create, account SSO di cui il provider di identità ha verificato l'e-mail e indirizzi confermati qui sotto. Il salvataggio esegue subito l'operazione.
admin-ews-lock = Impedisci agli utenti normali di aggiungere le proprie fonti di calendario
admin-ews-lock-help = Gli amministratori sono esclusi. Le fonti già aggiunte dagli utenti restano finché non le elimini.
admin-ews-disable-note = Finché la funzione è disattivata, le fonti gestite restano ma non vengono sincronizzate, e nessuna prenotazione viene scritta in esse. Riattivandola riprendono.
admin-ews-remove = Rimuovi le fonti gestite e cancella la password dell'account di servizio
admin-ews-remove-confirm = Eliminare tutte le fonti Exchange gestite, con i calendari e gli orari occupati che calrs ne ha memorizzato, e la password salvata dell'account di servizio? Exchange globale viene disattivato. Le prenotazioni già scritte nelle caselle di posta restano lì.
admin-ews-notice-removed = Fonti gestite rimosse: { $count }. La password dell'account di servizio è stata cancellata ed Exchange globale è disattivato. Le prenotazioni già scritte nelle caselle di posta restano lì.
admin-ews-notice-https-required = L'endpoint EWS deve usare https://: la password dell'account di servizio viene inviata a ogni richiesta. Non è stato salvato nulla.
admin-ews-notice-password-cleared = Impostazioni salvate. L'endpoint o l'account di servizio è cambiato, quindi la password salvata è stata cancellata: va inserita di nuovo perché Exchange globale funzioni.
admin-ews-notice-source-removed = Fonte gestita rimossa, con i calendari e gli orari occupati memorizzati.
admin-ews-row-remove = Rimuovi
admin-ews-row-remove-confirm = Rimuovere la fonte Exchange gestita di { $email }, con i calendari e gli orari occupati memorizzati? Il provisioning automatico la ricrea al prossimo salvataggio, conferma o accesso SSO; sospendere l'account lo impedisce.
admin-ews-trust-no-mailbox = nessuna (l'indirizzo non indica alcuna casella di posta)
admin-ews-notice-selections-reset = La casella di posta letta da alcune fonti gestite è cambiata, quindi i loro calendari vengono riscoperti. Tipi di evento con la selezione dei calendari reimpostata: { $count } (elencati nel log del server).
admin-ews-notice-reconfirm = La sostituzione del dominio ora associa alcuni indirizzi confermati a un'altra casella di posta. Indirizzi da confermare di nuovo: { $count } (vedi l'elenco sotto).
admin-ews-row-taken-over = Rilevata da { $user } il { $when }
admin-ews-notice-trust-changed = Nulla confermato: l'indirizzo di questo account, o la casella di posta che apre, è cambiato da quando la pagina è stata mostrata. Ricontrolla l'elenco.
sources-managed-user-untrusted = Questa fonte è gestita dall'amministratore, ma l'indirizzo dell'account non è ancora confermato, quindi non viene sincronizzata.
sources-managed-user-suspended = Questa fonte è gestita dall'amministratore, ma l'account è disattivato, quindi non viene sincronizzata.
admin-ews-save = Salva impostazioni EWS
admin-ews-save-provision = Salva e predisponi ora per tutti gli utenti
admin-ews-status-title = Stato di sincronizzazione per utente
admin-ews-status-summary = { $ok } caselle gestite su { $total } si stanno sincronizzando. Un utente senza casella Exchange (ad es. un account admin locale) mostrerà sempre un errore. È normale.
admin-ews-col-user = Utente
admin-ews-col-mailbox = Casella
admin-ews-col-last-sync = Ultima sincronizzazione
admin-ews-col-status = Stato
admin-ews-row-disabled = disattivata
admin-ews-row-synced = Sincronizzata
admin-ews-row-never = Mai sincronizzata
admin-ews-row-no-mailbox = Nessuna casella Exchange
admin-ews-notice-saved = Impostazioni Exchange salvate.
admin-ews-notice-provisioned = Impostazioni Exchange salvate. Fonti gestite create: { $count }.
admin-ews-notice-invalid-url = L'URL dell'endpoint EWS non è valido (solo http(s), nessun indirizzo privato se non consentito). Non è stato salvato nulla.
admin-ews-notice-incomplete = Per attivare Exchange globale, compila l'URL dell'endpoint, l'account di servizio e la sua password. Non è stato salvato nulla.
admin-ews-notice-provision-failed = Impostazioni salvate, ma la predisposizione delle fonti gestite non è riuscita. Consulta il log del server.
admin-ews-registration-warning = La registrazione libera è attiva. Gli account creati così non ricevono mai una fonte Exchange gestita, nemmeno con «predisponi ora per tutti gli utenti»: niente prova che l'indirizzo sia loro. Per dare una casella a uno di essi, conferma il suo indirizzo qui sotto, o esegui calrs user trust-email, quando sai che appartiene a quella persona.
admin-ews-from-domain = Dominio degli utenti
admin-ews-notice-override-domains = La sostituzione del dominio richiede entrambi i domini, ciascuno un dominio semplice come example.com: quello con cui accedono i tuoi utenti e quello delle loro caselle. Non è stato salvato nulla.
admin-ews-notice-trusted = Indirizzo confermato. Finché Exchange globale è attivo, la fonte gestita dell'utente viene creata ora: vedi la tabella di stato.
admin-ews-row-suspended = Account disattivato: non sincronizzato
admin-ews-row-untrusted = Indirizzo non confermato: non sincronizzato
admin-ews-row-conflict = Non predisposto: la fonte di un altro utente legge già questa casella
admin-ews-trust-title = Indirizzi da confermare
admin-ews-trust-help = Questi account attivi nei domini consentiti hanno un indirizzo che nessuno ha garantito (registrazione libera, o creati prima di questo controllo), quindi non ricevono alcuna fonte Exchange gestita. Conferma un indirizzo solo quando sai che appartiene a quella persona: confermandolo, calrs legge per lei il calendario di quella casella.
admin-ews-trust-confirm = Conferma
admin-ews-search = Cerca per utente o casella di posta
admin-ews-no-match = Nessuna casella gestita o indirizzo da confermare corrisponde a questa ricerca.
admin-ews-conflicts-more = Casella già usata da un altro utente: { $shown } di { $total } mostrati.
admin-ews-http-warning = L'endpoint usa http://: la password dell'account di servizio viene inviata in chiaro. Meglio https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Assenze
time-off-page-title = Assenze
time-off-heading = Assenze
time-off-subtitle = Periodi in cui non accetti prenotazioni. Tutti i tipi di evento che offri li rispettano, personali e di team. Gli invitati vedono solo che quegli orari non sono disponibili.
time-off-upcoming = Programmate
time-off-empty = Nessuna assenza programmata.
time-off-kept-notice = Le prenotazioni già fatte in un periodo restano valide: aggiungere un'assenza non annulla nulla. Annullale o spostale da Prenotazioni se serve.
time-off-pending-notice = Le richieste in attesa della tua approvazione dentro un periodo non si possono più approvare: rifiutale, oppure elimina prima l'assenza.
time-off-in-progress = In corso
time-off-entered-in = Inserita in { $timezone }
time-off-delete = Elimina
time-off-delete-confirm = Eliminare questa assenza? I suoi orari tornano prenotabili.
time-off-add-heading = Aggiungi assenza
time-off-from = Dal
time-off-to = Al
time-off-time-optional = Ora (facoltativa)
time-off-times-help = Lascia vuoti gli orari per bloccare giornate intere, entrambe le date incluse. Gli orari sono nel tuo fuso orario, { $timezone }.
time-off-label = Nota (facoltativa)
time-off-label-help = La vedi solo tu, qui e in Diagnostica. Gli invitati e i colleghi di team non la vedono mai.
time-off-team-admins-notice = Gli amministratori dei tuoi team e quelli dell'istanza vedono date e orari delle tue assenze, mai la nota.
time-off-add-submit = Aggiungi assenza
time-off-added = Assenza aggiunta.
time-off-deleted = Assenza eliminata.
time-off-range = Dal { $start } al { $end }
time-off-at = { $date }, ore { $time }
time-off-same-day = { $date }, dalle { $start } alle { $end }
time-off-from-time = { $date }, dalle { $time }
time-off-until-time = { $date }, fino alle { $time }
time-off-impersonating = Stai vedendo questa pagina come { $name }. Qui le assenze sono in sola lettura per te e le note sono nascoste.
time-off-error-date = Inserisci le date come AAAA-MM-GG e gli orari come HH:MM.
time-off-error-order = La fine deve essere dopo l'inizio.
time-off-error-too-long = Un periodo può durare al massimo un anno.
time-off-error-past = Questo periodo è già terminato.
time-off-error-label = La nota può avere al massimo 200 caratteri.
time-off-error-too-many = Hai già 100 periodi programmati. Eliminane qualcuno prima di aggiungerne altri.
time-off-hint = Per bloccare delle date su tutti i tipi di evento in una volta, usa { $link }.
troubleshoot-label-time-off = Assenza
troubleshoot-legend-time-off = Assenza

directory-all-favorites = Tutti i preferiti
pager-label = Pagine
pager-range = Da { $from } a { $to } di { $total }
pager-previous = Precedente
pager-next = Successiva
admin-users-search = Cerca
admin-figures-cached = Dati delle prenotazioni calcolati { $seconds } s fa.

# OAuth connection consent (templates/auth/consent.html)
oauth-title = Collega un’applicazione
oauth-intro = Consentire a questa applicazione di accedere a calrs come { $email }? Il nome è fornito dallo sviluppatore. Controlla l’indirizzo di callback prima di approvare.
oauth-events = Leggere i tipi di evento a cui hai accesso
oauth-blocks = Leggere gli orari occupati del tuo calendario
oauth-invites = Creare link di invito con i tuoi permessi
oauth-allow = Consenti accesso
oauth-deny = Rifiuta

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = App collegate
apps-heading = App collegate
apps-subtitle = Le applicazioni che hai autorizzato ad agire a tuo nome, come gli assistenti IA collegati tramite MCP. Revocarne una ne blocca subito l'accesso.
apps-approved = Approvata il { $date }
apps-last-used = Ultimo utilizzo il { $date }
apps-never-used = Non ancora utilizzata
apps-revoke = Revoca
apps-revoke-confirm = Revocare l'accesso di { $name }? L'applicazione dovrà essere approvata di nuovo per ricollegarsi.
apps-revoked = Accesso revocato.
apps-empty = Nessuna applicazione collegata. Un client MCP chiede la tua approvazione la prima volta che si collega.
oauth-slots = Leggere gli orari prenotabili dei tipi di evento che gestisci
oauth-bookings-read = Leggere le prenotazioni di cui sei host, con i dati degli ospiti
oauth-bookings-write = Prenotare, annullare e riprogrammare sui tipi di evento che gestisci, scrivendo agli ospiti
oauth-api-closed = Questa applicazione chiede di usare la API REST, che su questa istanza possono usare solo gli amministratori. Non può essere approvata.
api-tokens-page-title = Token API
api-tokens-heading = Token API
api-tokens-subtitle = Token con cui i tuoi script chiamano la API REST di calrs a tuo nome. Un token funziona finché non scade o non lo revochi.
api-tokens-not-allowed = Su questa istanza solo gli amministratori possono creare token API.
api-tokens-new = Nuovo token
api-tokens-name = Nome
api-tokens-name-hint = A cosa serve, per esempio Sincronizzazione CRM
api-tokens-scopes = Permessi
api-tokens-expiry = Scadenza
api-tokens-expiry-7 = Tra 7 giorni
api-tokens-expiry-30 = Tra 30 giorni
api-tokens-expiry-90 = Tra 90 giorni
api-tokens-expiry-365 = Tra un anno
api-tokens-expiry-never = Mai
api-tokens-create = Crea token
api-tokens-created = Copia questo token adesso: viene mostrato una sola volta.
api-tokens-created-on = Creato il { $date }
api-tokens-expires-on = Scade il { $date }
api-tokens-never-expires = Non scade mai
api-tokens-revoke-confirm = Revocare { $name }? Gli script che lo usano smettono subito di funzionare.
api-tokens-revoked = Token revocato.
api-tokens-empty = Ancora nessun token API.
api-tokens-error-name = Dai al token un nome di al massimo 100 caratteri.
api-tokens-error-scope = Scegli almeno un permesso.
api-tokens-error-limit = Hai già 20 token. Revocane prima uno.
api-tokens-docs = Come usare un token è spiegato nel capitolo API REST della documentazione di calrs.
api-docs-title = Riferimento API
api-docs-subtitle = Tutti gli endpoint della API REST di calrs, descritti da questa istanza stessa.
api-docs-closed = Su questa istanza solo gli amministratori possono usare la API REST.
api-docs-try = Per provare una richiesta, scegli Authorize e incolla un token di accesso personale. Questa pagina non invia mai la tua sessione alla API.
api-docs-tokens = Token API
api-docs-spec = Documento OpenAPI (JSON)
api-docs-guide = Guida alla API REST
api-docs-noscript = Il riferimento interattivo richiede JavaScript. Il documento OpenAPI descrive la stessa API.
admin-api-tokens = Token API
admin-api-tokens-allow-all = Consenti a tutti gli utenti di usare la API REST
admin-api-tokens-allow-all-help = Disattivato per impostazione predefinita: solo gli amministratori possono creare token di accesso personali o collegare applicazioni alla API REST tramite OAuth, perché entrambi leggono i dati degli ospiti. Disattivarlo sospende i token e le applicazioni API degli altri utenti finché non viene riattivato. I client MCP non sono interessati.
admin-revoke-apps = Revoca app collegate ({ $count })

# Write destination per event type (#47)
etf-write-destination = Scrivi le prenotazioni confermate in
etf-write-destination-default = Predefinito (impostazione dell'origine)
etf-write-destination-help = Solo per questo tipo di evento. Per impostazione predefinita vengono scritte nel calendario di scrittura di ciascuna delle tue origini. Su un tipo di evento del team, vale solo per le prenotazioni che gestisci tu.
etf-write-destination-team = Ogni membro sceglie dove vengono scritte le prenotazioni che gestisce, in { $link }.
sources-destinations-heading = Prenotazioni per tipo di evento
sources-destinations-help = Scegli il calendario in cui vengono scritte le prenotazioni confermate di ogni tipo di evento. Su un tipo di evento del team vale per le prenotazioni che gestisci tu; gli altri membri scelgono il proprio. Le prenotazioni già scritte si spostano alla scrittura successiva: una riprogrammazione, un'approvazione, un nuovo tentativo o una presa in carico.
sources-destinations-saved = Salvato. Le nuove prenotazioni vanno nei calendari scelti qui.
write-destination-not-yours = Non è stato salvato nulla: scegli uno dei tuoi calendari, per un tipo di evento che gestisci.
write-destination-unavailable = { $name } (non disponibile)
write-destination-refused = Questo calendario ha rifiutato l'ultima prenotazione ({ $error }), che è stata scritta secondo l'impostazione dell'origine. La prossima prenotazione riproverà.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Webhook
webhooks-back = Torna ai tipi di evento
webhooks-subtitle = calrs invia un messaggio JSON firmato a questi indirizzi quando una prenotazione viene creata, richiesta, approvata, rifiutata, scade, viene annullata o spostata.
webhooks-not-allowed = Su questa istanza i webhook sono riservati agli amministratori.
webhooks-endpoints = Destinazioni
webhooks-empty = Ancora nessun webhook. Aggiungine uno qui sotto perché calrs informi un altro sistema delle tue prenotazioni.
webhooks-scope = Invia gli eventi di
webhooks-scope-personal = Tutti i miei tipi di evento personali
webhooks-scope-event-type = Tipo di evento: { $title }
webhooks-scope-team-event-type = Tipo di evento: { $title } ({ $team })
webhooks-added-by = Aggiunto da { $name }
webhooks-state-off = Disattivato
webhooks-never-sent = Ancora nulla inviato
webhooks-state-ok = Ultimo invio riuscito
webhooks-state-failing = Ultimo invio non riuscito
webhooks-queued =
    { $count ->
        [one] 1 invio in attesa di un nuovo tentativo
       *[other] { $count } invii in attesa di un nuovo tentativo
    }
webhooks-gave-up =
    { $count ->
        [one] 1 invio abbandonato dopo tutti i tentativi
       *[other] { $count } invii abbandonati dopo tutti i tentativi
    }
webhooks-send-test = Invia prova
webhooks-enable = Attiva
webhooks-disable = Disattiva
webhooks-delete = Rimuovi
webhooks-delete-confirm = Rimuovere questo webhook? Gli invii ancora in attesa vengono scartati.
webhooks-edit = Modifica
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Segreto di firma
webhooks-secret-hint = (almeno { $min } caratteri, firma ogni richiesta, non viene più mostrato)
webhooks-save = Salva
webhooks-add = Aggiungi un webhook
webhooks-add-submit = Aggiungi webhook
webhooks-privacy-note = Ogni messaggio contiene nome, email, telefono e note dell'ospite. Invialo solo a un sistema a cui affidi questi dati.
webhooks-notice-created = Webhook aggiunto. Usa «Invia prova» per verificare che arrivi.
webhooks-notice-updated = Webhook salvato.
webhooks-notice-deleted = Webhook rimosso.
webhooks-notice-enabled = Webhook attivato.
webhooks-notice-disabled = Webhook disattivato. Gli invii ancora in attesa sono stati scartati.
webhooks-notice-test-ok = Prova consegnata: la destinazione ha risposto con uno stato 2xx.
webhooks-error-url = Inserisci un URL completo, ad esempio https://hooks.example.com/calrs.
webhooks-error-https = L'URL deve iniziare con https://. L'http semplice funziona solo per un host nell'elenco degli host privati consentiti.
webhooks-error-credentials = Togli nome utente e password dall'URL: il segreto di firma autentica calrs.
webhooks-error-secret = Il segreto di firma deve avere da 16 a 256 caratteri.
webhooks-error-scope = Non puoi aggiungere un webhook a quel tipo di evento.
webhooks-error-limit = Questo ambito ha già il massimo di 10 webhook.
webhooks-error-test = La prova non è stata consegnata. Il motivo è indicato accanto al webhook.
admin-webhooks = Webhook delle prenotazioni
admin-webhooks-help =
    { $count ->
        [one] Su questa istanza è configurato 1 webhook.
       *[other] Su questa istanza sono configurati { $count } webhook.
    }
admin-webhooks-allow-all = Consenti a ogni utente di aggiungere webhook
admin-webhooks-allow-all-help = Disattivato per impostazione predefinita: un webhook invia nomi, email e telefoni degli ospiti a un indirizzo scelto dall'utente, quindi solo gli amministratori possono aggiungerne. Disattivarlo ferma i webhook aggiunti dagli altri utenti.
admin-webhooks-manage = Gestisci i tuoi webhook
webhooks-events = Eventi
webhooks-events-all = Tutti gli eventi
webhooks-event-created = Prenotata (confermata)
webhooks-event-requested = Richiesta (in attesa di approvazione)
webhooks-event-confirmed = Approvata
webhooks-event-declined = Rifiutata
webhooks-event-expired = Scaduta senza risposta
webhooks-event-cancelled = Annullata
webhooks-event-rescheduled = Spostata
webhooks-error-events = Scegli almeno un evento.
webhooks-error-test-limit = Troppe prove in poco tempo. Aspetta qualche minuto e riprova.
webhooks-added-by-former = Aggiunto da un ex membro
webhooks-signature-help = Ogni richiesta è firmata: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> è un HMAC-SHA256 del corpo grezzo, con il segreto di firma come chiave. Il contenuto e i controlli da fare in ricezione sono descritti nella pagina Webhook della documentazione di calrs.
webhooks-state-suspended = Sospeso: chi lo ha aggiunto non può più gestire questo tipo di evento. Prendilo in carico per riattivarlo.
webhooks-adopt = Prendi in carico
webhooks-notice-adopted = Webhook preso in carico e riattivato.
webhooks-event-claimed = Presa in carico da un osservatore
webhooks-error-address = Questo indirizzo non può essere usato: calrs invia solo a indirizzi Internet pubblici, a meno che l'host sia nell'elenco degli host privati consentiti.
webhooks-adopt-help = Prenderlo in carico lo rende tuo e lo riattiva. Conferma l'indirizzo a cui invia e imposta un nuovo segreto di firma: chi lo ha aggiunto potrebbe conoscere quello precedente. Gli invii ancora in attesa vengono scartati.
webhooks-error-not-suspended = Solo un webhook sospeso può essere preso in carico.
webhooks-error-new-secret = L'URL ora punta a un altro host: inserisci anche un nuovo segreto di firma.
webhooks-url-masked-hint = (solo chi lo ha aggiunto vede l'URL completo: inseriscilo di nuovo per salvare)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Scegli un'opzione
book-question-pick-one = Seleziona almeno una casella.
book-question-read-policy = Leggi l'informativa
book-question-new-tab = (si apre in una nuova scheda)
answer-yes = Sì
answer-no = No
answer-agreed = Accettato
answer-not-agreed = Non accettato
answer-you-agreed = Hai accettato
answer-you-did-not-agree = Non hai accettato
answer-agreed-recorded-by = Accettato, registrato da { $name }
answer-recorded-for-you-by = Registrato a tuo nome da { $name }
bookings-answers = Risposte
validate-notes-required = Aggiungi una nota per l'organizzatore.
validate-question-required = Rispondi a "{ $question }".
validate-question-too-long = La risposta a "{ $question }" è troppo lunga.
validate-question-unknown-option = La risposta a "{ $question }" non è tra le opzioni proposte.
validate-questions-invalid = Non è stato possibile leggere le domande di prenotazione. Ricarica la pagina e riprova.
validate-questions-too-many = Un tipo di evento può porre al massimo { $max } domande di prenotazione.
validate-question-kind = Domanda { $position }: questo tipo di domanda non è disponibile.
validate-question-kind-change = Domanda { $position }: una domanda salvata mantiene il suo tipo. Eliminala e aggiungine una nuova.
validate-question-label-empty = Domanda { $position }: la domanda è vuota.
validate-question-label-too-long = Domanda { $position }: la domanda è troppo lunga (200 caratteri, 1000 per una casella).
validate-question-help-too-long = Domanda { $position }: il testo di aiuto è troppo lungo (al massimo 500 caratteri).
validate-question-options-few = Domanda { $position }: indica almeno due opzioni.
validate-question-options-many = Domanda { $position }: al massimo 30 opzioni.
validate-question-option-empty = Domanda { $position }: un'opzione è vuota.
validate-question-option-too-long = Domanda { $position }: un'opzione è troppo lunga (al massimo 200 caratteri).
validate-question-option-duplicate = Domanda { $position }: due opzioni hanno lo stesso testo.
validate-question-link = Domanda { $position }: il link all'informativa deve essere un indirizzo completo che inizia con https:// o http://.
etf-section-booking-form = Modulo di prenotazione
etf-booking-form-help = Gli ospiti indicano sempre nome ed e-mail. Aggiungi le domande che servono a questo tipo di evento: gli ospiti rispondono quando prenotano e le risposte ti arrivano con la prenotazione.
etf-notes-mode = Campo note
etf-notes-mode-off = Nascosto
etf-notes-mode-optional = Opzionale
etf-notes-mode-required = Obbligatorio
etf-q-empty = Ancora nessuna domanda.
etf-q-add = Aggiungi una domanda
etf-q-kind = Tipo
etf-q-kind-short-text = Testo breve
etf-q-kind-long-text = Testo lungo
etf-q-kind-single-choice = Scelta singola
etf-q-kind-multiple-choice = Scelta multipla
etf-q-kind-checkbox = Casella
etf-q-label = Domanda
etf-q-help = Testo di aiuto
etf-q-required = Obbligatoria
etf-q-options = Opzioni
etf-q-option = Opzione %1
etf-q-add-option = Aggiungi un'opzione
etf-q-remove-option = Rimuovi questa opzione
etf-q-consent = Questa casella registra un consenso (informativa privacy, registrazione)
etf-q-link = Link all'informativa
etf-q-link-help = Opzionale. Mostrato sotto la casella, si apre in una nuova scheda.
etf-q-in-calendar = Scrivi la risposta nell'evento del calendario
etf-q-in-calendar-help = Disattiva per le risposte sensibili: chi può leggere il tuo calendario le vedrebbe.
etf-q-not-in-calendar = Non nell'evento del calendario
etf-q-consent-word = Consenso
etf-q-edit = Modifica
etf-q-done = Fatto
etf-q-move-up = Sposta su
etf-q-move-down = Sposta giù
etf-q-remove = Rimuovi
etf-q-untitled = Domanda senza titolo
etf-q-kind-locked = Una domanda salvata mantiene il suo tipo.
etf-q-limit = Al massimo %1 domande.
etf-q-preview = Anteprima della pagina di prenotazione
etf-q-key = Chiave per i webhook: %1
etf-hint-questions-one = 1 domanda
etf-hint-questions-other = %1 domande
etf-hint-no-questions = Nessuna domanda

# Language names, for the languages a host speaks (landing.rs).
language-name-en = inglese
language-name-fr = francese
language-name-de = tedesco
language-name-es = spagnolo
language-name-it = italiano
language-name-pt = portoghese
language-name-nl = olandese
language-name-pl = polacco
language-name-et = estone
language-name-ar = arabo
language-name-zh = cinese
language-name-ja = giapponese
language-name-ko = coreano
language-name-ru = russo
language-name-uk = ucraino
language-name-sv = svedese
language-name-da = danese
language-name-nb = norvegese
language-name-fi = finlandese
language-name-cs = ceco
language-name-ro = rumeno
language-name-el = greco
language-name-tr = turco
language-name-hi = hindi
language-name-he = ebraico
language-name-hu = ungherese

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Sezione
etf-section-placeholder = Per iniziare
etf-section-help = Gli appuntamenti con la stessa sezione sono raggruppati sotto di essa nella pagina pubblica, così come è scritta.
etf-section-order-link = Cambia l'ordine
settings-based-in = Sede
settings-based-in-placeholder = Parigi, Francia
settings-based-in-help = Una città o una regione, mostrata sotto il tuo nome nella tua pagina pubblica.
settings-speaks = Lingue che parli
settings-speaks-help = Mostrate sotto il tuo nome nella tua pagina pubblica, nella lingua di ogni visitatore.
page-order-heading = Ordine della tua pagina
page-order-team-heading = Ordine della pagina di { $team }
page-order-subtitle = Sezioni e appuntamenti compaiono in quest'ordine nella pagina pubblica. La sezione di un appuntamento si sceglie nelle sue impostazioni.
page-order-back = Indietro
page-order-empty = Nessun appuntamento per ora.
page-order-up = Sposta su
page-order-down = Sposta giù
page-order-section-up = Sposta su { $section }
page-order-section-down = Sposta giù { $section }
page-order-type-up = Sposta su { $title }
page-order-type-down = Sposta giù { $title }
page-order-not-listed = Non presente nella pagina pubblica (disattivato, interno o privato)
# Lead capture: host dashboard (templates/dashboard_leads.html)

nav-leads = Contatti
leads-title = Contatti
leads-heading = Contatti
leads-purge-note = Eliminati automaticamente dopo { $days } giorni
leads-intro = Ospiti che hanno iniziato a compilare un modulo di prenotazione senza completarla. La raccolta deve essere attiva a livello globale e per tipo di evento perché compaiano nuove righe.
leads-disabled = La raccolta dei contatti è attualmente disattivata dall'amministratore.
leads-disabled-admin = Puoi attivarla dal <a href="/dashboard/admin" style="color: var(--accent);">pannello di amministrazione</a>.
leads-stat-started = Iniziati
leads-stat-completed = Completati
leads-stat-open = Contatti aperti
leads-stat-conversion = Conversione
leads-col-when = Quando
leads-col-event = Tipo di evento
leads-col-name = Nome
leads-col-email = Email
leads-col-phone = Telefono
leads-col-slot = Fascia
leads-col-source = Origine
leads-contacted = Contattato
leads-uncontact = Annulla contattato
leads-mark-contacted = Segna come contattato
leads-mark-not-contacted = Segna come non contattato
leads-archive = Archivia
leads-empty = Nessuna prenotazione abbandonata registrata.

# Lead capture: slot picker gate (templates/slots.html)

slots-lead-gate-title = Prima di scegliere un orario
slots-lead-gate-subtitle = Fai sapere a { $host } come contattarti. I tuoi dati vengono salvati per poterti ricontattare anche se non completi la prenotazione.
slots-lead-gate-button = Continua verso gli orari

# Lead capture: event type form (templates/event_type_form.html)

event-type-form-lead-capture-heading = Raccolta contatti
event-type-form-lead-capture-intro = Registra ciò che gli ospiti digitano nel modulo di prenotazione prima di inviarlo, così puoi ricontattarli se non completano.
event-type-form-lead-capture-admin-disabled = La raccolta dei contatti è attualmente disattivata a livello globale dall'amministratore.
event-type-form-lead-capture-toggle = Raccogli le prenotazioni parziali per questo tipo di evento
event-type-form-lead-capture-help = I dati raccolti vengono conservati per { $days } giorni, poi eliminati automaticamente.
event-type-form-lead-capture-ack-label = Confermo di informare chi prenota che i suoi dati vengono registrati prima dell'invio
event-type-form-lead-capture-acknowledged = Hai confermato il { $date } che gli ospiti sono informati.
event-type-form-lead-capture-ack-required = Conferma che chi prenota è informato prima di attivare la raccolta contatti.
event-type-form-lead-capture-save-failed = Non è stato possibile salvare l'impostazione di raccolta contatti. Non è stato modificato nulla.

# Lead capture: admin card and legal notice (templates/admin.html)

admin-legal-heading = Note legali
admin-legal-intro = Link alle tue note legali o all'informativa sulla privacy. Viene mostrato agli ospiti dove vengono raccolti i loro dati personali.
admin-legal-url-label = URL delle note legali
admin-legal-url-help = URL pubblico della pagina delle note legali o dell'informativa sulla privacy.
admin-legal-save = Salva note legali
admin-legal-mentions-invalid = L'URL delle note legali deve iniziare con http:// o https://.
admin-lead-heading = Raccolta contatti
admin-lead-intro = Attiva a livello globale la raccolta di ciò che gli ospiti digitano nei moduli di prenotazione prima di inviarli. Anche ogni tipo di evento deve aderire.
admin-lead-enable = Attiva la raccolta contatti a livello globale
admin-lead-retention-label = Conservazione
admin-lead-retention-hint = (giorni prima dell'eliminazione dei contatti raccolti)
admin-lead-rgpd-strong = GDPR:
admin-lead-rgpd-body = Sei responsabile di informare chi prenota che i suoi dati vengono registrati e di fornire un'informativa legale. I dati raccolti vengono eliminati automaticamente al termine del periodo di conservazione.
admin-lead-save = Salva impostazioni di raccolta contatti
admin-lead-save-failed = Non è stato possibile salvare le impostazioni di raccolta contatti.

# Lead capture: public booking pages footer (templates/base.html)

lead-footer-legal = I tuoi dati possono essere registrati — informativa sulla privacy
lead-notice-summary = I tuoi dati possono essere registrati
book-lead-capture-notice = Ciò che digiti in questa pagina può essere salvato dall'organizzatore per ricontattarti, anche se non completi la prenotazione. Viene conservato per { $days } giorni, poi eliminato.
lead-notice-more = Scopri di più

# Lead capture: abandoned booking email (src/email/leads.rs)

email-lead-abandoned-subject = Prenotazione abbandonata: { $event }
email-lead-abandoned-heading = Prenotazione abbandonata
email-lead-abandoned-message = Un ospite ha iniziato a compilare uno dei tuoi moduli di prenotazione senza completarlo. I suoi dati sono qui sotto per consentirti di ricontattarlo.
email-lead-detail-name = Nome:
email-lead-detail-email = Email:
email-lead-action-view = Vedi contatti

# Lead capture: views, search and deletion (templates/dashboard_leads.html)

leads-tab-open = Aperti
leads-tab-completed = Prenotati
leads-tab-archived = Archiviati
leads-search-placeholder = Nome, email o telefono
leads-search-button = Cerca
leads-unarchive = Ripristina
leads-delete = Elimina
leads-delete-confirm = Eliminare definitivamente questo contatto? I dati raccolti non possono essere recuperati.
leads-empty-search = Nessun contatto corrisponde alla ricerca.
leads-empty-archived = Nessun contatto archiviato.
leads-empty-completed = Nessun contatto si è ancora trasformato in una prenotazione.
leads-delete-all = Elimina tutti questi
leads-delete-all-confirm = Eliminare definitivamente tutti i contatti di questo elenco, anche quelli oltre la prima schermata? I dati raccolti non possono essere recuperati.

# Lead capture: export, paging, digest and anonymise settings

admin-lead-anonymize = Quando un ospite prenota, svuota nome, email, telefono, note e IP nel contatto (il conteggio resta per le statistiche)
admin-lead-alert-after-label = Avvisa l'organizzatore dopo
admin-lead-alert-after-hint = (minuti senza digitare, da 5 a 1440)
admin-lead-digest-label = Raggruppa gli avvisi
admin-lead-digest-hint = (minuti tra due email per persona, da 0 a 1440; con 0 si invia un'email per contatto)
leads-export = Esporta CSV
leads-page = Pagina { $page } di { $pages }
leads-prev = Precedente
leads-next = Successiva
leads-anonymised = anonimizzato
leads-badge-title = Contatti da ricontattare
email-lead-digest-subject = Prenotazioni abbandonate: { $count }
email-lead-digest-message = Ospiti che hanno iniziato una prenotazione senza completarla dopo la tua ultima email: { $count }. I loro dati sono qui sotto per consentirti di ricontattarli.
email-lead-digest-more = Altri nella pagina dei contatti:
