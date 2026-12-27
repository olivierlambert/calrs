# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Rezerwacja oczekująca
confirmed-page-title-booked = Rezerwacja potwierdzona

confirmed-heading-reschedule-requested = Prośba o zmianę terminu
confirmed-heading-rescheduled = Termin zmieniony!
confirmed-heading-pending = Oczekuje na potwierdzenie
confirmed-heading-booked = Zarezerwowano!

confirmed-subtitle-reschedule-requested = Twoja prośba o zmianę terminu została wysłana do { $host }. Otrzymasz e-mail na adres { $email }, gdy zostanie zatwierdzona.
confirmed-subtitle-rescheduled = Twoja rezerwacja została przeniesiona. E-mail potwierdzający został wysłany na adres { $email }.
confirmed-subtitle-pending = Twoja prośba o rezerwację została wysłana do { $host }. Otrzymasz e-mail na adres { $email }, gdy zostanie potwierdzona.
confirmed-subtitle-booked = E-mail potwierdzający został wysłany na adres { $email }.

confirmed-detail-event = Wydarzenie:
confirmed-detail-date = Data:
confirmed-detail-time = Godzina:
confirmed-detail-with = Z:
confirmed-detail-location = Miejsce:
confirmed-detail-notes = Notatki:
confirmed-detail-additional-guests = Dodatkowi goście:

confirmed-book-another = Zarezerwuj inny termin

confirmed-add-to-calendar = Dodaj do kalendarza

# Slot picker (templates/slots.html)

slots-location-video = Wideokonferencja
slots-location-phone = Rozmowa telefoniczna
slots-location-google-meet = Google Meet

slots-tz-label = Twoja strefa czasowa
slots-tz-fixed = Godziny wyświetlane w strefie: { $tz }
slots-time-format-label = Format czasu
tz-group-common = Popularne strefy czasowe
tz-region-africa = Afryka
tz-region-america = Ameryka
tz-region-antarctica = Antarktyda
tz-region-arctic = Arktyka
tz-region-asia = Azja
tz-region-atlantic = Ocean Atlantycki
tz-region-australia = Australia
tz-region-europe = Europa
tz-region-indian = Ocean Indyjski
tz-region-pacific = Ocean Spokojny
slots-offset-note-day = Godziny w dniu %1 są w %2 (zmiana czasu %3).
slots-offset-note-range = Zmiana czasu %1: od tego dnia godziny są w %2.

slots-view-month = Widok miesiąca
slots-view-week = Widok tygodnia
slots-view-column = Widok listy

slots-weekday-mon = Pon
slots-weekday-tue = Wt
slots-weekday-wed = Śr
slots-weekday-thu = Czw
slots-weekday-fri = Pt
slots-weekday-sat = Sob
slots-weekday-sun = Nd

slots-weekday-mon-short = P
slots-weekday-tue-short = W
slots-weekday-wed-short = Ś
slots-weekday-thu-short = C
slots-weekday-fri-short = P
slots-weekday-sat-short = S
slots-weekday-sun-short = N

slots-select-date = Wybierz datę
slots-loading-availability = Ładowanie dostępności...
slots-click-highlighted = Kliknij wyróżnioną datę, aby zobaczyć dostępne godziny
slots-bookable-range-both = Rezerwacja możliwa od { $from } do { $until }
slots-bookable-range-from = Rezerwacja możliwa od { $from }
slots-bookable-range-until = Rezerwacja możliwa do { $until }
slots-no-longer-bookable = Tego wydarzenia nie można już zarezerwować.
slots-no-times-month = Brak dostępnych godzin w tym miesiącu
slots-no-times-day = Brak dostępnych godzin w tym dniu
slots-no-availability-participants = Brak wspólnej dostępności wszystkich uczestników w tym miesiącu
slots-week-more = więcej

# Booking form (templates/book.html)

book-page-title = Zarezerwuj { $title }
book-back-to-times = Powrót do godzin
book-name-label = Twoje imię
book-name-placeholder = Jan Kowalski
book-email-label = E-mail
book-email-placeholder = jan@example.com
book-email-invalid = Proszę podać pełny adres e-mail wraz z domeną (np. jane@example.com).
book-notes-label = Notatki
book-notes-optional = (opcjonalne)
book-notes-placeholder = Czy jest coś, co chcesz omówić?
book-additional-guests-label = Dodatkowi goście
book-additional-guests-hint = (opcjonalne, do { $max })
book-add-guest-btn = + Dodaj gościa
book-guest-email-placeholder = wspolpracownik@example.com
book-phone-label = Numer telefonu
book-phone-placeholder = 601 234 567
book-phone-help = Numery lokalne są w porządku; jeśli nie zaczniesz od +, przyjmujemy { $country }.
book-phone-optional-consequence = Zostaw puste, jeśli wolisz nie dostawać SMS-ów o tej rezerwacji.
book-phone-required = Ta rezerwacja wymaga numeru telefonu.
book-phone-invalid-title = Nieprawidłowy numer telefonu
book-phone-invalid = Proszę podać numer, na który możemy wysłać SMS, albo zostawić pole puste.
book-phone-country-search = Szukaj
book-phone-country-label = Wybierz kraj
book-phone-country-none = Nie wybrano kraju
book-phone-country-no-results = Żaden kraj nie pasuje do wyszukiwania
captcha-label = Weryfikacja bezpieczeństwa
captcha-initial-state = Potwierdź, że jesteś człowiekiem
captcha-verifying = Weryfikacja...
captcha-solved = Jesteś człowiekiem
captcha-error = Błąd
captcha-troubleshooting = Rozwiązywanie problemów
captcha-wasm-disabled = Włącz WASM dla znacznie szybszego rozwiązywania
captcha-verify-aria = Kliknij, aby potwierdzić, że jesteś człowiekiem
captcha-verifying-aria = Weryfikacja, proszę czekać
captcha-verified-aria = Zweryfikowano
captcha-required = Proszę potwierdzić, że jesteś człowiekiem
captcha-error-aria = Wystąpił błąd, spróbuj ponownie
book-confirm-button = Potwierdź rezerwację

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Rezerwacja potwierdzona: { $event }, { $date } o { $time } ({ $tz }).
sms-cancelled = Rezerwacja odwołana: { $event }, { $date } o { $time } ({ $tz }).
sms-rescheduled = Rezerwacja przeniesiona: { $event } odbędzie się { $date } o { $time } ({ $tz }).
sms-reminder = Przypomnienie: { $event } zaczyna się { $date } o { $time } ({ $tz }).

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Gość:
common-detail-reason = Powód:
common-reason-optional = (opcjonalne)
common-close-page = Możesz zamknąć tę stronę.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Anuluj rezerwację
cancel-heading = Anuluj rezerwację
cancel-subtitle = Zamierzasz anulować swoją rezerwację.
cancel-reason-label = Powód
cancel-reason-placeholder-host = Wyjaśnij organizatorowi powód...
cancel-button = Anuluj rezerwację
cancelled-heading = Rezerwacja anulowana
cancelled-subtitle = Twoja rezerwacja została anulowana, a organizator został powiadomiony.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Odrzuć rezerwację
decline-heading = Odrzuć rezerwację
decline-subtitle = Zamierzasz odrzucić tę prośbę o rezerwację.
decline-reason-placeholder-guest = Wyjaśnij gościowi powód...
decline-button = Odrzuć rezerwację
declined-heading = Rezerwacja odrzucona
declined-subtitle = Rezerwacja została odrzucona, a gość został powiadomiony.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Zatwierdź rezerwację
approve-heading = Zatwierdź rezerwację
approve-subtitle = Zamierzasz zatwierdzić tę prośbę o rezerwację.
approve-button = Zatwierdź rezerwację
approved-heading = Rezerwacja zatwierdzona
approved-subtitle = Rezerwacja została potwierdzona, a e-mail z potwierdzeniem został wysłany na adres { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Przejmij rezerwację
claim-heading = Przejmij rezerwację
claim-subtitle = Zamierzasz przejąć tę rezerwację. Zostaniesz dodany jako uczestnik.
claim-assigned-to = Przypisana do:
claim-button = Przejmij tę rezerwację
claimed-page-title = Rezerwacja przejęta
claimed-heading = Rezerwacja przejęta
claimed-subtitle = Przejąłeś tę rezerwację. Zaproszenie kalendarza zostało wysłane na Twój adres e-mail.
already-claimed-page-title = Już przejęta
already-claimed-heading = Już przejęta
already-claimed-subtitle = Ta rezerwacja została już przejęta przez { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Błąd akcji rezerwacji

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Zmień termin rezerwacji — calrs
host-resched-heading = Zmień termin rezerwacji
host-resched-subtitle = Spowoduje to wysłanie do { $guest } e-maila z prośbą o wybranie nowego terminu.
host-resched-currently = Obecnie:
host-resched-button = Wyślij prośbę o zmianę terminu
host-resched-cancel-link = Anuluj

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Potwierdź zmianę terminu
resched-confirm-heading = Potwierdź zmianę terminu
resched-confirm-subtitle = Zamierzasz przenieść swoją rezerwację na nowy termin.
resched-was = Było:
resched-new = Nowy:
resched-button = Potwierdź zmianę terminu
resched-back-to-picker = Powrót do wyboru terminu

# Base layout chrome (templates/base.html)

base-loader-checking = Sprawdzanie dostępności
base-loader-please-wait = Proszę czekać, ładowanie najnowszych danych kalendarza...
base-stop-impersonating = Zakończ podszywanie się
base-theme-toggle = Przełącz motyw
base-powered-by = Zasilane przez

# Profile (templates/profile.html)

profile-pick-event-type-invite = Wybierz typ wydarzenia, aby zarezerwować termin.
profile-no-event-type = Nie ma jeszcze dostępnych typów wydarzeń.

duration-short-m = { $minutes } min
duration-short-h = { $hours } godz.
duration-short-hm = { $hours } godz. { $minutes } min
duration-long-m =
    { $minutes ->
        [one] { $minutes } minuta
        [few] { $minutes } minuty
        [many] { $minutes } minut
       *[other] { $minutes } minuty
    }
duration-long-h =
    { $hours ->
        [one] { $hours } godzina
        [few] { $hours } godziny
        [many] { $hours } godzin
       *[other] { $hours } godziny
    }
duration-long-hm =
    { $hours ->
        [one] { $hours } godzina
        [few] { $hours } godziny
        [many] { $hours } godzin
       *[other] { $hours } godziny
    } { $minutes ->
        [one] { $minutes } minuta
        [few] { $minutes } minuty
        [many] { $minutes } minut
       *[other] { $minutes } minuty
    }
duration-long-d =
    { $days ->
        [one] { $days } dzień
        [few] { $days } dni
        [many] { $days } dni
       *[other] { $days } dni
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = z jedną z osób
faces-and-more = i jeszcze { $count }
landing-with-everyone = ze wszystkimi
landing-days-range = { $first }–{ $last }
landing-days-every = codziennie
landing-on-request-hint = Każda prośba jest potwierdzana ręcznie przed rezerwacją.
landing-how-it-works = Wybierz temat i dogodny termin, a potwierdzenie przyjdzie e-mailem.
landing-based-in = Lokalizacja: { $place }
landing-speaks = Języki: { $languages }
landing-meetings = Spotkania
landing-hours-vary = Dostępność: zwykle { $days } (strefa czasowa: { $zone }), godziny zależą od dnia
landing-time-range = od %1 do %2
landing-time-range-next = od %1 do %2 następnego dnia
landing-other-meetings = Inne spotkania
landing-hours-heading = Dostępność (strefa czasowa: { $zone })
landing-hours-heading-yours = Dostępność (twój czas)
landing-hours-toggle = Mój czas
landing-hours-toggle-hint = Pokaż te godziny w twojej strefie czasowej
landing-days-every-short = Codziennie
landing-days-span = { $first }–{ $last }
landing-host-confirms = Gospodarz potwierdza
list-and = { $first } i { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = styczeń
common-month-2 = luty
common-month-3 = marzec
common-month-4 = kwiecień
common-month-5 = maj
common-month-6 = czerwiec
common-month-7 = lipiec
common-month-8 = sierpień
common-month-9 = wrzesień
common-month-10 = październik
common-month-11 = listopad
common-month-12 = grudzień
common-month-short-1 = sty
common-month-short-2 = lut
common-month-short-3 = mar
common-month-short-4 = kwi
common-month-short-5 = maj
common-month-short-6 = cze
common-month-short-7 = lip
common-month-short-8 = sie
common-month-short-9 = wrz
common-month-short-10 = paź
common-month-short-11 = lis
common-month-short-12 = gru

common-weekday-long-mon = poniedziałek
common-weekday-long-tue = wtorek
common-weekday-long-wed = środa
common-weekday-long-thu = czwartek
common-weekday-long-fri = piątek
common-weekday-long-sat = sobota
common-weekday-long-sun = niedziela

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday }, { $day } { $monthnum ->
    [1] stycznia
    [2] lutego
    [3] marca
    [4] kwietnia
    [5] maja
    [6] czerwca
    [7] lipca
    [8] sierpnia
    [9] września
    [10] października
    [11] listopada
   *[12] grudnia
} { $year }
common-format-date =
    { $day } { $monthnum ->
    [1] stycznia
    [2] lutego
    [3] marca
    [4] kwietnia
    [5] maja
    [6] czerwca
    [7] lipca
    [8] sierpnia
    [9] września
    [10] października
    [11] listopada
    *[12] grudnia
    } { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = Zmień termin
email-action-cancel-booking = Anuluj rezerwację

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Cześć { $name },
email-confirm-headline = Twoja rezerwacja została potwierdzona!
email-confirm-ics-attached-plain = Zaproszenie do kalendarza w załączniku.
email-confirm-ics-attached-html = Zaproszenie do kalendarza w załączniku tego e-maila.
email-confirm-need-to-cancel = Chcesz anulować? { $url }

# Email: guest reminder

email-reminder-subject = Przypomnienie: { $event } o { $time }
email-reminder-headline = Twoje spotkanie wkrótce się rozpocznie.

# Email: guest cancellation

email-cancel-subject = Anulowano: { $event } — { $date }
email-cancel-headline-by-host = Twoja rezerwacja została anulowana przez { $host }.
email-cancel-headline-by-guest = Twoja rezerwacja została anulowana.
email-cancel-ics-attached-plain = Anulowanie kalendarza w załączniku.
email-cancel-ics-attached-html = Anulowanie kalendarza w załączniku tego e-maila.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Uwaga: minimalne wyprzedzenie przy odwołaniu to { $duration }.
email-confirm-reschedule-notice = Uwaga: minimalne wyprzedzenie przy przeniesieniu to { $duration }.

# Event type form: cancel/reschedule minimum notice (templates/event_type_form.html)

# Google Meet (templates/event_type_form.html, src/google_meet.rs)
event-type-form-location-google-meet = Google Meet (link generowany automatycznie)
event-type-form-location-google-meet-hint = Przy potwierdzeniu tworzony jest osobny link Google Meet, należący do przypisanego organizatora. Każdy organizator (ty lub każdy uprawniony członek zespołu) musi mieć połączony Kalendarz Google i wybrany kalendarz do zapisu.
google-meet-prereq-no-host = Google Meet wymaga organizatora z połączonym Kalendarzem Google.
google-meet-prereq-no-eligible = Google Meet wymaga co najmniej jednego uprawnionego członka zespołu z połączonym Kalendarzem Google.
google-meet-prereq-missing = Google Meet wymaga, aby każdy organizator miał połączony Kalendarz Google i wybrany kalendarz do zapisu. Wciąż brakuje: { $names }. Połącz je w Panel → Źródła kalendarzy.
google-meet-unavailable-title = Google Meet jest niedostępny
google-meet-dynamic-group-unavailable = Organizator musi mieć połączony Kalendarz Google i wybrany kalendarz do zapisu.

event-type-form-cancel-notice-label = Minimalne wyprzedzenie przy odwołaniu
event-type-form-reschedule-notice-label = Minimalne wyprzedzenie przy przenoszeniu
event-type-form-notice-help = Zostaw puste, aby nie wprowadzać ograniczenia.
event-type-form-resources-label = Wymagane zasoby
event-type-form-resources-hint = Terminy są proponowane tylko wtedy, gdy wybrane zasoby są dostępne, zgodnie z trybem poniżej.
event-type-form-resources-mode-all = Wszystkie wybrane zasoby muszą być wolne
event-type-form-resources-mode-round-robin = Wystarczy jeden wolny zasób (zostanie przypisany do rezerwacji)
event-type-form-notice-unit-minutes = minut
event-type-form-notice-unit-hours = godzin
event-type-form-notice-unit-days = dni
event-type-form-booking-horizon-label = Horyzont rezerwacji
event-type-form-booking-horizon-help = Z jakim wyprzedzeniem goście mogą rezerwować. Puste oznacza brak limitu, 0 tylko dzisiaj.
event-type-form-bookable-range-label = Okres rezerwacji
event-type-form-bookable-from = od
event-type-form-bookable-until = do
event-type-form-bookable-range-help = Rezerwować można tylko w te dni. Puste oznacza brak limitu. Inne godziny w pojedyncze dni ustawisz w wyjątkach.
event-type-form-bookable-range-past-warning = Ten okres już się zakończył. Typ wydarzenia nie jest już widoczny publicznie.
event-type-form-bookable-range-too-far-warning = Ten okres zaczyna się za ponad rok. Goście mogą rezerwować najwyżej rok wcześniej, więc rezerwacje otworzą się { $date }.
event-type-form-bookable-range-horizon-warning = Horyzont rezerwacji kończy się przed początkiem tego okresu. Goście mogą rezerwować od { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 istniejąca rezerwacja wypada poza okresem rezerwacji.
        [few] { $count } istniejące rezerwacje wypadają poza okresem rezerwacji.
        [many] { $count } istniejących rezerwacji wypada poza okresem rezerwacji.
       *[other] { $count } istniejących rezerwacji wypada poza okresem rezerwacji.
    }
event-type-form-bookable-range-bookings-link = Zobacz rezerwacje
event-type-form-saved = Zapisano.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = Minimalne wyprzedzenie przy odwołaniu spotkania to { $duration }.
confirmed-reschedule-notice-info = Minimalne wyprzedzenie przy przeniesieniu spotkania to { $duration }.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = Tej rezerwacji nie można już odwołać przez internet
booking-blocked-title-reschedule = Tej rezerwacji nie można już przenieść przez internet
booking-blocked-body = Minimalne wyprzedzenie wymagane przez gospodarza to { $duration }. Jeśli nie możesz się pojawić, napisz bezpośrednio na <a href="mailto:{ $host_email }">{ $host_email }</a>.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Kopiuj
dashboard-event-types-copied = Skopiowano!
dashboard-event-types-copy-title = Kopiuj link do rezerwacji
dashboard-event-types-copy-failed = Nie udało się skopiować

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Planowanie
nav-overview = Przegląd
nav-event-types = Typy wydarzeń
nav-bookings = Rezerwacje
nav-teams = Zespoły
nav-section-shared-links = Udostępnione linki
nav-invite-links = Linki z zaproszeniem
nav-section-calendars = Kalendarze
nav-sources = Źródła
nav-section-personal = Osobiste
nav-settings = Profil i ustawienia
nav-troubleshoot = Diagnostyka
nav-section-admin = Administracja
nav-admin-panel = Panel administracyjny
nav-sign-out = Wyloguj się
nav-release-notes = Zobacz informacje o wersji
dash-skip-to-content = Przejdź do treści
dash-open-menu = Otwórz menu
dash-shortcuts-title = Skróty klawiszowe
dash-shortcut-search = Szukaj na tej stronie
dash-shortcut-new = Utwórz nowy
dash-shortcut-save = Zapisz formularz
dash-shortcut-close = Zamknij menu i okna
dash-shortcut-help = Pokaż tę pomoc
dash-shortcut-go = Przejdź do: { $page }
dash-shortcut-then = potem
dash-close = Zamknij
dash-copied = Link skopiowany do schowka
dash-copy-manual = Skopiuj ten link:
dash-confirm-again = Kliknij ponownie, aby potwierdzić
dash-unsaved = Niezapisane zmiany
dash-no-matches = Nic nie pasuje do wyszukiwania.
dash-more-actions = Więcej działań

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = Strefa czasowa twojej przeglądarki to { $detected }, ale twoja strefa rezerwacji jest ustawiona na { $current }.
tz-banner-update = Zaktualizuj
tz-banner-dismiss = Zamknij

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Podaj adres URL:
editor-link-default-label = tekst linku
editor-placeholder-text = tekst
editor-nothing-to-preview = Nie ma czego podejrzeć

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Panel
overview-avail-banner-body = Twoje domyślne godziny pracy ustawiono na poniedziałek–piątek, 9:00–17:00. Są używane, gdy inni dodają cię do dynamicznych spotkań grupowych.
overview-avail-banner-cta = Sprawdź swoją dostępność
overview-dismiss = Zamknij
overview-step-connect-calendar = Podłącz kalendarz
overview-step-first-event-type = Utwórz swój pierwszy typ wydarzenia
overview-pending-approval = Oczekuje na zatwierdzenie
overview-confirm = Potwierdź
overview-decline = Odrzuć
overview-copy-link = Kopiuj link do rezerwacji
overview-chart-title = Spotkania tygodniowo
overview-chart-this-week = Ten tydzień
overview-chart-week-of = Tydzień od { $date }
overview-series-confirmed = Potwierdzone
overview-series-pending = Oczekujące
overview-series-cancelled = Odwołane lub odrzucone
overview-view-data = Pokaż jako tabelę
overview-table-week = Tydzień
overview-types-title = Według rodzaju spotkania
overview-types-other = Pozostałe rodzaje
overview-agenda-title = Najbliższe
overview-agenda-today = Dziś
overview-agenda-tomorrow = Jutro
overview-agenda-join = Dołącz
overview-agenda-empty = Brak spotkań w ciągu najbliższych 14 dni. Udostępnij swój link do rezerwacji, aby je otrzymać.
overview-agenda-all = Wszystkie rezerwacje
nav-main-label = Nawigacja główna
dash-shortcuts-short = Skróty
dash-hint-to-decide = { $count } do decyzji
dash-hint-failing = { $count } z błędem
common-format-day-date = { $weekday }, { $day } { $monthnum ->
        [1] stycznia
        [2] lutego
        [3] marca
        [4] kwietnia
        [5] maja
        [6] czerwca
        [7] lipca
        [8] sierpnia
        [9] września
        [10] października
        [11] listopada
       *[12] grudnia
    }
common-format-short-date = { $day } { $month }
bookings-summary = Nadchodzące: { $upcoming }. Czekają na twoją decyzję: { $pending }. Godziny w strefie { $tz }.
sources-state-failing = Błąd synchronizacji
troubleshoot-previous-day = Poprzedni dzień
troubleshoot-next-day = Następny dzień
overview-new-meeting-type = Nowy typ wydarzenia
overview-step-connect = Połącz
overview-step-create = Utwórz
overview-links-title = Twoje linki do rezerwacji
overview-open-calendar = Otwórz swój kalendarz
overview-week-title = Ten tydzień
overview-week-closed = zamknięte
overview-week-total = zarezerwowano { $booked }
overview-week-short = T{ $week }
overview-time-range = od { $from } do { $to }
overview-until = do { $time }
overview-expires = Wygasa { $when }
overview-guest-and-more = { $name } (+{ $count })
overview-greeting-night = Cześć, { $name }
overview-greeting-morning = Dzień dobry, { $name }
overview-greeting-afternoon = Dzień dobry, { $name }
overview-greeting-evening = Dobry wieczór, { $name }
overview-mast-date = { $date }, tydzień { $week }
overview-sum-now = Trwa spotkanie z: { $guest }, do { $time }.
overview-sum-today = Dziś masz spotkanie z: { $guest }, o { $time }.
overview-sum-tomorrow = Jutro masz spotkanie z: { $guest }, o { $time }.
overview-sum-later = Twoje następne spotkanie z: { $guest }, { $day }, o { $time }.
overview-sum-more-today = { $count ->
    [one] Później dziś jeszcze jedno spotkanie.
    [few] Później dziś jeszcze { $count } spotkania.
    [many] Później dziś jeszcze { $count } spotkań.
   *[other] Później dziś jeszcze { $count } spotkania.
}
overview-sum-none = Brak rezerwacji w ciągu najbliższych 14 dni.
overview-sum-pending = { $count ->
    [one] Jedna prośba czeka na twoją odpowiedź.
    [few] { $count } prośby czekają na twoją odpowiedź.
    [many] { $count } próśb czeka na twoją odpowiedź.
   *[other] { $count } prośby czeka na twoją odpowiedź.
}
overview-sum-guests = { $count ->
    [one] { $name } i jeszcze jedna osoba
    [few] { $name } i jeszcze { $count } osoby
    [many] { $name } i jeszcze { $count } osób
   *[other] { $name } i jeszcze { $count } osoby
}
overview-hero-title = Następne spotkanie
overview-when-now = Teraz, do { $time }
overview-when-minutes = { $count ->
    [one] za 1 minutę
    [few] za { $count } minuty
    [many] za { $count } minut
   *[other] za { $count } minuty
}
overview-when-hours = { $count ->
    [one] za 1 godzinę
    [few] za { $count } godziny
    [many] za { $count } godzin
   *[other] za { $count } godziny
}
overview-when-today-night = później w nocy
overview-when-today-morning = dziś rano
overview-when-today-afternoon = dziś po południu
overview-when-today-evening = dziś wieczorem
overview-when-tomorrow-night = jutro wcześnie rano
overview-when-tomorrow-morning = jutro rano
overview-when-tomorrow-afternoon = jutro po południu
overview-when-tomorrow-evening = jutro wieczorem
overview-when-weekday-night = { $day } wcześnie rano
overview-when-weekday-morning = { $day } rano
overview-when-weekday-afternoon = { $day } po południu
overview-when-weekday-evening = { $day } wieczorem
overview-when-days = { $count ->
    [one] za 1 dzień
    [few] za { $count } dni
    [many] za { $count } dni
   *[other] za { $count } dnia
}
overview-pulse-held = { $count ->
    [one] Jedno spotkanie w ostatnich 30 dniach, { $time } z gośćmi.
    [few] { $count } spotkania w ostatnich 30 dniach, { $time } z gośćmi.
    [many] { $count } spotkań w ostatnich 30 dniach, { $time } z gośćmi.
   *[other] { $count } spotkania w ostatnich 30 dniach, { $time } z gośćmi.
}
overview-pulse-held-vs = { $count ->
    [one] Jedno spotkanie w ostatnich 30 dniach, { $time } z gośćmi, wobec { $prev } w poprzednich 30 dniach.
    [few] { $count } spotkania w ostatnich 30 dniach, { $time } z gośćmi, wobec { $prev } w poprzednich 30 dniach.
    [many] { $count } spotkań w ostatnich 30 dniach, { $time } z gośćmi, wobec { $prev } w poprzednich 30 dniach.
   *[other] { $count } spotkania w ostatnich 30 dniach, { $time } z gośćmi, wobec { $prev } w poprzednich 30 dniach.
}
overview-pulse-booked = { $count ->
    [one] W tym samym okresie wpłynęła jedna nowa rezerwacja.
    [few] W tym samym okresie wpłynęły { $count } nowe rezerwacje.
    [many] W tym samym okresie wpłynęło { $count } nowych rezerwacji.
   *[other] W tym samym okresie wpłynęło { $count } nowej rezerwacji.
}
overview-pulse-booked-only = { $count ->
    [one] W ostatnich 30 dniach wpłynęła jedna nowa rezerwacja.
    [few] W ostatnich 30 dniach wpłynęły { $count } nowe rezerwacje.
    [many] W ostatnich 30 dniach wpłynęło { $count } nowych rezerwacji.
   *[other] W ostatnich 30 dniach wpłynęło { $count } nowej rezerwacji.
}
overview-links-page = Twoja strona
overview-agenda-nothing-else = Nic więcej w ciągu najbliższych 14 dni.
overview-setup-count = { $count ->
    [one] 1 rzecz do skonfigurowania
    [few] { $count } rzeczy do skonfigurowania
    [many] { $count } rzeczy do skonfigurowania
   *[other] { $count } rzeczy do skonfigurowania
}
overview-ruler-booked = Zarezerwowane
overview-ruler-pending = Czeka na decyzję
overview-ruler-unavailable = Niedostępne (twój kalendarz)
overview-key-open = Otwarte na rezerwacje
overview-ruler-unreadable = Wydarzenie cykliczne, którego calrs nie potrafi odczytać
overview-ruler-unreadable-tip = Dla bezpieczeństwa liczone jako zajęte. Diagnostyka pokazuje, o które wydarzenie chodzi.
overview-figures-title = Ostatnie 30 dni

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Rezerwacje
bookings-pending-approval = Oczekuje na zatwierdzenie
bookings-available-to-claim = Do przejęcia
bookings-upcoming = Nadchodzące rezerwacje
bookings-guest-booked = Zarezerwowane przez gościa:
bookings-resource = Zasób:
bookings-confirm = Potwierdź
bookings-reschedule = Przenieś
bookings-decline = Odrzuć
bookings-claim = Przejmij
bookings-badge-awaiting-reschedule = oczekuje na przeniesienie
bookings-badge-writeback-failed = brak w twoim kalendarzu
bookings-writeback-failed-detail = Zapis do kalendarza nie powiódł się: { $error }
bookings-cancel = Odwołaj
bookings-reason-placeholder = Powód (opcjonalnie)
bookings-confirm-cancel = Potwierdź odwołanie
bookings-back = Wstecz
bookings-empty = Nie ma jeszcze nadchodzących rezerwacji.<br>Udostępnij swoje { $link }, aby inni mogli rezerwować czas u ciebie.
bookings-empty-link-label = linki do typów wydarzeń
bookings-search-placeholder = Szukaj gości, e-maili lub spotkań
bookings-recent = Ostatnie 30 dni
bookings-cancelled = Odwołane i odrzucone

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Notatki organizatorów
host-notes-hint = Widzą je organizatorzy tej rezerwacji, członek zespołu, który ją przejął, oraz administrator działający jako jeden z jej organizatorów. Nigdy nie są pokazywane gościowi ani dodawane do zaproszenia czy wydarzenia w kalendarzu.
host-notes-placeholder = Na przykład: co padło podczas rozmowy, co trzeba przygotować.
host-notes-save = Zapisz notatki
host-notes-saved = Notatki zapisane.
host-notes-too-long = Notatki organizatorów mogą mieć najwyżej { $max } znaków.
host-notes-conflict = Te notatki zmieniono po otwarciu tej strony. Zapisana wersja jest pokazana poniżej; ponowne zapisanie zastąpi ją tekstem z pola.
host-notes-current = Zapisana wersja:
host-notes-last-edit = Ostatnia zmiana: { $name }, { $when }
host-notes-last-edit-anon = Ostatnia zmiana: { $when }
host-notes-edit = Edytuj notatkę
host-notes-marker = Notatka organizatorów
host-notes-cleared = (usunięte)
host-notes-last-edit-as = Ostatnia zmiana: { $name } (administrator, jako { $host }), { $when }
dash-not-found-title = Nie znaleziono
dash-not-found-body = Ta strona nie istnieje albo to konto nie ma do niej dostępu.
host-notes-from-guest = Od gościa:
bookings-host-notes = Notatki organizatorów:
email-detail-host-notes = Notatki organizatorów:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Zespoły
teams-heading = Zespoły
teams-new = Nowy
teams-badge-public = publiczny
teams-badge-private = prywatny
teams-settings = Ustawienia
teams-view = Zobacz
teams-empty = Nie ma jeszcze zespołów.
teams-empty-admin = { $link }, aby współpracować ze swoim zespołem.
teams-empty-admin-link-label = Utwórz jakiś
teams-empty-member = Zespoły tworzą administratorzy. Poproś ich o utworzenie zespołu i dodanie cię jako członka.
teams-subtitle = Osoby, które dzielą spotkania, przydzielane rotacyjnie lub wspólnie.
teams-search-placeholder = Filtruj po nazwie lub linku

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Linki z zaproszeniem
invite-links-heading = Linki z zaproszeniem
invite-links-new = Nowe wydarzenie wewnętrzne
invite-links-help = Generuj jednorazowe linki do rezerwacji dla wewnętrznych typów wydarzeń. Każdy zalogowany współpracownik może tu tworzyć i udostępniać linki.
invite-links-hosted-by = Prowadzi { $host }
invite-links-get-link = Pobierz link
invite-links-invites = Zaproszenia
invite-links-empty = Nie ma jeszcze wewnętrznych typów wydarzeń.<br>{ $link } z widocznością „Wewnętrzny”, aby każdy współpracownik mógł generować linki do rezerwacji.
invite-links-empty-link-label = Utwórz typ wydarzenia
invite-links-js-generating = Generowanie...
invite-links-js-copied = Skopiowano!
invite-links-js-error = Błąd

teams-member-count =
    { $count ->
        [one] { $count } członek
        [few] { $count } członkowie
        [many] { $count } członków
       *[other] { $count } członków
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Źródła kalendarzy
sources-heading = Źródła kalendarzy
sources-add = Dodaj
sources-last-sync = Ostatnia synchronizacja:
sources-sync-failing = Synchronizacja nie działa od { $since } UTC: { $error }
sources-sync-check-password = Serwer kalendarza odrzucił dane logowania. Wybierz „{ $edit }”, sprawdź nazwę użytkownika i zapisz aktualne hasło.
sources-sync = Synchronizuj
sources-full-resync = Pełna resynchronizacja
sources-full-resync-title = Wyczyść pamięć podręczną i pobierz ponownie wszystkie wydarzenia z serwera
sources-test = Testuj
sources-reconnect = Połącz ponownie
sources-reconnect-title = Powtórz proces zgody Google
sources-edit = Edytuj
sources-remove = Usuń
sources-remove-confirm = Usunąć źródło „{ $name }”? Skasuje to wszystkie wydarzenia zsynchronizowane z tego źródła.
sources-no-write-calendar = Nie wybrano kalendarza do zapisu. Potwierdzone rezerwacje zostają w calrs i nie trafiają do tego kalendarza. Wybierz jeden poniżej, aby włączyć zapis.
sources-write-calendar-read-only = Kalendarz, do którego zapisywane są rezerwacje, jest teraz tylko do odczytu, więc nie mogą do niego trafić. Wybierz poniżej kalendarz z prawem zapisu.
sources-write-calendar-refused = Ten kalendarz nie może przyjmować rezerwacji: nie należy do tego źródła albo konto nie ma w nim prawa zapisu. Wybierz inny.
sources-microsoft-not-ready = calrs nie skończył jeszcze czytać tego kalendarza. Do tego czasu twoje strony rezerwacji nie pokazują wolnych terminów. Trwa to do około minuty po połączeniu; jeśli dłużej, błąd synchronizacji powyżej wyjaśnia dlaczego.
sources-write-bookings-to = Zapisuj rezerwacje w:
sources-write-none = Żaden (nie zapisuj)
sources-empty = Nie podłączono żadnych źródeł kalendarza. { $link }, aby sprawdzać dostępność.
sources-empty-link-label = Dodaj jedno
sources-subtitle = Kalendarze, które calrs czyta, by wiedzieć, kiedy jesteś zajęty, i do których zapisuje nowe rezerwacje.
sources-never-synced = Nigdy nie synchronizowano
sources-calendars = Kalendarze
sources-calendars-synced = Synchronizowane kalendarze: { $synced } z { $total }
source-calendars-page-title = Kalendarze do synchronizacji
source-calendars-heading = Kalendarze do synchronizacji
source-calendars-back = Wróć do źródeł kalendarzy
source-calendars-help = Wybierz, które kalendarze ze źródła { $name } calrs synchronizuje. Niezaznaczone kalendarze nigdy nie są pobierane i nie blokują Twojej dostępności.
source-calendars-select-all = Zaznacz wszystkie
source-calendars-select-none = Odznacz wszystkie
source-calendars-write-badge = Tu zapisywane są rezerwacje
source-calendars-write-hint = Potwierdzone rezerwacje są zapisywane w tym kalendarzu niezależnie od tego, czy jest synchronizowany.
source-calendars-save = Zapisz
source-calendars-saved = Zapisano. Nowo zaznaczone kalendarze zostaną pobrane przy następnej synchronizacji; użyj przycisku Synchronizuj na stronie źródeł, aby pobrać je teraz.
source-calendars-empty = Nie znaleziono jeszcze żadnych kalendarzy w tym źródle. Uruchom synchronizację, aby je wykryć.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Typy wydarzeń
event-types-heading = Typy wydarzeń
event-types-new = Nowy
event-types-badge-disabled = wyłączony
event-types-badge-internal = wewnętrzny
event-types-badge-private = prywatny
event-types-badge-resources = zasoby
event-types-badge-active = aktywny
event-types-badge-expired = wygasły
event-types-badge-range-from = od { $date }
event-types-badge-range-until = do { $date }
event-types-send-invites = Wyślij zaproszenia
event-types-mode-collective = zbiorowy
event-types-mode-round-robin = rotacyjny
event-types-edit = Edytuj
event-types-disable = Wyłącz
event-types-enable = Włącz
event-types-embed = Osadź
event-types-overrides = Wyjątki
event-types-team-settings = Ustawienia zespołu
event-types-invites = Zaproszenia
event-types-view-public = Zobacz stronę publiczną
event-types-view-page = Zobacz stronę
event-types-delete = Usuń
event-types-delete-confirm = Usunąć typ wydarzenia „{ $title }”? Tej operacji nie można cofnąć.
event-types-duplicate = Duplikuj
event-types-duplicate-title = { $title } (kopia)
event-types-empty = Nie ma jeszcze typów wydarzeń. { $link }, aby zacząć przyjmować rezerwacje.
event-types-empty-link-label = Utwórz jakiś
event-types-subtitle = Spotkania, które można u ciebie zarezerwować. Skopiuj link lub osadź go na swojej stronie.
event-types-search-placeholder = Filtruj po tytule lub linku
event-types-switch-label = Przyjmuje rezerwacje

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Pogrubienie (Ctrl+B)
editor-italic = Kursywa (Ctrl+I)
editor-strikethrough = Przekreślenie
editor-code = Kod w tekście
editor-link = Wstaw link (Ctrl+K)
editor-toggle-preview = Pokaż lub ukryj podgląd
editor-preview = Podgląd

# Profile and settings (templates/settings.html)

settings-page-title = Ustawienia
settings-heading = Profil i ustawienia
settings-subtitle = Twój profil publiczny, język, strefa czasowa i domyślne godziny pracy.
settings-public-page-label = Twoja publiczna strona rezerwacji
settings-copy = Kopiuj
settings-copied = Skopiowano!
settings-open = Otwórz
settings-avatar = Awatar
settings-upload = Prześlij
settings-remove = Usuń
settings-display-name = Wyświetlana nazwa
settings-display-name-placeholder = Twoje imię i nazwisko
settings-username = Nazwa użytkownika
settings-username-hint = (używana w twoim adresie rezerwacji)
settings-username-pattern-title = Tylko małe litery, cyfry i myślniki
settings-username-help = Twoja publiczna strona rezerwacji:
settings-title = Stanowisko
settings-title-placeholder = np. Inżynierka oprogramowania, Menedżer produktu
settings-title-help = Widoczne na twoim profilu publicznym i na pasku bocznym.
settings-bio = Opis
settings-bio-placeholder = Napisz coś o sobie...
settings-bio-help = Widoczne na twojej publicznej stronie rezerwacji. Obsługuje **pogrubienie**, *kursywę*, ~~przekreślenie~~, `kod` i [linki](url).
settings-booking-email = E-mail do rezerwacji
settings-booking-email-help = Ten adres pojawi się na twoich publicznych stronach rezerwacji i w powiadomieniach e-mail. Zostaw puste, aby użyć adresu logowania.
settings-booking-email-warning = Upewnij się, że ten adres istnieje u twojego dostawcy poczty. W przeciwnym razie powiadomienia nie zostaną dostarczone.
settings-timezone = Strefa czasowa
settings-timezone-help = Twoje reguły dostępności i godziny rezerwacji są liczone w tej strefie czasowej.
settings-language = Język
settings-language-auto = Automatycznie (język przeglądarki)
settings-language-help = Wybierz język interfejsu albo zostaw Automatycznie, aby podążać za ustawieniem przeglądarki.
settings-public-page-language = Język publicznych stron rezerwacji
settings-public-page-language-visitor = Język każdego odwiedzającego
settings-public-page-language-host = Zawsze mój język
settings-public-page-language-help = Język Twojego publicznego profilu, stron rezerwacji i e-maili wysyłanych do gości. „Zawsze mój język” używa języka wybranego powyżej.
settings-error-public-page-language = Wybierz prawidłowy język publicznych stron rezerwacji.
settings-dynamic-group = Pozwól innym dodawać mnie do dynamicznych linków grupowych
settings-dynamic-group-help = Po włączeniu inni użytkownicy mogą tworzyć doraźne adresy spotkań zbiorowych, które obejmują ciebie (np. { $example }).
settings-lend-resource = Udostępnij mój dostęp do kalendarza na potrzeby rezerwacji zasobów
settings-lend-resource-help = Gdy rezerwacja musi zająć wspólny zasób (laboratorium demo, salę spotkań), do którego twoje konto kalendarza ma prawo zapisu, pozwól calrs użyć do tego twoich zapisanych danych logowania.
settings-default-availability = Domyślna dostępność
settings-default-availability-help = Twoje domyślne godziny pracy. Używane w dynamicznych linkach grupowych, gdy inni dodają cię do spotkania.
settings-copy-to-all = Skopiuj na wszystkie dni
settings-copy-to-all-title = Skopiuj przedziały z pierwszego włączonego dnia na wszystkie pozostałe włączone dni
settings-add-window = Dodaj przedział godzinowy
settings-remove-window = Usuń przedział
settings-save = Zapisz ustawienia
settings-appearance = Wygląd
settings-card-profile = Profil
settings-card-languages = Języki
settings-theme-system = Systemowy
settings-theme-light = Jasny
settings-theme-dark = Ciemny

# Sign in (templates/auth/login.html)

login-page-title = Logowanie
login-heading = Zaloguj się
login-subtitle = Zaloguj się na swoje konto calrs
login-sso = Zaloguj się przez SSO
login-or = lub
login-email = E-mail
login-password = Hasło
login-submit = Zaloguj się e-mailem
login-no-account = Nie masz jeszcze konta? { $link }
login-register-link = Zarejestruj się

# Registration (templates/auth/register.html)

register-page-title = Rejestracja
register-heading = Utwórz konto
register-subtitle = Zarejestruj nowe konto calrs
register-domains-limited = Rejestracja jest ograniczona do: { $domains }
register-name = Imię i nazwisko
register-name-placeholder = Twoje imię i nazwisko
register-email = E-mail
register-password = Hasło
register-password-hint = (min. 12 znaków)
register-submit = Utwórz konto
register-have-account = Masz już konto? { $link }
register-signin-link = Zaloguj się

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Zbyt wiele prób logowania. Proszę spróbować ponownie później.
auth-error-invalid-credentials = Nieprawidłowy e-mail lub hasło
auth-error-internal = Błąd wewnętrzny
auth-error-registration-disabled = Rejestracja jest wyłączona.
auth-error-name-length = Imię i nazwisko muszą mieć od 1 do 255 znaków
auth-error-email-length = Adres e-mail musi mieć od 1 do 255 znaków
auth-error-email-invalid = Proszę podać prawidłowy adres e-mail
auth-error-email-domain = Domena e-mail jest niedozwolona
auth-error-password-length = Hasło musi mieć co najmniej 12 znaków
auth-error-email-taken = Ten adres e-mail jest już zarejestrowany
auth-sso-linked-elsewhere = Konto z tym adresem e-mail jest już powiązane z inną tożsamością SSO. Skontaktuj się z administracją.
auth-sso-local-mfa = Konto z tym adresem e-mail już istnieje i używa uwierzytelniania dwuskładnikowego, więc nie można go automatycznie powiązać z SSO. Skontaktuj się z administracją.
auth-sso-no-account = Nie ma konta z tym adresem e-mail, a nowe konta nie są tworzone automatycznie. Skontaktuj się z administracją.
auth-sso-unverified = Twój dostawca tożsamości nie zweryfikował twojego adresu e-mail. Poproś administrację o jego weryfikację u dostawcy i spróbuj ponownie.
auth-sso-no-email = Twój dostawca tożsamości nie przekazał adresu e-mail. Poproś administrację o udostępnienie go calrs i spróbuj ponownie.
auth-error-create-failed = Nie udało się utworzyć konta

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Źródło kalendarza
source-test-sync-heading = Synchronizacja: { $name }
source-test-heading = Test połączenia
source-write-page-title = Skonfiguruj zapis do kalendarza
source-write-back = Wróć do panelu
source-write-heading = Gdzie mają trafiać rezerwacje?
source-write-help = Gdy ktoś zarezerwuje z tobą spotkanie, calrs może automatycznie utworzyć wydarzenie w twoim kalendarzu. Wybierz, do którego kalendarza zapisywać rezerwacje dla { $name }.
source-write-save = Zapisz
source-write-skip = Pomiń na razie
source-write-sync-results = Wyniki synchronizacji

source-write-event-count =
    { $count ->
        [one] { $count } wydarzenie
        [few] { $count } wydarzenia
        [many] { $count } wydarzeń
       *[other] { $count } wydarzeń
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Wyjątki dat
overrides-heading = Wyjątki dat
overrides-back-teams = Wróć do zespołów
overrides-back-event-types = Wróć do typów wydarzeń
overrides-intro = Dodaj wyjątki dla konkretnych dat w { $title }
overrides-add-heading = Dodaj nowy wyjątek
overrides-date = Data
overrides-type = Rodzaj wyjątku
overrides-type-blocked = Zablokuj cały dzień
overrides-type-custom = Własne godziny
overrides-start-time = Godzina rozpoczęcia
overrides-end-time = Godzina zakończenia
overrides-add-submit = Dodaj wyjątek
overrides-existing = Istniejące wyjątki
overrides-badge-blocked = zablokowany
overrides-badge-custom = własne godziny
overrides-delete = Usuń
overrides-delete-confirm = Usunąć ten wyjątek?
overrides-empty = Nie ma jeszcze wyjątków dat.<br>Użyj formularza powyżej, aby zablokować konkretne dni (święta, dni wolne) albo ustawić własne godziny.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Wybierz typ wydarzenia, aby zarezerwować termin.
team-profile-empty = Nie ma jeszcze dostępnych typów wydarzeń.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Diagnostyka
troubleshoot-empty = Nie znaleziono typów wydarzeń. { $link }, aby zacząć diagnozować dostępność.
troubleshoot-empty-link-label = Utwórz jakiś
troubleshoot-subtitle = Sprawdź, dlaczego terminy dla { $title } są dostępne albo zablokowane
troubleshoot-buffer-before = { $duration } buforu przed
troubleshoot-buffer-after = { $duration } buforu po
troubleshoot-min-notice = { $duration } wyprzedzenia
troubleshoot-blocked-override = Zablokowane przez wyjątek daty (dzień wolny)
troubleshoot-custom-hours-active = Aktywny wyjątek z własnymi godzinami (zastępuje reguły tygodniowe)
troubleshoot-microsoft-not-ready = Twój kalendarz Microsoft nie zakończył jeszcze pierwszej synchronizacji: do tego czasu każdy termin jest zajęty. Zobacz Źródła kalendarzy.
troubleshoot-legend-available = Dostępne
troubleshoot-legend-calendar-event = Wydarzenie z kalendarza
troubleshoot-legend-booking = Rezerwacja
troubleshoot-legend-resource = Zasób zajęty
troubleshoot-legend-outside = Poza godzinami
troubleshoot-legend-buffer = Bufor / minimalne wyprzedzenie
troubleshoot-blocked-slots = Zablokowane terminy
troubleshoot-none-date-blocked = Ta data jest zablokowana przez wyjątek dostępności (dzień wolny). Brak dostępnych terminów.
troubleshoot-none-custom-hours = Aktywny jest wyjątek z własnymi godzinami, ale żaden przedział nie pasuje. Sprawdź ustawienia wyjątku.
troubleshoot-none-no-rules = Brak reguł dostępności dla tego dnia tygodnia. Tego typu wydarzenia nie można zarezerwować { $date }.
troubleshoot-none-all-bookable = Brak zablokowanych terminów w godzinach dostępności. Można rezerwować o każdej porze.
troubleshoot-label-outside = Poza dostępnością
troubleshoot-label-available = Dostępne
troubleshoot-label-min-notice = Minimalne wyprzedzenie ({ $duration })
troubleshoot-label-beyond-horizon = Poza horyzontem rezerwacji ({ $days } dni)
troubleshoot-label-outside-date-range = Poza okresem rezerwacji
troubleshoot-label-buffer = Bufor ({ $duration })
troubleshoot-label-resource-busy = Zasób zajęty: { $names }
troubleshoot-detail-around = Wokół: { $label }
troubleshoot-detail-around-booking = Wokół rezerwacji od { $guest }
troubleshoot-reason-calendar-event = Wydarzenie z kalendarza: { $label }
troubleshoot-reason-booking = Rezerwacja: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Zaproszenia
invites-back-teams = Wróć do zespołów
invites-back-event-types = Wróć do typów wydarzeń
invites-intro = Wyślij linki z zaproszeniem do { $title }
invites-capped = <strong>Wpis ograniczono do { $max } odbiorców na jedno wysłanie.</strong> Resztę wyślij w kolejnej turze.
invites-failed-hint = Szczegóły znajdziesz w logach serwera.
invites-quick-link = Szybki link
invites-quick-link-help = Wygeneruj jednorazowy link i skopiuj go do schowka.
invites-get-link = Pobierz link
invites-or-email = Albo wyślij e-mailem
invites-recipients = Odbiorcy
invites-recipients-hint = (jeden adres w wierszu, maksymalnie { $max })
invites-message = Wiadomość osobista
invites-message-hint = (opcjonalnie, trafia do wszystkich odbiorców)
invites-message-placeholder = Chętnie pokażę ci demo...
invites-expires-in = Wygasa za
invites-expires-days = { $days } dni
invites-expires-never = Nigdy
invites-allow-multiple = Zezwól na wiele rezerwacji na odbiorcę
invites-send = Wyślij zaproszenia
invites-sent-heading = Wysłane zaproszenia
invites-badge-expired = wygasłe
invites-badge-used = wykorzystane
invites-badge-active = aktywne
invites-sent-by = Wysłane przez { $name }
invites-uses = { $used }/{ $max } użyć
invites-expires-at = Wygasa { $date }
invites-copy-link = Kopiuj link
invites-delete = Usuń
invites-delete-confirm = Usunąć to zaproszenie?
invites-empty = Nie wysłano jeszcze żadnych zaproszeń. Użyj formularza powyżej, aby przesłać komuś link do rezerwacji.
invites-js-generating = Generowanie...
invites-js-copied = Skopiowano!
invites-js-error = Błąd

invites-sent-count =
    { $count ->
        [one] Wysłano { $count } zaproszenie.
        [few] Wysłano { $count } zaproszenia.
        [many] Wysłano { $count } zaproszeń.
       *[other] Wysłano { $count } zaproszeń.
    }

invites-skipped-invalid =
    { $count ->
        [one] Pominięto { $count } nieprawidłowy wiersz:
        [few] Pominięto { $count } nieprawidłowe wiersze:
        [many] Pominięto { $count } nieprawidłowych wierszy:
       *[other] Pominięto { $count } nieprawidłowych wierszy:
    }

invites-skipped-duplicate =
    { $count ->
        [one] Pominięto { $count } zduplikowany wiersz:
        [few] Pominięto { $count } zduplikowane wiersze:
        [many] Pominięto { $count } zduplikowanych wierszy:
       *[other] Pominięto { $count } zduplikowanych wierszy:
    }

invites-failed =
    { $count ->
        [one] { $count } zaproszenie nie powiodło się (baza lub SMTP):
        [few] { $count } zaproszenia nie powiodły się (baza lub SMTP):
        [many] { $count } zaproszeń nie powiodło się (baza lub SMTP):
       *[other] { $count } zaproszeń nie powiodło się (baza lub SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Edytuj źródło kalendarza
source-form-title-add = Dodaj kalendarz
source-form-heading-edit = Edytuj źródło kalendarza
source-form-heading-add = Podłącz kalendarz
source-form-subtitle-edit = Zaktualizuj połączenie. Zostaw hasło puste, aby zachować dotychczasowe. Po zmianie adresu lub nazwy użytkownika uruchom synchronizację, aby odświeżyć listę wykrytych kalendarzy.
source-form-subtitle-add = Podłącz serwer CalDAV albo Microsoft Exchange (EWS), aby calrs mógł sprawdzać dostępność, gdy goście rezerwują spotkania.
source-form-server-title = Serwer CalDAV lub Exchange
source-form-backend = Backend
source-form-preset = Ustawienie wstępne
source-form-connect-google = Połącz z Google
source-form-google-unavailable = Kalendarz Google jest niedostępny. Skontaktuj się z administracją.
source-form-name = Wyświetlana nazwa
source-form-name-placeholder = Mój kalendarz
source-form-url-caldav = Adres CalDAV
source-form-url-ews = Adres punktu końcowego EWS
source-form-username = Nazwa użytkownika
source-form-password = Hasło
source-form-password-keep = Zostaw puste, aby zachować dotychczasowe
source-form-password-placeholder = Hasło aplikacji albo hasło konta
source-form-skip-test = Pomiń test połączenia
source-form-skip-test-help = Użyj tego, jeśli test się zawiesza (zdarza się w niektórych instalacjach BlueMind lub Zimbry). Połączenie możesz przetestować później.
source-form-save = Zapisz zmiany
source-form-add = Dodaj źródło kalendarza
source-form-help-google-configured = Kliknij przycisk poniżej, aby zezwolić calrs na dostęp do twojego Kalendarza Google.
source-form-help-google-unconfigured = Integracja z Kalendarzem Google nie jest jeszcze skonfigurowana. Poproś administrację o wprowadzenie danych OAuth2 Google w panelu administracyjnym.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Użyj punktu końcowego DAV swojego serwera BlueMind.<br> Zwykle: <code>https://mail.yourcompany.com/dav/</code><br> Nazwa użytkownika to twój <strong>adres e-mail</strong> (np. <code>alice@yourcompany.com</code>), a nie sama nazwa logowania.<br> Jeśli test połączenia się zawiesza, zaznacz „Pomiń test połączenia” i zsynchronizuj bezpośrednio.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Użyj katalogu głównego WebDAV, a nie adresu konkretnego kalendarza.<br> Zwykle: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Podaj pełny adres e-mail w ścieżce adresu.<br> Przykład: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Użyj hasła aplikacji (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Użyj <code>https://caldav.icloud.com/</code><br> Potrzebujesz hasła aplikacji z <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Bezpieczeństwo &rarr; Hasła aplikacji).
source-form-help-zimbra = <strong>Zimbra</strong> — Użyj punktu końcowego DAV swojego serwera Zimbra.<br> Zwykle: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Użyj punktu końcowego DAV SOGo.<br> Zwykle: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Użyj adresu głównego serwera.<br> Zwykle: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: Użyj punktu końcowego DAV swojego serwera Baikal.<br> Zwykle: <code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: Użyj punktu końcowego CalDAV swojego serwera Kerio Connect.<br> Zwykle: <code>https://mail.example.com/caldav/</code><br> Kerio zwraca wszystkie subskrybowane kalendarze. Po dodaniu źródła wybierz te do synchronizacji przyciskiem <em>Kalendarze</em>.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Użyj punktu końcowego SOAP:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> Nazwa użytkownika to adres skrzynki; hasło musi działać z HTTP Basic po TLS (włącz je na skrzynce serwisowej, jeśli w twojej organizacji Basic jest wyłączone).<br> Pamiętaj też, aby wybrać <strong>Microsoft Exchange (EWS)</strong> na liście Backend powyżej.
source-form-help-google = <strong>Kalendarz Google</strong>: połączenie przez OAuth2. Hasło nie jest potrzebne.<br>
source-form-help-other = Podaj <strong>główny adres DAV</strong> swojego serwera CalDAV — nie adres pojedynczego kalendarza ani link publiczny.<br> calrs sam wykryje twoje kalendarze przez PROPFIND (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Pogrubienie
editor-italic-short = Kursywa
editor-link-short = Wstaw link

# Team creation (templates/team_form.html)

team-form-heading = Nowy zespół
team-form-name = Nazwa zespołu
team-form-name-placeholder = Inżynieria
team-form-slug = Identyfikator
team-form-slug-hint = (identyfikator przyjazny adresom URL)
team-form-slug-pattern-title = Tylko małe litery, cyfry i myślniki
team-form-description = Opis
team-form-optional = (opcjonalnie)
team-form-description-placeholder = Czym zajmuje się ten zespół...
team-form-description-help = Widoczny na stronie zespołu. Obsługuje **pogrubienie**, *kursywę* i [linki](url).
team-form-visibility = Widoczność
team-form-public = Publiczny
team-form-private = Prywatny
team-form-visibility-help = Zespoły prywatne dostają token zaproszenia do udostępniania. Publiczne są widoczne na stronie profilu zespołu.
team-form-members = Członkowie
team-form-members-help = Zostaniesz automatycznie dodany jako administrator zespołu. Dodaj pojedynczych użytkowników albo powiąż grupy OIDC.
team-form-search-placeholder = Szukaj użytkowników lub grup...
team-form-search-users = Użytkownicy
team-form-search-groups = Grupy OIDC
team-form-you = (ty)
team-form-submit = Utwórz zespół

# Team settings (templates/team_settings.html)

team-settings-page-title = Ustawienia
team-settings-subtitle = Ustawienia zespołu: mogą je edytować administratorzy zespołu.
team-settings-public-url = Adres publiczny
team-settings-public-url-help = Przez ten link może rezerwować każdy.
team-settings-invite-link = Link z zaproszeniem
team-settings-invite-link-help = Udostępnij ten link, aby dać dostęp do strony rezerwacji tego prywatnego zespołu.
team-settings-avatar = Awatar zespołu
team-settings-profile = Profil
team-settings-description-placeholder = Opowiedz o tym zespole...
team-settings-description-help = Widoczny na publicznej stronie rezerwacji zespołu. Obsługuje **pogrubienie**, *kursywę* i [linki](url).
team-settings-visibility-help = Zespoły publiczne są widoczne na stronie profilu zespołu. Prywatne wymagają linku z zaproszeniem.
team-settings-members-help = Zarządzaj składem tego zespołu. Dodaj pojedynczych użytkowników albo powiąż grupy OIDC, aby synchronizowały się automatycznie.
team-settings-time-off-help = Zaplanowane nieobecności członków, w twojej strefie czasowej, { $timezone }. Ich notatki pozostają prywatne.
team-settings-role-member = Członek
team-settings-role-admin = Administrator
team-settings-oidc-group = Grupa OIDC
team-settings-remove = Usuń
team-settings-save = Zapisz zmiany
team-settings-danger-zone = Strefa zagrożenia
team-settings-danger-help = Trwale usuń ten zespół. Typy wydarzeń zostaną odłączone, a nie usunięte. Tej operacji nie można cofnąć.
team-settings-delete = Usuń ten zespół
team-settings-delete-confirm = Usunąć zespół „{ $name }”? Tej operacji nie można cofnąć.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Edytuj typ wydarzenia
etf-heading-new = Nowy typ wydarzenia
etf-disabled-banner = Ten typ wydarzenia jest wyłączony, więc nikt nie może go jeszcze zarezerwować.
etf-team = Zespół
etf-team-hint = (opcjonalnie — zostaw puste dla osobistego typu wydarzenia)
etf-team-personal = Osobisty
etf-scheduling-mode = Tryb przydzielania
etf-mode-round-robin = Rotacyjny — przydziel jednemu dostępnemu członkowi
etf-mode-collective = Zbiorowy — wszyscy członkowie muszą być dostępni
etf-scheduling-mode-help = Tryb rotacyjny przydziela rezerwację jednemu dostępnemu członkowi (najpierw najmniej obciążonemu). Tryb zbiorowy wymaga, aby wszyscy członkowie byli wolni w tym samym czasie.
etf-title = Tytuł
etf-title-placeholder = 30-minutowa rozmowa wstępna
etf-slug = Identyfikator
etf-slug-placeholder = tworzony automatycznie z tytułu
etf-description-placeholder = Krótka rozmowa wstępna, żeby omówić...
etf-description-help = Widoczny na stronie rezerwacji. Obsługuje **pogrubienie**, *kursywę* i [linki](url).
etf-location = Miejsce
etf-location-link = Rozmowa wideo (stały adres)
etf-location-jitsi = Jitsi (pokój tworzony automatycznie)
etf-location-webhook = Webhook (własny dostawca)
etf-location-phone = Telefon
etf-location-in-person = Osobiście
etf-location-custom = Własne
etf-location-details = Szczegóły
etf-location-details-placeholder = https://meet.example.com/moj-pokoj
etf-pattern-placeholder = Zostaw puste, aby użyć domyślnego wzorca organizacji
etf-duration = Czas trwania (minuty)
etf-slot-interval = Odstęp między terminami (minuty)
etf-slot-interval-placeholder = Tak jak czas trwania
etf-slot-interval-help = Jak często zaczynają się terminy. Zostaw puste, aby odpowiadały czasowi trwania.
etf-required-members = Wymagani członkowie
etf-required-members-help = Wszyscy zaznaczeni członkowie muszą być wolni, aby termin został zaproponowany. Odznacz osoby, które chcesz wykluczyć (ich dostępność zostanie pominięta).
etf-member-priority = Priorytet członków
etf-member-priority-help = Członkowie z wyższym priorytetem dostają rezerwacje w pierwszej kolejności, jeśli są dostępni. Przy równym priorytecie decyduje liczba ostatnich rezerwacji.
etf-member-timezone-title = Strefa czasowa członka. Jego osobiste godziny pracy są liczone w tej strefie.
etf-priority-high = Wysoki
etf-priority-medium = Średni
etf-priority-low = Niski
etf-section-availability = Dostępność
etf-timezone-help = Godziny poniżej są liczone w tej strefie czasowej. Przy zespołowych typach wydarzeń wybierz strefę pracy zespołu (niekoniecznie strefę osoby tworzącej).
etf-reset-default = Przywróć moje domyślne
etf-reset-default-title = Zastąp te godziny domyślną dostępnością z twojego profilu
etf-availability-prefilled = Wypełnione na podstawie twojej { $link }. Możesz to tutaj zmienić dla tego typu wydarzenia.
etf-availability-prefilled-link = domyślnej dostępności
etf-section-buffers = Bufory i wyprzedzenie
etf-buffer-before = Bufor przed (min)
etf-buffer-after = Bufor po (min)
etf-min-notice = Minimalne wyprzedzenie
etf-min-notice-help = Z jakim wyprzedzeniem trzeba rezerwować.
etf-section-limits = Limity rezerwacji
etf-first-slot-only = Jeden termin dziennie
etf-first-slot-only-help = Pokazuj tylko najwcześniejszy dostępny termin każdego dnia.
etf-freq-limit = Ogranicz częstotliwość rezerwacji
etf-freq-limit-help = Ogranicz, ile razy w danym okresie można zarezerwować to wydarzenie.
etf-add-limit = Dodaj limit
etf-section-options = Opcje rezerwacji
etf-requires-confirmation = Wymaga potwierdzenia
etf-requires-confirmation-help = Rezerwacje pozostaną oczekujące, dopóki nie zatwierdzisz ich w panelu.
etf-sms = Powiadomienia SMS
etf-sms-off = Wyłączone, nie pytamy o numer
etf-sms-optional = Opcjonalne, goście mogą podać numer
etf-sms-required = Wymagane, goście muszą podać numer
etf-sms-help = Wysyła gościowi SMS, oprócz e-maila, gdy jego rezerwacja zostanie potwierdzona, przeniesiona, odwołana albo ma się zaraz zacząć. Kto zostawi pole puste, po prostu nie dostanie SMS-a. Wymaga bramki SMS w { $link }.
etf-admin-panel-link = panelu administracyjnym
etf-additional-guests = Dodatkowi goście
etf-guests-none = Goście nie mogą dodawać innych osób
etf-additional-guests-help = Pozwól osobie rezerwującej zaprosić kolejnych uczestników, którzy dostaną zaproszenie do kalendarza.
etf-default-view = Domyślny widok kalendarza
etf-view-month = Miesiąc — siatka kalendarza z listą terminów
etf-view-week = Tydzień — kolumny dla 7 dni z terminami
etf-view-column = Kolumna — dni na liście wraz z terminami
etf-view-week-short = tygodniowy
etf-view-column-short = kolumnowy
etf-default-view-help = Widok, który goście zobaczą najpierw. Mogą go zmienić w dowolnej chwili.
etf-conflict-calendars = Kalendarze do sprawdzania kolizji
etf-conflict-calendars-help = Wybierz, które kalendarze sprawdzać pod kątem kolizji. Bez wyboru sprawdzane są twoje kalendarze zajętości, ale nie te udostępnione przez współpracowników: zaznacz wszystkie kalendarze, które mają blokować, także udostępnione.
etf-no-resources = Nie skonfigurowano jeszcze wspólnych zasobów. Dodaj jakiś (laboratorium demo, salę spotkań) w { $link }, aby móc go tutaj wymagać.
etf-section-access = Dostęp i powiadomienia
etf-visibility-public = Publiczny — widoczny w twoim profilu
etf-visibility-internal = Wewnętrzny — każdy współpracownik może generować linki z zaproszeniem
etf-visibility-private = Prywatny — tylko przez link z zaproszeniem
etf-visibility-help = Określa, kto może zobaczyć i zarezerwować ten typ wydarzenia.
etf-vis-internal = Wewnętrzny
etf-reminder = Przypomnienie o rezerwacji
etf-reminder-none = Bez przypomnienia
etf-reminder-help = Wyślij przypomnienie e-mailem tobie i twojemu gościowi przed spotkaniem.
etf-guest-footer = Stopka wiadomości e-mail
etf-guest-footer-placeholder = np. Pytania? Telefon: +48 22 123 45 67
etf-guest-footer-help = Dodawana na końcu każdej wiadomości e-mail, którą gość otrzymuje w sprawie tej rezerwacji, w każdym języku. Zastępuje domyślną stopkę ustawioną przez administratora. Tylko pogrubienie, kursywa i linki.
etf-dynamic-group = Dynamiczny link grupowy
etf-dynamic-group-help = Utwórz doraźny link do spotkania, który sprawdza dostępność twoją i innych użytkowników.
etf-dynamic-group-search = Znajdź użytkownika do dodania...
etf-dynamic-group-note = Pokazywani są tylko użytkownicy, którzy zezwalają na dynamiczne linki grupowe.
etf-dynamic-group-url = Adres linku grupowego
etf-watcher-teams = Zespoły obserwujące
etf-watcher-teams-help = Wybrane zespoły dostaną powiadomienie o każdej rezerwacji. Ich członkowie mogą przejąć rezerwację, aby w niej uczestniczyć.
etf-watcher-team-locked = To nie twój zespół, pozostaje przypisany
etf-watcher-team-private = Zespół prywatny
etf-save = Zapisz zmiany
etf-create = Utwórz typ wydarzenia
etf-js-loading = Wczytywanie...
etf-js-no-default = Brak wartości domyślnej
etf-js-reset-done = Przywrócono!
etf-js-error = Błąd
etf-js-remove-limit = Usuń limit
etf-period-day = Dziennie
etf-period-week = Tygodniowo
etf-period-month = Miesięcznie
etf-period-year = Rocznie

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = Nie ustawiono dni
etf-hint-every-day = Codziennie
etf-fmt-day-one = %1 dzień
etf-fmt-day-other = %1 dni
etf-fmt-hours = %1 godz.
etf-fmt-minutes = %1 min
etf-hint-buffer-both = %1 min przed, %2 min po
etf-hint-buffer-before = %1 min buforu przed
etf-hint-buffer-after = %1 min buforu po
etf-hint-notice = %1 wyprzedzenia
etf-hint-no-buffers = Bez buforów, można rezerwować o każdej porze
etf-hint-max = Maks. %1
etf-hint-period-day = /dzień
etf-hint-period-week = /tydzień
etf-hint-period-month = /miesiąc
etf-hint-period-year = /rok
etf-hint-no-limits = Bez limitów
etf-hint-confirmation-required = Wymaga potwierdzenia
etf-hint-auto-confirmed = Potwierdzane automatycznie
etf-hint-extra-guests-one = do %1 dodatkowego gościa
etf-hint-extra-guests-other = do %1 dodatkowych gości
etf-hint-view = widok %1
etf-hint-reminder = przypomnienie %1 wcześniej
etf-hint-no-reminder = bez przypomnienia

etf-guests-up-to =
    { $count ->
        [one] Do { $count } dodatkowego gościa
        [few] Do { $count } dodatkowych gości
        [many] Do { $count } dodatkowych gości
       *[other] Do { $count } dodatkowych gości
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } godzinę wcześniej
        [few] { $count } godziny wcześniej
        [many] { $count } godzin wcześniej
       *[other] { $count } godzin wcześniej
    }

etf-reminder-days =
    { $count ->
        [one] { $count } dzień wcześniej
        [few] { $count } dni wcześniej
        [many] { $count } dni wcześniej
       *[other] { $count } dni wcześniej
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Tworzysz <strong>publiczny</strong> typ wydarzenia &mdash; zarezerwuje każdy, kto ma link.
etf-preset-private = Tworzysz <strong>prywatny</strong> typ wydarzenia &mdash; zarezerwują tylko osoby, które zaprosisz.
etf-preset-internal = Tworzysz <strong>wewnętrzny</strong> typ wydarzenia &mdash; każdy współpracownik może udostępnić link do rezerwacji.
etf-preset-team = Tworzysz <strong>zespołowy</strong> typ wydarzenia &mdash; rezerwacje są rozdzielane między członków zespołu.
etf-pattern-hint = Opcjonalny własny wzorzec. Znaczniki: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Zostaw puste, aby użyć domyślnego wzorca organizacji ustawionego przez administrację.
etf-pattern-random-warning = Ten wzorzec nie zawiera znacznika <code>{"{"}random{"}"}</code>. Dwie rezerwacje tego typu wydarzenia w tym samym dniu trafią do tego samego pokoju, a drugi gość może wejść na spotkanie pierwszego. Stałych pokojów używaj tylko wtedy, gdy właśnie o to ci chodzi.
etf-webhook-hint = Adres spotkania dla każdej rezerwacji pobierany jest z webhooka skonfigurowanego przez administrację w Administracja &rarr; Webhook spotkań. Tutaj adres nie jest potrzebny.

# Admin panel (templates/admin.html)

admin-page-title = Administracja
admin-action-refused = Odmowa wykonania:
admin-error-last-admin = To ostatni aktywny administrator. Najpierw nadaj uprawnienia administratora innemu użytkownikowi lub włącz innego administratora.
admin-logo = Logo firmy
admin-logo-help = Wyświetlane na publicznych stronach rezerwacji. PNG, JPEG, GIF lub WebP, maks. 2 MB.
admin-logo-light = Jasny motyw
admin-logo-dark = Ciemny motyw
admin-logo-dark-help = Opcjonalne. Wyświetlane, gdy odwiedzający używa ciemnego motywu; bez niego w obu motywach używane jest jasne logo.
admin-logo-refused = Nie zapisano logo. Prześlij obraz PNG, JPEG, GIF lub WebP o rozmiarze maks. 2 MB.
admin-favicon = Favicon
admin-favicon-help = Wyświetlana na kartach przeglądarki i w zakładkach. Zalecane: kwadratowy PNG o rozmiarze co najmniej 32×32 piksele, maks. 512 KB. Bez niej wyświetlany jest krab calrs.
admin-favicon-saved = Zapisano faviconę.
admin-favicon-refused = Nie zapisano favicony. Prześlij obraz PNG, JPEG, GIF lub WebP o rozmiarze maks. 512 KB.
admin-upload-save-failed = Nie udało się zapisać pliku w katalogu danych serwera. Szczegóły znajdziesz w logu serwera.

# User and team avatar uploads (#307)
avatar-upload-refused = Obraz nie został zapisany. Prześlij obraz PNG, JPEG, GIF lub WebP o rozmiarze do 2 MB.
avatar-upload-save-failed = Nie udało się zapisać obrazu na serwerze. Spróbuj ponownie później albo poproś administratora o sprawdzenie dziennika serwera.
admin-company-link = Link firmowy
admin-company-link-help = Na publicznych stronach rezerwacji logo prowadzi pod ten adres. Zostaw puste, aby nie tworzyć linku.
admin-theme = Motyw
admin-theme-help = Wybierz motyw kolorystyczny dla wszystkich stron. Przełącznik jasny/ciemny działa niezależnie; motywy dostosowują się do obu trybów.
admin-theme-default = Domyślny
admin-theme-default-desc = Czysty błękit
admin-theme-nord-desc = Arktyczny szron
admin-theme-dracula-desc = Ciemny fiolet
admin-theme-gruvbox-desc = Ciepłe retro
admin-theme-solarized-desc = Klasyk Ethana
admin-theme-tokyo-desc = Neonowe miasto
admin-theme-custom = Własny
admin-theme-custom-desc = Twoje kolory
admin-custom-colors = Własne kolory
admin-color-accent = Kolor akcentu
admin-color-accent-hover = Akcent po najechaniu
admin-color-bg = Tło
admin-color-surface = Powierzchnia
admin-color-text = Tekst
admin-save-theme = Zapisz motyw
admin-users = Użytkownicy
admin-user-filter = Filtruj po nazwie lub adresie e-mail…
admin-badge-admin = administrator
admin-badge-disabled = wyłączony
admin-impersonate = Wciel się
admin-demote = Odbierz uprawnienia
admin-promote = Nadaj uprawnienia
admin-disable = Wyłącz
admin-enable = Włącz
admin-delete = Usuń
admin-no-users-match = Żaden użytkownik nie pasuje do filtra.
admin-no-users = Nie ma jeszcze użytkowników.
admin-groups = Grupy
admin-group-filter = Filtruj po nazwie grupy…
admin-group-name = Nazwa grupy
admin-weight = waga:
admin-no-groups-match = Żadna grupa nie pasuje do filtra.
admin-no-groups = Nie zsynchronizowano jeszcze żadnych grup. Grupy są pobierane automatycznie od twojego dostawcy OIDC.
admin-auth-settings = Ustawienia logowania
admin-registration-enabled = Rejestracja włączona
admin-allowed-domains = Dozwolone domeny e-mail
admin-allowed-domains-hint = (oddzielone przecinkami, puste oznacza wszystkie)
admin-save-auth = Zapisz ustawienia logowania
admin-system-settings = Ustawienia systemowe
admin-base-url = Adres bazowy
admin-base-url-help = Publiczny adres tej instancji. Używany przy przekierowaniach OIDC i w linkach w e-mailach (zatwierdź/odrzuć, odwołaj, przypomnienia).
admin-private-hosts = Lista dozwolonych hostów prywatnych
admin-private-hosts-help = Nazwy hostów, oddzielone przecinkami, którym wolno wskazywać prywatne lub zarezerwowane adresy IP w źródłach CalDAV/EWS (wyjątek od ochrony przed SSRF). Dodawaj tylko hosty, które kontrolujesz (na przykład serwer kalendarza w tej samej sieci Dockera). Zostaw puste, aby ochrona działała dla wszystkich hostów.
admin-trusted-proxies = Zaufane serwery proxy
admin-trusted-proxies-help = Adresy lub zakresy CIDR odwrotnych serwerów proxy, których nagłówkowi X-Forwarded-For się ufa przy rozróżnianiu klientów na potrzeby limitów żądań. Zostaw puste, aby użyć wartości domyślnej (zakresy pętli zwrotnej, prywatne, unikalne lokalne i lokalne dla łącza: proxy na tym samym hoście lub w tej samej sieci Dockera). Wpisz none, jeśli calrs jest dostępny bezpośrednio, aby klient nie mógł podać się za inny adres.
admin-trusted-proxies-everyone = Zaufane serwery proxy: „{ $entry }” oznaczałoby zaufanie każdemu adresowi, więc każdy klient mógłby podać się za innego. Wpisz zamiast tego adres lub zakres swojego proxy.
admin-trusted-proxies-invalid = Zaufane serwery proxy: „{ $entry }” nie jest adresem IP ani zakresem CIDR.
admin-german-formal = Forma zwracania się po niemiecku
admin-german-formal-du = Nieformalna (du)
admin-german-formal-sie = Formalna (Sie)
admin-german-formal-help = Jak strony i e-maile zwracają się do odwiedzających, których przeglądarka prosi o niemiecki. Użytkownicy, którzy wybrali język w Profil i ustawienia, zachowują swój.
admin-unset-env = Usuń zmienną środowiskową, aby móc edytować to tutaj.
admin-save-system = Zapisz ustawienia systemowe
admin-status = Stan:
admin-status-enabled = włączone
admin-status-disabled = wyłączone
admin-status-disabled-paren = (wyłączone)
admin-status-configured = skonfigurowane
admin-status-not-configured = nieskonfigurowane
admin-via-environment = (przez środowisko)
admin-issuer = Wystawca:
admin-client-id = Identyfikator klienta:
admin-instance = Instancja:
admin-oidc-settings = Ustawienia OIDC
admin-oidc-enabled = OIDC włączone
admin-issuer-url = Adres wystawcy
admin-client-id-label = Identyfikator klienta
admin-client-secret = Sekret klienta
admin-keep-current-hint = (zostaw puste, aby zachować obecny)
admin-keep-current-set-hint = (zostaw puste, aby zachować obecny, jest już ustawiony)
admin-keep-unchanged = Zostaw puste, aby nic nie zmieniać
admin-oidc-auto-register = Automatycznie rejestruj nowych użytkowników z OIDC
admin-save-oidc = Zapisz ustawienia OIDC
admin-google = Kalendarz Google (OAuth2)
admin-save-google = Zapisz ustawienia OAuth2 Google
admin-captcha = Captcha
admin-instance-url = Adres instancji
admin-site-key = Klucz witryny
admin-secret = Sekret
admin-widget-url = Adres skryptu widżetu
admin-widget-url-help = Zmień, jeśli CDN jest zablokowany. Zmiany działają od razu po zapisaniu.
admin-wasm-url = Adres pliku WASM widżetu
admin-wasm-url-help = Skąd widżet pobiera swój solver. Wskaż plik WASM udostępniany przez twój serwer Cap, aby strony rezerwacji nie łączyły się z cdn.jsdelivr.net. Zostaw puste, aby użyć wartości domyślnej.
admin-captcha-wasm-url-invalid = Adres pliku WASM widżetu musi być bezwzględnym adresem http(s).
admin-captcha-disable-help = Zostaw adres instancji, klucz witryny i sekret puste, aby wyłączyć captchę na stronach rezerwacji.
admin-save-captcha = Zapisz ustawienia captchy
admin-resources = Zasoby
admin-resources-help = Wspólne zasoby do rezerwacji (laboratorium demo, sale spotkań) oparte na kanale kalendarza. Po powiązaniu z typami wydarzeń zajęty zasób blokuje rezerwacje.
admin-resource-stats = Wydarzenia w pamięci podręcznej: { $events } &middot; Powiązany z { $attached } typami wydarzeń
admin-never = nigdy
admin-resource-sync-failed = (ostatnia próba nie powiodła się: { $error })
admin-writeback-enabled = Zapis: włączony ({ $via })
admin-writeback-readonly = Zapis: tylko do odczytu
admin-teams-allowed = Dozwolone zespoły:
admin-teams-allowed-none = brak (tylko administratorzy globalni)
admin-sync-now = Synchronizuj teraz
admin-test-write = Przetestuj zapis
admin-delete-resource-confirm = Usunąć ten zasób? Typy wydarzeń, które go używają, przestaną go sprawdzać.
admin-name = Nazwa
admin-name-help = Zostaw puste, aby pobrać nazwę z kanału.
admin-feed-url = Adres kanału ICS (adres publikacji)
admin-feed-url-help = BlueMind: publiczny lub prywatny adres kalendarza danego zasobu.
admin-caldav-url = Adres kolekcji CalDAV (do zapisu)
admin-caldav-url-help = Opcjonalne. W BlueMind jest wyprowadzany automatycznie z adresu kanału.
admin-caldav-username = Nazwa użytkownika CalDAV
admin-caldav-password = Hasło CalDAV
admin-resource-teams = Zespoły uprawnione do korzystania z tego zasobu
admin-resource-teams-help = Administratorzy tych zespołów mogą powiązać zasób ze swoimi zespołowymi typami wydarzeń. Puste: tylko administratorzy globalni.
admin-no-teams = Nie ma jeszcze zespołów.
admin-save-resource = Zapisz zasób
admin-add-resource = Dodaj zasób
admin-jitsi = Jitsi (automatycznie tworzone linki do spotkań)
admin-jitsi-help = Gdy miejscem typu wydarzenia jest „Jitsi (pokój tworzony automatycznie)”, calrs buduje dla każdej rezerwacji nowy adres pokoju, dodając poniższy wzorzec do twojego adresu bazowego Jitsi. Nie jest potrzebne żadne wywołanie zewnętrznego API.
admin-display-name = Wyświetlana nazwa
admin-jitsi-display-name-placeholder = np. Meet DYB
admin-jitsi-display-name-help = Pokazywana gościom w wyborze terminu i w formularzu rezerwacji. Puste oznacza „Rozmowa wideo”.
admin-room-pattern = Wzorzec nazwy pokoju
admin-jitsi-disable-help = Zostaw adres bazowy pusty, aby wyłączyć automatyczne tworzenie linków Jitsi.
admin-save-jitsi = Zapisz ustawienia Jitsi
admin-meeting-webhook = Webhook spotkań (własny dostawca)
admin-webhook-url = Adres webhooka
admin-webhook-display-name-placeholder = np. Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Pokazywana gościom zamiast ogólnej etykiety „Rozmowa wideo”.
admin-authentication = Uwierzytelnianie
admin-auth-none = Brak
admin-auth-hmac = HMAC-SHA256 (nagłówek X-Calrs-Signature)
admin-shared-secret = Wspólny sekret
admin-webhook-disable-help = Zostaw adres pusty, aby wyłączyć webhook spotkań.
admin-save-webhook = Zapisz ustawienia webhooka
admin-smtp = Ustawienia SMTP
admin-smtp-test-sent = Wysłano testowy e-mail.
admin-smtp-test-failed = Nie udało się wysłać testowego e-maila. Sprawdź logi serwera i swoje ustawienia SMTP.
admin-smtp-env-error = Błąd konfiguracji SMTP ze środowiska:
admin-smtp-host = Host:
admin-smtp-from = Nadawca:
admin-smtp-enabled = SMTP włączone
admin-host = Host
admin-port = Port
admin-tls-mode = Tryb TLS
admin-tls-starttls = STARTTLS (port 587)
admin-tls-implicit = Niejawny TLS (port 465)
admin-tls-none = Brak, bez szyfrowania (tylko lokalny MTA)
admin-smtp-username-hint = (zostaw puste dla przekaźnika bez uwierzytelniania)
admin-from-email = Adres nadawcy
admin-from-name = Nazwa nadawcy
admin-save-smtp = Zapisz ustawienia SMTP
admin-send-test-email = Wyślij testowy e-mail na
admin-send-test-email-hint = (domyślnie adres twojego konta)
admin-send-test-email-btn = Wyślij testowy e-mail
admin-smtp-clear-confirm = Usunąć konfigurację SMTP zapisaną w bazie danych?
admin-clear-db-config = Wyczyść konfigurację z bazy danych
admin-sms = Ustawienia SMS
admin-sms-help = Opcjonalne. SMS-y są wysyłane tylko przy rezerwacjach typów wydarzeń z włączonymi „Powiadomieniami SMS” i tylko wtedy, gdy gość podał numer telefonu.
admin-sms-test-sent = Wysłano wiadomość testową.
admin-sms-test-checked = Dane logowania zaakceptowane.
admin-sms-test-error = Bramka SMS odrzuciła żądanie.
admin-sms-captcha-warning = Formularz rezerwacji jest publiczny, a numer odbiorcy podaje gość, więc SMS bez captchy to otwarty przekaźnik, za który ktoś inny może obciążyć twój rachunek. Skonfiguruj captchę powyżej i ogranicz kraje docelowe w ustawieniach swojej bramki.
admin-sms-sent-today = Wysłane dzisiaj:
admin-sms-segments-today = Rozliczone segmenty dzisiaj:
admin-sms-unknown-today = Bez odpowiedzi bramki, wliczone do limitu:
admin-sms-of-cap = z { $cap }
admin-sms-config-error = Błąd konfiguracji SMS:
admin-sms-gateway = Bramka:
admin-sms-account = Konto:
admin-sms-sender = Nadawca:
admin-sms-enabled = SMS włączone
admin-sms-gateway-label = Bramka
admin-required-on-switch = Wymagane przy zmianie bramki
admin-sms-docs = Dokumentacja API { $provider }
admin-sms-country = Domyślny numer kierunkowy kraju
admin-sms-country-hint = (używany, gdy goście podają numer lokalny)
admin-sms-daily-cap = Dzienny limit
admin-sms-daily-cap-hint = (rozliczane segmenty SMS na dobę UTC dla całej instancji, 0 oznacza brak limitu)
admin-sms-daily-cap-help = Wiadomość do 160 znaków to jeden segment, albo do 70, jeśli zawiera znak spoza alfabetu GSM; dłuższa jest rozliczana jako jeden segment na każde 153 znaki (67), a wiadomości testowe też się liczą. Po przekroczeniu limitu calrs przestaje wysyłać SMS-y i nadal wysyła e-maile, więc żadna rezerwacja nie zawiedzie z powodu wyczerpanego budżetu na SMS-y.
admin-save-sms = Zapisz ustawienia SMS
admin-send-test-sms = Wyślij wiadomość testową na
admin-send-test-sms-hint-check = (zostaw puste, aby tylko sprawdzić dane logowania)
admin-send-test-sms-hint-e164 = (format E.164)
admin-test-gateway = Przetestuj bramkę
admin-sms-clear-confirm = Usunąć konfigurację SMS zapisaną w bazie danych?
admin-sms-allow-all = Pozwól każdemu użytkownikowi włączać SMS-y w swoich typach wydarzeń
admin-sms-allow-all-help = Domyślnie wyłączone: SMS-y zużywają środki z konta skonfigurowanego tutaj, więc tylko administratorzy mogą przełączyć typ wydarzenia w tryb SMS.
admin-save-policy = Zapisz zasadę
admin-guest-footer = Stopka wiadomości e-mail dla gości
admin-guest-footer-help = Krótki tekst dodawany na końcu każdej wiadomości wysyłanej do gości i uczestników: potwierdzeń, przypomnień, anulowań itd. Wiadomości do gospodarza i do członka zespołu, który przejął rezerwację, się nie zmieniają.
admin-guest-footer-default = Domyślna stopka
admin-guest-footer-default-help = Używana, gdy typ wydarzenia nie ma własnej stopki. Ten sam tekst jest wysyłany we wszystkich językach. Tylko pogrubienie, kursywa i linki.
admin-guest-footer-allow-all = Pozwól każdemu użytkownikowi ustawiać stopkę w swoich typach wydarzeń
admin-guest-footer-allow-all-help = Domyślnie wyłączone: stopka wychodzi w imieniu tej instancji, więc tylko administratorzy mogą ją wpisać. Stopka ustawiona w typie wydarzenia zastępuje domyślną powyżej.
admin-save-guest-footer = Zapisz stopkę

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Kopiuj
admin-copied = Skopiowano
admin-sections = Sekcje panelu administracyjnego
admin-tab-overview = Przegląd
admin-tab-users = Użytkownicy
admin-tab-access = Logowanie i bezpieczeństwo
admin-tab-notifications = E-mail i SMS
admin-tab-meetings = Linki do spotkań
admin-tab-resources = Zasoby
admin-tab-branding = Wygląd
admin-tab-system = System
admin-att-title = Wymaga uwagi
admin-mast-users = { $count ->
    [one] { $count } użytkownik
    [few] { $count } użytkowników
   *[many] { $count } użytkowników
}
admin-mast-bookings = { $count ->
    [one] { $count } rezerwacja
    [few] { $count } rezerwacje
   *[many] { $count } rezerwacji
}
admin-mast-attention = { $count ->
    [one] { $count } sprawa wymaga uwagi.
    [few] { $count } sprawy wymagają uwagi.
   *[many] { $count } spraw wymaga uwagi.
}
admin-mast-clear = Nic nie wymaga uwagi.
admin-sev-failing = Błąd
admin-sev-missing = Brak
admin-sev-off = Wyłączone
admin-sev-exposed = Narażone
admin-sev-expiring = Wygasa
admin-sev-stale = Nieaktualne
admin-fig-title = Kluczowe liczby
admin-chart-week-short = Tydz. { $week }
admin-chart-now = teraz
admin-chart-ended-key = Odwołane lub odrzucone, liczone pod każdym tygodniem
admin-pct = { $value }%
admin-att-review = Sprawdź
admin-att-smtp-error = Konfiguracja SMTP ze zmiennych środowiskowych jest nieprawidłowa: żadne e-maile nie są wysyłane.
admin-att-smtp-missing = E-mail nie jest skonfigurowany: goście i gospodarze nie dostają potwierdzeń, przypomnień ani odwołań.
admin-att-smtp-disabled = Wysyłanie e-maili jest wyłączone.
admin-att-sources-failing = Źródła kalendarza z nieudaną synchronizacją
admin-att-writeback = Nadchodzące rezerwacje, których brakuje w kalendarzu gospodarza
admin-att-sms-captcha = SMS są skonfigurowane bez captchy: publiczny formularz rezerwacji może posłużyć do wysyłania płatnych wiadomości.
admin-att-resources-failing = Kanały zasobów z nieudaną synchronizacją
admin-att-pending-expiring = Oczekujące prośby wygasające w ciągu 24 godzin
admin-att-sources-stale = Źródła kalendarza niesynchronizowane od ponad 24 godzin
admin-att-base-url = Publiczny bazowy adres URL nie jest ustawiony: linki w e-mailach i przekierowania logowania jednokrotnego mogą nie działać.
admin-kpi-bookings = Rezerwacje, ostatnie 30 dni
admin-kpi-prev = Poprzednie 30 dni: { $count }
admin-kpi-upcoming = Nadchodzące spotkania
admin-kpi-upcoming-week = Najbliższe 7 dni: { $count }
admin-kpi-pending = Oczekujące prośby
admin-kpi-pending-expiring = Wygasają w ciągu 24 godzin: { $count }
admin-kpi-pending-none = Nic nie czeka na zatwierdzenie
admin-kpi-pending-ok = Żadna nie wygasa w ciągu 24 godzin
admin-kpi-active = Aktywni użytkownicy
admin-kpi-active-sub = Zalogowani w ciągu 30 dni, spośród wszystkich włączonych kont
admin-chart-weekly = Rezerwacje tygodniowo
admin-chart-weekly-help = Rezerwacje złożone w każdym z ostatnich 12 tygodni, według ich obecnego statusu.
admin-series-confirmed = Potwierdzone
admin-series-pending = Oczekujące
admin-series-ended = Odwołane lub odrzucone
admin-chart-bar-label = Tydzień od { $week }: potwierdzone { $confirmed }, oczekujące { $pending }, odwołane lub odrzucone { $ended }
admin-chart-table = Pokaż jako tabelę
admin-chart-week = Tydzień od
admin-chart-total = Razem
admin-chart-empty = Brak rezerwacji w ostatnich 12 tygodniach.
admin-status-title = Rezerwacje według statusu
admin-status-empty = Na razie brak rezerwacji.
admin-st-cancelled = Odwołane
admin-st-declined = Odrzucone
admin-svc-title = Usługi
admin-svc-email = E-mail (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Logowanie jednokrotne (OIDC)
admin-svc-google = Kalendarz Google
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Samodzielna rejestracja
admin-svc-jitsi = Linki do spotkań Jitsi
admin-svc-webhook = Webhook spotkań
admin-svc-base-url = Publiczny bazowy adres URL
admin-state-error = błąd
admin-top-event-types = Najczęściej rezerwowane typy wydarzeń
admin-top-hosts = Najbardziej obłożeni gospodarze
admin-top-help = Potwierdzone rezerwacje złożone w ciągu ostatnich 90 dni.
admin-top-empty = Brak potwierdzonych rezerwacji w ciągu ostatnich 90 dni.
admin-top-team = zespół
admin-health-title = Stan kalendarzy
admin-health-help = Stan synchronizacji każdego źródła kalendarza oraz rezerwacje, których nie udało się zapisać w kalendarzu gospodarza.
admin-health-healthy = Sprawne
admin-health-failing = Z błędami
admin-health-stale = Bez synchronizacji od 24 h
admin-health-disabled = Wyłączone
admin-health-writeback-count = Nieudane zapisy
admin-health-no-sources = Nie podłączono jeszcze żadnego źródła kalendarza.
admin-health-failing-title = Źródła z nieudaną synchronizacją
admin-health-col-source = Źródło
admin-health-col-owner = Właściciel
admin-health-col-error = Ostatni błąd
admin-health-col-since = Błędy od
admin-health-attempts = Nieudane próby: { $count }
admin-health-owner-hint = Dostępność jest nadal liczona na podstawie ostatniej udanej synchronizacji. Właściciel widzi błąd na swojej stronie źródeł kalendarza i dostaje e-mail, jeśli problem się utrzymuje.
admin-health-writeback-title = Rezerwacje, których brakuje w kalendarzu gospodarza
admin-health-col-booking = Rezerwacja
admin-health-col-host = Gospodarz
admin-health-col-retry = Ponowienie
admin-health-retrying = ponowienie zaplanowane
admin-health-retry-exhausted = wyczerpano próby
admin-health-resources-title = Kanały zasobów z nieudaną synchronizacją
admin-inv-title = Inwentarz
admin-inv-users = Konta użytkowników
admin-inv-users-sub = Administratorzy: { $admins }, wyłączone: { $disabled }
admin-inv-signin-sub = Hasło: { $local }, SSO: { $sso }
admin-inv-new-users = Nowe konta, 30 dni
admin-inv-mfa-sub = Konta lokalne z włączonym drugim składnikiem
admin-inv-teams = Zespoły
admin-inv-groups-sub = Grupy OIDC: { $count }
admin-inv-event-types = Typy wydarzeń
admin-inv-event-types-sub = Włączone: { $enabled }, zespołowe: { $team }
admin-inv-bookings = Rezerwacje
admin-inv-bookings-sub = Potwierdzone: { $count }
admin-inv-sources = Źródła kalendarza
admin-inv-sources-sub = Włączone: { $count }
admin-inv-resources-failing = Kanały z błędami: { $count }
admin-inv-sms = SMS, ostatnie 30 dni
admin-inv-sms-today = dzisiaj: { $count }
admin-users-filter-label = Filtruj użytkowników
admin-filter-all = Wszyscy
admin-filter-admins = Administratorzy
admin-filter-disabled = Wyłączeni
admin-filter-never = Nigdy niezalogowani
admin-provider-local = Hasło
admin-provider-oidc = SSO
admin-col-user = Użytkownik
admin-col-role = Rola
admin-col-signin = Logowanie
admin-col-last = Ostatnie logowanie
admin-col-created = Dołączył(a)
admin-col-actions = Działania
admin-user-actions = Działania dla: { $name }
admin-role-user = członek
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Usuń na stałe
admin-users-shown = %1 z %2 użytkowników

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = Trwale usunąć użytkownika { $email }?{"\u000A"}{"\u000A"}Usunie to jego konto, profil planowania, źródła kalendarzy, typy wydarzeń oraz wszystkie dane należące wyłącznie do niego. Przeszłe rezerwacje zostaną usunięte razem z jego typami wydarzeń.{"\u000A"}{"\u000A"}W przypadku użytkowników OIDC/SSO: jeśli automatyczna rejestracja jest włączona, ta osoba zostanie utworzona ponownie przy następnym logowaniu.{"\u000A"}{"\u000A"}Tej operacji nie można cofnąć.
admin-system-settings-help = Publiczny adres i ustawienia bezpieczeństwa sieci. Można je też ustawić zmiennymi środowiskowymi <code>CALRS_BASE_URL</code> i <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. Gdy zmienna środowiskowa jest ustawiona, <strong>ma pierwszeństwo</strong> przed wartością poniżej.
admin-set-by-env = ustawione przez środowisko ({ $var }), ma pierwszeństwo przed zapisaną wartością
admin-google-help = Aby włączyć integrację z Kalendarzem Google, utwórz dane OAuth2 w <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. Włącz <strong>CalDAV API</strong> (odczyt zajętości i zapis rezerwacji) oraz <strong>Google Calendar API</strong> (linki Google Meet), a następnie dodaj { $redirect_uri } jako dozwolony adres przekierowania.
admin-room-pattern-help = Dostępne znaczniki: <code>{"{"}username{"}"}</code> (gospodarz), <code>{"{"}event{"}"}</code> (identyfikator typu wydarzenia), <code>{"{"}date{"}"}</code> (RRRRMMDD), <code>{"{"}random{"}"}</code> (8 znaków). Domyślnie: { $default }.
admin-room-pattern-warning = Bez <code>{"{"}random{"}"}</code> nazwa pokoju jest przewidywalna: dwoje gości rezerwujących ten sam typ wydarzenia tego samego dnia trafi do jednego pokoju i zobaczy nawzajem swoje spotkania. Stałe pokoje są dozwolone (na przykład jeden pokój osobisty na gospodarza), ale włączaj to tylko wtedy, gdy rozumiesz konsekwencje.
admin-meeting-webhook-help = Gdy miejscem typu wydarzenia jest „Webhook (własny dostawca)”, calrs wysyła przy potwierdzeniu dane rezerwacji metodą POST na ten adres i oczekuje w odpowiedzi treści JSON <code>{"{"}"url": "https://..."{"}"}</code>.
admin-auth-hmac-help = Przy HMAC calrs wysyła <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> policzone z surowej treści żądania.
admin-tls-none-warning = Wybieraj <strong>Brak</strong> tylko dla przekaźnika na tej maszynie, który nie obsługuje STARTTLS albo ma certyfikat podpisany samodzielnie. Poczta, a wraz z nią wszelkie dane logowania, pójdzie wtedy otwartym tekstem.
admin-smtp-env-error-help = Popraw zmienne środowiskowe <code>CALRS_SMTP_*</code> albo usuń je, aby zarządzać SMTP z bazy danych tutaj.
admin-smtp-env-managed = Zarządzane przez <strong>zmienne środowiskowe</strong> (mają pierwszeństwo przed bazą danych). Zmień zmienne <code>CALRS_SMTP_*</code> albo usuń je, aby zarządzać SMTP stąd.
admin-smtp-env-help = Możesz też skonfigurować to zmiennymi środowiskowymi (mają pierwszeństwo przed tym): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> lub <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Obowiązkowe są tylko <code>CALRS_SMTP_HOST</code> i <code>CALRS_SMTP_FROM_EMAIL</code>; pomiń nazwę użytkownika i hasło, aby przekazywać pocztę przez lokalny MTA bez uwierzytelniania.
admin-sms-env-error-help = Popraw zmienne środowiskowe <code>CALRS_SMS_*</code> albo usuń je, aby zarządzać SMS-ami z bazy danych tutaj.
admin-sms-env-managed = Zarządzane przez <strong>zmienne środowiskowe</strong> (mają pierwszeństwo przed bazą danych). Zmień zmienne <code>CALRS_SMS_*</code> albo usuń je, aby zarządzać SMS-ami stąd.
admin-sms-env-help = Możesz też skonfigurować to zmiennymi środowiskowymi (mają pierwszeństwo przed tym): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>Tryb próbny Twilio jest włączony</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Goście dostają predefiniowany szablon Twilio <code>sms_appointment_reminders</code> zamiast prawdziwej wiadomości, a dotrzeć można tylko na numery zweryfikowane w twojej konsoli Twilio. To pomoc przy testowaniu na kontach próbnych. Usuń tę zmienną, zanim zaczniesz przyjmować rezerwacje.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Wybierz protokół, którym mówi twój serwer. EWS dotyczy Exchange 2019/2016/2013 we własnej serwerowni.

admin-sms-going-live = <strong>Zanim ruszysz produkcyjnie:</strong> ogranicz kraje docelowe w swojej bramce (w Twilio nazywa się to Geo Permissions), trzymaj konto przedpłacone bez automatycznego doładowania i zostaw włączoną captchę. Te trzy rzeczy razem ograniczają koszt ewentualnej próby SMS pumpingu.

troubleshoot-heading = Diagnostyka dostępności

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = Nazwa i identyfikator są wymagane.
form-error-team-name-length = Nazwa może mieć najwyżej 255 znaków.
form-error-team-description-length = Opis może mieć najwyżej 5000 znaków.
form-error-slug-charset = Identyfikator może zawierać tylko małe litery, cyfry i myślniki.
form-error-slug-reserved = Ten identyfikator jest zarezerwowany. Proszę wybrać inny.
form-error-team-slug-taken = Zespół o tym identyfikatorze już istnieje.
form-error-title-required = Do wygenerowania identyfikatora potrzebny jest tytuł.
form-error-event-type-slug-taken = Typ wydarzenia o tym identyfikatorze już istnieje.
form-error-event-type-slug-taken-team = W tym zespole istnieje już typ wydarzenia o tym identyfikatorze.
form-error-event-type-title-required = Tytuł jest wymagany.
form-error-event-type-title-length = Tytuł może mieć najwyżej 255 znaków.
form-error-event-type-duration = Czas trwania musi być liczbą całkowitą minut od 1 do 1440 (24 godziny).
form-error-event-type-number = Bufory, minimalne wyprzedzenie, przypomnienie i liczba dodatkowych gości muszą być liczbami całkowitymi, 0 lub więcej.
form-error-event-type-horizon = Horyzont rezerwacji musi być liczbą całkowitą dni, 0 lub więcej. Zostaw puste pole, aby nie ustawiać limitu.
form-error-location-required = Szczegóły miejsca są wymagane (na przykład link do rozmowy wideo, numer telefonu albo adres).
form-error-bookable-range-order = Data końcowa musi być taka sama jak data początkowa lub późniejsza.
form-error-bookable-range-invalid = Wpisz daty w formacie RRRR-MM-DD.
form-error-not-team-admin = Nie jesteś administratorem tego zespołu.
form-error-no-account = Nie znaleziono profilu planowania. Proszę skontaktować się z administracją.
form-error-all-fields-required = Wszystkie pola są wymagane.
form-error-encryption = Błąd szyfrowania.
form-error-connection-failed = Połączenie nie powiodło się: { $error }. Sprawdź adres i dane logowania albo zaznacz „Pomiń test połączenia”, aby mimo to zapisać.

# Settings page flash (src/web/mod.rs)

settings-saved = Zapisano ustawienia.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = Imię i nazwisko muszą mieć od 1 do 255 znaków.
settings-error-username-length = Nazwa użytkownika musi mieć co najmniej 2 znaki.
settings-error-username-taken = Ta nazwa użytkownika jest już zajęta.
settings-error-booking-email = Proszę podać prawidłowy adres e-mail do rezerwacji.
settings-error-save-failed = Nie udało się zapisać ustawień.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = Nie znaleziono zespołu albo nie jesteś jego administratorem.
error-team-not-found = Nie znaleziono zespołu.
error-event-type-not-found = Nie znaleziono typu wydarzenia.
error-decrypt-failed = Nie udało się odszyfrować zapisanych danych logowania.
error-source-not-found = Nie znaleziono źródła.
error-source-no-password = To źródło nie ma zapisanego hasła.
error-oauth-invalid-state = Nieprawidłowy parametr stanu. Proszę spróbować ponownie.
error-oauth-no-code = Nie otrzymano kodu autoryzacji.
error-oauth-not-configured = Google OAuth2 nie jest skonfigurowane.
error-no-scheduling-account = Nie znaleziono profilu planowania.
error-private-event-type-not-found = Nie znaleziono prywatnego typu wydarzenia.
error-access-denied = Odmowa dostępu.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = Ten termin nie jest już dostępny.
error-slot-too-soon = Ten termin nie jest już dostępny (zbyt blisko).
error-slot-beyond-horizon = Ten termin wykracza poza okno rezerwacji.
error-slot-not-yet-bookable = Ten termin nie jest jeszcze dostępny do rezerwacji.
error-invite-required = Ten typ wydarzenia wymaga linku z zaproszeniem.
error-invite-invalid = Nieprawidłowy link z zaproszeniem.
error-invite-expired = Ten link z zaproszeniem wygasł.
error-invite-used = Ten link z zaproszeniem został już wykorzystany.
error-invalid-date = Nieprawidłowa data.
error-invalid-time = Nieprawidłowa godzina.
error-invalid-date-format = Nieprawidłowy format daty.
error-invalid-time-format = Nieprawidłowy format godziny.
error-too-many-bookings = Zbyt wiele prób rezerwacji. Proszę spróbować ponownie za kilka minut.
error-too-many-requests = Zbyt wiele żądań. Proszę spróbować ponownie później.
error-no-members-available = Żaden członek zespołu nie jest dostępny w tym terminie.
error-dynamic-group-public-only = Dynamiczne linki grupowe są dostępne tylko dla publicznych typów wydarzeń.
error-user-not-found = Nie znaleziono użytkownika.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Weryfikacja captcha nie powiodła się
bae-title-invalid-booking = Nieprawidłowe dane rezerwacji
bae-title-unavailable = Obecnie niedostępne
bae-title-cannot-approve = Nie można zatwierdzić tej rezerwacji
bae-title-invalid-link = Nieprawidłowy link
bae-title-invalid-or-expired = Nieprawidłowy lub wygasły link
bae-title-booking-not-found = Nie znaleziono rezerwacji
bae-title-already-approved = Już zatwierdzona
bae-title-already-declined = Już odrzucona
bae-title-already-cancelled = Już odwołana
bae-title-booking-cancelled = Rezerwacja odwołana
bae-title-booking-declined = Rezerwacja odrzucona

# Booking action error page: bodies

bae-body-go-back = Proszę wrócić i spróbować ponownie.
bae-body-unavailable = Gospodarz nie przyjmuje już rezerwacji na ten dzień. Proszę wybrać inną datę albo zajrzeć później.
bae-body-resource-gone = Wymagany zasób nie jest już dostępny o tej porze. Poproś gościa o wybranie innego terminu.
bae-body-no-claim-token = Nie podano tokenu.
bae-body-claim-invalid = Ten link nie jest już ważny.
bae-body-booking-gone = Ta rezerwacja już nie istnieje.
bae-body-decline-link-invalid = Ten link odrzucenia jest nieprawidłowy, wygasł albo rezerwacja została już obsłużona.
bae-body-cancel-link-invalid = Ten link odwołania jest nieprawidłowy, wygasł albo rezerwacja została już odwołana.
bae-body-cancel-link-invalid-short = Ten link odwołania jest nieprawidłowy albo wygasł.
bae-body-reschedule-link-invalid = Ten link przeniesienia jest nieprawidłowy, wygasł albo rezerwacja została już obsłużona.
bae-body-approval-link-invalid = Ten link zatwierdzenia jest nieprawidłowy albo wygasł.
bae-body-already-approved = Ta rezerwacja została już zatwierdzona.
bae-body-already-declined = Ta rezerwacja została już odrzucona.
bae-body-already-cancelled = Ta rezerwacja została już odwołana.
bae-body-was-cancelled = Ta rezerwacja została odwołana.
bae-body-declined-by-host = Ta rezerwacja została odrzucona przez gospodarza.

# Booking form validation (src/web/mod.rs)

validate-name-length = Imię i nazwisko muszą mieć od 1 do 255 znaków.
validate-email-length = Adres e-mail musi mieć od 1 do 255 znaków.
validate-email-invalid = Proszę podać prawidłowy adres e-mail.
validate-notes-length = Notatki nie mogą przekraczać 5000 znaków.
validate-date-too-far = Nie można rezerwować z wyprzedzeniem większym niż rok.
validate-guest-footer-too-long = Stopka wiadomości e-mail może mieć najwyżej 500 znaków.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = Ten typ wydarzenia nie dopuszcza dodatkowych gości.
guests-too-many =
    { $max ->
        [one] Można dodać najwyżej jednego dodatkowego gościa.
        [few] Można dodać najwyżej { $max } dodatkowych gości.
        [many] Można dodać najwyżej { $max } dodatkowych gości.
       *[other] Można dodać najwyżej { $max } dodatkowych gości.
    }
guests-invalid-email = Nieprawidłowy adres e-mail dodatkowego gościa: { $email }
dynamic-group-min-usernames = Linki grupy dynamicznej wymagają co najmniej dwóch nazw użytkowników.
dynamic-group-user-not-found = Nie znaleziono użytkownika „{ $username }”.
dynamic-group-user-opted-out = Użytkownik „{ $username }” nie włączył linków grupy dynamicznej.

error-slot-unavailable-member = Ten termin nie jest już dostępny ({ $username } ma konflikt).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Prośba wygasła: { $event }, { $date } o { $time } ({ $tz }). Brak odpowiedzi, wybierz inny termin.
email-pending-expired-status = Prośba wygasła
email-pending-expired-headline = Twoja prośba o rezerwację wygasła: gospodarz nie odpowiedział na czas. Wybierz inny termin.
email-pending-expired-action = Wybierz inny termin
bae-body-host-busy = Gospodarz (lub wymagany członek zespołu) nie jest już wolny o tej porze. Poproś gościa o wybranie innego terminu.
bae-body-host-not-synced = Kalendarz Microsoft jednego z gospodarzy nie zakończył jeszcze pierwszej synchronizacji, więc calrs nie wie, czy ten termin jest wolny. Spróbuj ponownie za minutę albo sprawdź błąd synchronizacji źródła w Źródłach kalendarzy.
bookings-error-generic = Coś poszło nie tak.
bookings-error-no-bookable-dates = Ten typ wydarzenia nie ma już dostępnych dat, więc gość nie mógłby wybrać nowego terminu. Najpierw wydłuż jego zakres dat.
bookings-error-reschedule-pending = Gość został już poproszony o wybranie nowego terminu i jeszcze nie odpowiedział.
bookings-error-reschedule-resend-too-soon = Prośba została wysłana gościowi mniej niż godzinę temu. Spróbuj później.
bookings-resend-reschedule = Wyślij prośbę ponownie
bookings-resend-reschedule-hint = Wyślij gościowi ten sam link jeszcze raz (najwyżej raz na godzinę)
troubleshoot-detail-pending-request = { $title } (oczekująca prośba)
troubleshoot-detail-claimed-booking = { $title } (przejęta rezerwacja)
troubleshoot-detail-unsupported-recurrence = { $calendar } (reguła powtarzania, której calrs nie potrafi odczytać, liczona jako zajęta od jej początku)
etf-pending-blocks-slot = Oczekujące prośby blokują termin
etf-pending-blocks-slot-help = Dopóki prośba czeka na twoją odpowiedź, nikt inny nie może zarezerwować tego czasu, ani w tym, ani w innych twoich typach wydarzeń.
etf-pending-expiry = Wygasanie próśb
etf-pending-expiry-help = Prośba, na którą do tego czasu nie odpowiesz, zostaje automatycznie odrzucona, a gość zostaje poproszony o wybranie innego terminu. Termin kończy się wcześniej, gdy spotkanie jest zbyt blisko, by ktoś inny mógł jeszcze zarezerwować ten czas. W połowie czasu dostajesz jedno przypomnienie.
etf-pending-expiry-never = Nigdy

etf-pending-expiry-hours =
    { $hours ->
        [one] Po { $hours } godzinie
        [few] Po { $hours } godzinach
        [many] Po { $hours } godzinach
       *[other] Po { $hours } godziny
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Wysłane przez
email-sender-via = { $host } przez { $instance }
email-date-at-time = { $date } o { $time }
email-detail-phone = Telefon:
email-detail-expires = Wygasa:
email-detail-new-date = Nowa data:
email-detail-new-time = Nowa godzina:
email-detail-previous = Poprzednio:
email-detail-requested = Proponowany termin:
email-detail-originally = Pierwotnie:
email-detail-organizer = Organizator:
email-detail-booked-by = Zarezerwowane przez:
email-detail-invited-by = Zaproszenie od:
email-detail-message = Wiadomość:
email-action-approve = Zatwierdź
email-action-decline = Odrzuć
email-action-pick-new-time = Wybierz nowy termin
email-host-approve-line = Zatwierdź: { $url }
email-host-decline-line = Odrzuć: { $url }
email-host-approval-dashboard = Zaloguj się do panelu, aby potwierdzić lub odrzucić tę rezerwację.
email-host-new-subject = Nowa rezerwacja: { $event }, { $guest } ({ $date })
email-host-new-heading = Nowa rezerwacja!
email-host-new-message = { $guest } zarezerwował(a) u Ciebie termin.
email-host-confirmed-subject = Potwierdzono: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Rezerwacja potwierdzona
email-host-confirmed-message = Zatwierdziłeś tę rezerwację ({ $guest }).
email-host-confirmed-footer = Wydarzenie zostało dodane do Twojego kalendarza.
email-host-sync-failure-subject = Wymagane działanie: kalendarz nie został zaktualizowany dla { $event } ({ $date })
email-host-sync-failure-heading = Twój kalendarz nie został zaktualizowany
email-host-sync-failure-intro = Termin tej rezerwacji został zmieniony, ale calrs nie mógł zaktualizować wydarzenia w Twoim Kalendarzu Google. Gość ma nowy termin, a Twój kalendarz wciąż pokazuje stary.
email-host-sync-failure-action = Otwórz wydarzenie w Kalendarzu Google i przenieś je na powyższy termin. Przenieś istniejące wydarzenie zamiast tworzyć je od nowa, inaczej link Google Meet, który gość już ma, przestanie działać.
email-writeback-failure-subject = Wymagane działanie: { $event } ({ $date }) nie ma w twoim kalendarzu
email-writeback-failure-heading = W twoim kalendarzu brakuje rezerwacji
email-writeback-failure-intro = calrs nie udało się dodać tej rezerwacji do twojego kalendarza, nawet po kilku próbach. Rezerwacja jest potwierdzona, a gość ma zaproszenie.
email-writeback-failure-action = Dodaj wydarzenie do kalendarza samodzielnie, żeby go nie przegapić, i sprawdź źródło kalendarza w calrs. calrs będzie próbować jeszcze przez kilka godzin; tego e-maila dla tej rezerwacji już nie dostaniesz.
email-detail-error = Błąd:
email-source-failure-subject = Wymagane działanie: źródło kalendarza „{ $source }” się nie synchronizuje
email-source-failure-heading = Źródło kalendarza przestało się synchronizować
email-source-failure-intro = calrs od ponad godziny nie może zsynchronizować tego źródła kalendarza. Twoje strony rezerwacji nadal pokazują terminy, ale opierają się na ostatniej udanej synchronizacji, więc wydarzenia dodane lub przeniesione od tego czasu nie są brane pod uwagę.
email-source-failure-action = Sprawdź źródło na stronie Źródła kalendarzy: zwykle przyczyną jest wygasłe hasło lub cofnięty dostęp. O tym źródle usłyszysz ponownie tylko wtedy, gdy wróci do działania i znów przestanie działać.
email-detail-source = Źródło kalendarza:
email-detail-failing-since = Błędy od:
email-host-reminder-subject = Przypomnienie: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Nadchodząca rezerwacja
email-host-reminder-message = Przypomnienie: wkrótce masz rezerwację. Gość: { $guest }.
email-host-cancel-subject = Anulowano: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = Anulowałeś tę rezerwację.
email-host-cancel-message-by-guest = { $guest } anulował(a) swoją rezerwację.
email-host-approval-subject = Wymagane działanie: { $event }, { $guest } ({ $date })
email-host-approval-heading = Wymagane działanie
email-host-approval-message = { $guest } chce zarezerwować u Ciebie termin.
email-host-approval-reminder-subject = Przypomnienie: { $guest } czeka na Twoją odpowiedź ({ $event }, { $date })
email-host-approval-reminder-heading = Przypomnienie: wymagane działanie
email-host-approval-reminder-message = { $guest } wciąż czeka na Twoją odpowiedź. Jeśli nie odpowiesz, prośba zostanie automatycznie odrzucona (termin: { $deadline }).
email-host-approval-footer = Możesz tym też zarządzać w swoim panelu.
email-host-expired-subject = Wygasła: { $event }, { $guest } ({ $date })
email-host-expired-heading = Prośba o rezerwację wygasła
email-host-expired-message = Nikt nie odpowiedział na prośbę ({ $guest }) przed terminem, więc została automatycznie odrzucona, a gość został poproszony o wybranie innego terminu.
email-host-expired-footer = Czas oczekiwania próśb możesz zmienić w ustawieniach typu wydarzenia.
email-host-reschedule-request-subject = Prośba o zmianę terminu: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } chce zmienić termin swojej rezerwacji.
email-watcher-claim-subject = Do przejęcia: { $event }, { $guest } ({ $date })
email-watcher-claim-message = Nowa rezerwacja jest dostępna do przejęcia. Kliknij poniżej, aby dołączyć jako uczestnik.
email-watcher-claim-link = Przejmij tę rezerwację: { $url }
email-watcher-claim-footer = Możesz ją też przejąć w swoim panelu.
email-claim-confirmed-subject = Rezerwacja przejęta: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = Zostaniesz dodany jako uczestnik tego spotkania.
email-attendee-greeting = Cześć,
email-attendee-message = Dodano Cię jako uczestnika rezerwacji.
email-attendee-rescheduled-message = Termin rezerwacji, w której uczestniczysz, został zmieniony.
email-attendee-cancelled-message = Rezerwacja, w której uczestniczysz, została anulowana.
email-attendee-cancelled-subject = Anulowano: { $event }
email-original-booking-cancelled = Twoja pierwotna rezerwacja również została anulowana.
email-pick-new-time-subject = Zmiana terminu: { $event }, wybierz nowy termin
email-pick-new-time-message = { $host } musi zmienić termin Twojej rezerwacji. Wybierz nowy termin.
email-pick-new-time-link = Wybierz nowy termin: { $url }
email-rescheduled-message = { $host } zmienił(a) termin Twojej rezerwacji.
email-reschedule-approved-message = { $host } potwierdził(a) nowy termin Twojej rezerwacji.
email-rescheduled-ics-attached-plain = Zaktualizowane zaproszenie do kalendarza w załączniku.
email-rescheduled-ics-attached-html = Zaktualizowane zaproszenie do kalendarza w załączniku tego e-maila.
email-need-to-reschedule = Chcesz zmienić termin? { $url }
email-invite-subject = { $host } zaprasza Cię do rezerwacji: { $event }
email-invite-message = { $host } zaprasza Cię do rezerwacji: { $event }
email-invite-link = Kliknij poniższy link, aby wybrać termin:
email-invite-action = Wybierz termin
email-cancel-reason-calendar-deleted = Gospodarz usunął wydarzenie z kalendarza.

# Embed snippet generator (templates/embed.html)
embed-page-title = Osadzanie — { $title }
embed-heading = Osadzanie: { $title }
embed-subtitle = Wygeneruj fragment kodu, aby osadzić ten typ wydarzenia na swojej stronie internetowej.
embed-warn-internal = Uwaga: ten typ wydarzenia jest <strong>wewnętrzny</strong>. Odwiedzający osadzoną stronę będą potrzebować ważnego linku z zaproszeniem, aby zarezerwować — wygenerowany kod go nie zawiera. Rozważ zmianę widoczności na publiczną, aby osadzić go bezpośrednio.
embed-warn-private = Uwaga: ten typ wydarzenia jest <strong>prywatny</strong>. Odwiedzający osadzoną stronę będą potrzebować ważnego linku z zaproszeniem, aby zarezerwować — wygenerowany kod go nie zawiera. Rozważ zmianę widoczności na publiczną, aby osadzić go bezpośrednio.
embed-warn-private-team = Uwaga: ten zespół jest <strong>prywatny</strong>. Odwiedzający osadzoną stronę nie mogą zarezerwować bez linku z zaproszeniem do zespołu — wygenerowany kod go nie zawiera. Rozważ zmianę zespołu na publiczny, aby osadzić go bezpośrednio.
embed-need-username = Musisz ustawić <strong>nazwę użytkownika</strong>, zanim osadzisz ten typ wydarzenia — link do osadzenia to { $path }. { $link } i wróć tutaj.
embed-need-username-link = Ustaw nazwę użytkownika w ustawieniach
embed-username-placeholder = nazwa-uzytkownika
embed-tab-inline = W treści strony
embed-tab-floating = Pływający przycisk
embed-tab-element = Kliknięcie elementu
embed-layout = Układ
embed-theme = Motyw
embed-theme-auto = Automatyczny (jak u odwiedzającego)
embed-brand-color = Kolor marki
embed-use-org-color = Użyj koloru organizacji
embed-fix-time-format = Stały format czasu (ukrywa przełącznik 12h/24h)
embed-fixed-tz = Pokazuj godziny w strefie czasowej wydarzenia (ukrywa wybór strefy czasowej)
embed-fixed-tz-hint = Najlepsze dla spotkań na miejscu. Odwiedzający widzą lokalny czas wydarzenia z podaną strefą czasową.
embed-button-text = Tekst przycisku
embed-button-default = Umów spotkanie
embed-button-position = Pozycja przycisku
embed-pos-bottom-right = Na dole po prawej
embed-pos-bottom-left = Na dole po lewej
embed-pos-top-right = Na górze po prawej
embed-pos-top-left = Na górze po lewej
embed-button-colors = Kolory przycisku
embed-button-fg-placeholder = tekst
embed-button-colors-hint = Tło / tekst
embed-show-icon = Pokaż ikonę kalendarza
embed-element-help = Wklej kod raz na swojej stronie, a następnie dodaj pokazane atrybuty data do każdego klikalnego elementu (przycisk, link, div), który ma otwierać okno rezerwacji.
embed-snippet = Fragment kodu
embed-loading = Ładowanie…
embed-preview = Podgląd na żywo
embed-preview-back = wróć do podglądu
embed-preview-floating-hint = Kliknij przycisk, aby zasymulować okno rezerwacji
embed-preview-element-hint = Przykładowe wyzwalacze — na swojej stronie dodaj atrybuty data z kodu do dowolnego elementu. Kliknij którykolwiek, aby wypróbować okno:
embed-preview-text-link = lub kliknij ten link tekstowy
embed-snippet-attr-comment = Dodaj te atrybuty do dowolnego klikalnego elementu na swojej stronie:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date }, { $start } – { $end }
base-impersonating = Podszywasz się pod { $name }
slots-rescheduling-banner = Zmiana terminu: { $title } (obecnie { $date }, { $time })
slots-invite-required-title = Rezerwacja wymaga linku z zaproszeniem
team-settings-slug-url = Używane w adresie URL zespołu: { $url }
team-event-type-no-teams = Nie ma jeszcze żadnych zespołów.
team-event-type-not-team-admin = Nie jesteś administratorem żadnego zespołu.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = Integracja z Kalendarzem Google nie jest skonfigurowana. Poproś administratora o ustawienie danych OAuth2 Google w panelu administracyjnym.
google-error-no-base-url = Publiczny bazowy adres URL nie jest skonfigurowany. Ustaw go przez zmienną środowiskową CALRS_BASE_URL lub w panelu administracyjnym w sekcji Ustawienia systemowe, zanim użyjesz procesów OAuth2.
google-error-authorization = Autoryzacja Google nie powiodła się: { $error }
google-error-token-exchange = Wymiana tokenu nie powiodła się: { $error }
google-error-account-email = Nie udało się pobrać adresu e-mail konta Google: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = Nieprawidłowy adres URL kanału: { $error }
admin-resource-feed-check-failed = Sprawdzenie kanału nie powiodło się: { $error }
admin-resource-caldav-invalid = Nieprawidłowy adres URL CalDAV: { $error }
admin-resource-credentials-failed = Nie udało się zapisać danych logowania: { $error }
admin-resource-added = Dodano zasób „{ $name }”. Wydarzenia w pamięci podręcznej: { $count }.
admin-resource-updated = Zaktualizowano zasób. Wydarzenia w pamięci podręcznej: { $count }.
admin-resource-deleted = Usunięto zasób.
admin-resource-not-found = Nie znaleziono zasobu.
admin-resource-synced = Zsynchronizowano kanał. Wydarzenia w pamięci podręcznej: { $count }.
admin-resource-sync-error = Synchronizacja nie powiodła się: { $error }
admin-resource-no-caldav-url = Nie skonfigurowano adresu URL CalDAV i nie udało się go wyprowadzić z adresu URL kanału.
admin-resource-no-write-credentials = Brak danych do zapisu (brak konta usługi, a żaden członek, który wyraził zgodę, nie ma pasującego źródła kalendarza).
admin-resource-write-passed = Test zapisu zakończony powodzeniem dla { $user } (utworzono: { $created }, usunięto: { $cleaned }).
admin-resource-write-verified = potwierdzono
admin-resource-write-unverified = niepotwierdzono
admin-resource-write-check-calendar = sprawdź kalendarz zasobu
admin-resource-write-failed = Test zapisu nie powiódł się. Ostatni błąd: { $error }
admin-base-url-invalid = Bazowy adres URL musi być bezwzględnym adresem http(s), np. https://cal.example.com
admin-company-link-invalid = Link firmowy musi zaczynać się od http:// lub https://
admin-smtp-host-required = Host SMTP jest wymagany.
admin-smtp-from-invalid = Podaj prawidłowy adres e-mail nadawcy.
admin-smtp-port-invalid = Port SMTP musi być liczbą od 1 do 65535.
admin-smtp-tls-invalid = Tryb TLS musi mieć wartość „starttls”, „tls” lub „none”.
admin-smtp-password-required = Przy pierwszej konfiguracji SMTP wymagane jest hasło.
admin-sms-switch-needs-secret = Zmiana bramki SMS wymaga podania danych uwierzytelniających tej bramki.
admin-sms-settings-invalid = Ustawienia SMS: { $error }.
admin-sms-sender-format = Numeryczny nadawca SMS musi być w formacie międzynarodowym, np. +48512345678.
admin-sms-not-configured = SMS nie jest skonfigurowany.
admin-sms-load-failed = Nie udało się wczytać konfiguracji SMS.
admin-sms-check-accepted = Bramka zaakceptowała dane uwierzytelniające.
admin-sms-bad-number = Ten numer telefonu nie nadaje się do użycia.
admin-sms-test-body = Wiadomość testowa calrs. Twoja bramka SMS działa.
admin-sms-test-accepted = Bramka przyjęła wiadomość testową.
admin-sms-test-over-cap = Osiągnięto dzienny limit SMS-ów, więc wiadomość testowa nie została wysłana. Wiadomości testowe liczą się do dziennego limitu jak wszystkie inne.
admin-sms-test-ledger-failed = Nie udało się zapisać zużycia SMS-ów, więc wiadomość testowa nie została wysłana.

## Local multi-factor authentication

mfa-title = Uwierzytelnianie dwuskładnikowe
mfa-invalid = Weryfikacja nie powiodła się. Sprawdź hasło lub kod. Każdego kodu możesz użyć tylko raz; w razie potrzeby poczekaj na nowy. Po zbyt wielu próbach odczekaj 15 minut. Jeśli konfiguracja wygasła, zacznij od nowa.
mfa-restart = Wróć do logowania
mfa-manage = Zarządzaj uwierzytelnianiem dwuskładnikowym
mfa-recovery-help = Zapisz te kody odzyskiwania w bezpiecznym miejscu. Są wyświetlane tylko raz. Każdy kod jednorazowo zastępuje kod z aplikacji. Nowe kody zastępują wszystkie poprzednie.
mfa-continue = Przejdź do panelu
mfa-continue-consent = Przejdź do strony zatwierdzenia
mfa-enabled = Uwierzytelnianie dwuskładnikowe jest włączone.
mfa-disabled = Uwierzytelnianie dwuskładnikowe jest wyłączone.
mfa-required-help = Twój administrator wymaga uwierzytelniania dwuskładnikowego dla kont lokalnych. Nie możesz go wyłączyć.
mfa-code = Kod z aplikacji lub kod odzyskiwania
mfa-regenerate = Wygeneruj nowe kody odzyskiwania
mfa-disable = Wyłącz uwierzytelnianie dwuskładnikowe
mfa-enable = Skonfiguruj uwierzytelnianie dwuskładnikowe
mfa-changes-help = Zmiany wymagają hasła. Wyłączenie uwierzytelniania lub wymiana kodów wymaga też kodu i wylogowuje pozostałe sesje.
mfa-back = Wróć do ustawień
mfa-setup-help = Zeskanuj ten kod QR aplikacją uwierzytelniającą lub wpisz poniższy klucz ręcznie. Wpisz sześciocyfrowy kod, aby zakończyć konfigurację. Konfiguracja wygasa po 10 minutach.
mfa-qr-alt = Kod QR do konfiguracji aplikacji
mfa-login-help = Wpisz kod z aplikacji uwierzytelniającej lub jeden z zapisanych kodów odzyskiwania. To logowanie wygasa po 10 minutach.
mfa-totp-code = Sześciocyfrowy kod z aplikacji
mfa-verify = Zweryfikuj
mfa-policy-help = Ta zasada dotyczy kont lokalnych. SSO korzysta z MFA dostawcy tożsamości. Lokalni administratorzy muszą skonfigurować MFA przed zmianą tej zasady. Wymaganie MFA wylogowuje lokalne sesje bez weryfikacji MFA i wymusza konfigurację przy następnym logowaniu.
mfa-policy = Zasada MFA dla kont lokalnych
mfa-optional = Opcjonalne
mfa-required = Wymagane
mfa-save-policy = Zapisz zasadę MFA

# First day of the week (#330)
week-start-label = Pierwszy dzień tygodnia
week-start-inherit-site = Użyj ustawienia witryny
week-start-inherit-owner = Użyj ustawienia właściciela

## Booking directory and personal favorites

directory-title = Katalog spotkań
directory-help = Znajdź link do spotkania współpracownika lub zespołu. Dodaj często udostępniane spotkania do ulubionych, aby mieć je na pulpicie.
directory-search = Szukaj według osoby, zespołu lub tytułu spotkania
directory-find = Szukaj
directory-favorites-only = Tylko ulubione
directory-favorites = Ulubione spotkania
directory-browse = Przeglądaj katalog
directory-generate = Wygeneruj link zaproszenia
directory-invite-help = Zaproszenie jednorazowe, ważne przez 7 dni.
directory-add = Dodaj { $title } do ulubionych
directory-remove = Usuń { $title } z ulubionych
directory-added = Dodano do ulubionych.
directory-removed = Usunięto z ulubionych.
directory-error = Nie udało się wykonać tej czynności. Odśwież stronę i spróbuj ponownie.
directory-manual-copy = Skopiuj ten link ręcznie:
directory-empty = Nie znaleziono spotkań. Spróbuj innego wyszukiwania.
directory-favorites-empty = Nie znaleziono ulubionych. Dodaj spotkania do ulubionych w katalogu, aby zobaczyć je tutaj.
directory-with-hosts = Prowadzący: { $names }

microsoft-calendar-title = Kalendarz Microsoft 365 / Outlook.com
microsoft-calendar-help = Połącz kalendarz Microsoft za pomocą zgody delegowanej. Konto Microsoft może różnić się od konta logowania do calrs. Dla lokalnego Exchange użyj EWS poniżej.
microsoft-calendar-connect = Połącz kalendarz Microsoft
microsoft-calendar-unconfigured = Administrator musi najpierw skonfigurować aplikację Microsoft.
microsoft-admin-help = Zarejestruj aplikację internetową z dokładnie tym adresem URI przekierowania. Poproś o uprawnienia delegowane Calendars.ReadWrite, User.Read i offline_access, nie uprawnienia aplikacji. Każdy użytkownik łączy własne konto. Przepływy niejawne ani klienta publicznego nie są potrzebne.
microsoft-tenant-label = Dzierżawa Microsoft
microsoft-tenant-help = common celowo zezwala na konta służbowe, szkolne i osobiste, jeśli rejestracja aplikacji obsługuje obie kategorie. Użyj organizations dla kont służbowych/szkolnych, consumers dla osobistych lub identyfikatora UUID dzierżawy / zweryfikowanej domeny, aby ograniczyć dostęp.
microsoft-admin-save = Zapisz ustawienia Microsoft
microsoft-error-impersonation = Nie możesz połączyć kalendarza Microsoft podczas korzystania z konta innego użytkownika.
microsoft-error-start = Nie udało się rozpocząć autoryzacji Microsoft. Sprawdź konfigurację aplikacji, publiczny adres HTTPS i czy to źródło należy do twojego konta.
microsoft-error-state = Stan autoryzacji Microsoft jest nieprawidłowy, wygasł, został już użyty lub zmieniła się twoja sesja. Rozpocznij łączenie ponownie.
microsoft-error-consent = Autoryzacja Microsoft nie została ukończona. Spróbuj ponownie i zezwól na odczyt i zapis kalendarza, dostęp do profilu oraz dostęp offline.
microsoft-error-connect = Nie udało się połączyć kalendarza Microsoft. Sprawdź ustawienia i uprawnienia. Aby połączyć ponownie, wybierz pierwotne konto Microsoft; dla innego konta dodaj nowe źródło.
microsoft-error-sync = Konto Microsoft jest połączone, ale synchronizacja nie powiodła się. Sprawdź, czy konto ma kalendarz Exchange Online lub Outlook.com. Wróć do źródeł kalendarza i ponów synchronizację lub połączenie.
microsoft-error-selection = Konto Microsoft jest połączone, ale nie udało się wczytać wyboru kalendarza. Wróć do źródeł kalendarza.
microsoft-error-settings = Ustawienia Microsoft nie zostały zapisane. Sprawdź UUID klienta, dzierżawę i dostęp do bazy danych. Puste pole sekretu zachowuje dotychczasowy sekret.
microsoft-error-heading = Kalendarz Microsoft nie został połączony
microsoft-error-settings-heading = Ustawienia Microsoft nie zostały zapisane
microsoft-error-back-admin = Wróć do panelu administracyjnego
source-test-microsoft-ok = Połączenie z kalendarzem Microsoft działa.
source-test-microsoft-failed = Nie udało się połączyć z kalendarzem Microsoft. Sprawdź dostęp do kalendarza lub połącz ponownie.
source-test-microsoft-credentials = Nie udało się wczytać danych logowania kalendarza Microsoft. Połącz ponownie swoje konto.
microsoft-callback-needs-https = Ustaw publiczny bazowy adres URL na źródło HTTPS bez ścieżki, aby zobaczyć adres zwrotny do zarejestrowania.
source-form-backend-ews = Microsoft Exchange lokalny (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Zarządzane przez admina
sources-admin-managed-title = Udostępnione przez administratora
sources-locked-notice = Administrator zarządza Exchange centralnie. Dodawanie kolejnych źródeł kalendarza jest wyłączone.
sources-locked-by-admin = Administrator wyłączył dodawanie osobistych źródeł kalendarza. Twój kalendarz Exchange jest zarządzany centralnie.
sources-managed-no-edit = To źródło kalendarza zostało udostępnione przez administratora i nie można go edytować.
sources-managed-no-remove = To źródło kalendarza zostało udostępnione przez administratora i nie można go usunąć.
sources-managed-global-disabled = To źródło jest zarządzane przez administratora, ale globalny Exchange jest wyłączony.
admin-ews-title = Exchange (EWS): globalne podszywanie się (impersonation)
admin-ews-help = Skonfiguruj jeden punkt końcowy Exchange Web Services oraz konto usługi z rolą RBAC <code>ApplicationImpersonation</code>. Kalendarz każdego użytkownika jest wtedy odczytywany przez podszywanie się, bez podawania poświadczeń. PowerShell w Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@twojadomena</code>.
admin-ews-endpoint = Punkt końcowy
admin-ews-managed-count = Zarządzane źródła:
admin-ews-enable = Włącz globalny Exchange z podszywaniem się
admin-ews-url = Adres URL punktu końcowego EWS
admin-ews-username = Nazwa użytkownika konta usługi
admin-ews-password = Hasło konta usługi
admin-ews-password-keep = (zostaw puste, aby zachować obecne)
admin-ews-password-unchanged = (bez zmian)
admin-ews-password-placeholder = hasło konta usługi
admin-ews-domain = Domena skrzynek
admin-ews-optional = (opcjonalnie)
admin-ews-domain-help = Wypełnij oba pola, gdy adresy znane calrs (UPN w AD, e-mail z OIDC) są w innej domenie niż skrzynki Exchange. Przepisywany jest tylko adres dokładnie w domenie użytkowników, z zachowaniem części lokalnej: <code>alice@example.local</code> → <code>alice@example.com</code>. Adresy z każdej innej domeny są używane bez zmian. Zostaw oba puste, aby używać adresu calrs każdego użytkownika bez zmian.
admin-ews-auto = Automatycznie udostępnij wszystkim użytkownikom (obecnym + przyszłym)
admin-ews-auto-help = Po zaznaczeniu każdy aktywny użytkownik z zaufanym adresem otrzymuje zarządzane źródło Exchange: konta utworzone przez calrs user create, konta SSO, których e-mail zweryfikował dostawca tożsamości, oraz adresy potwierdzone poniżej. Zapis uruchamia operację od razu.
admin-ews-lock = Zablokuj zwykłym użytkownikom dodawanie własnych źródeł kalendarza
admin-ews-lock-help = Administratorów blokada nie dotyczy. Źródła dodane już przez użytkowników pozostają, dopóki ich nie usuniesz.
admin-ews-disable-note = Gdy funkcja jest wyłączona, źródła zarządzane zostają, ale nie są synchronizowane i żadna rezerwacja nie jest do nich zapisywana. Ponowne włączenie je wznawia.
admin-ews-remove = Usuń źródła zarządzane i wyczyść hasło konta usługi
admin-ews-remove-confirm = Usunąć wszystkie zarządzane źródła Exchange, wraz z kalendarzami i zajętymi terminami zapisanymi z nich przez calrs, oraz zapisane hasło konta usługi? Globalny Exchange zostanie wyłączony. Rezerwacje już zapisane w skrzynkach pocztowych pozostaną tam.
admin-ews-notice-removed = Usunięte źródła zarządzane: { $count }. Hasło konta usługi zostało wyczyszczone, a globalny Exchange jest wyłączony. Rezerwacje już zapisane w skrzynkach pocztowych pozostają tam.
admin-ews-notice-https-required = Punkt końcowy EWS musi używać https://: hasło konta usługi jest wysyłane z każdym żądaniem. Nic nie zostało zapisane.
admin-ews-notice-password-cleared = Ustawienia zapisane. Zmienił się punkt końcowy lub konto usługi, więc zapisane hasło zostało wyczyszczone: trzeba je wpisać ponownie, aby globalny Exchange działał.
admin-ews-notice-source-removed = Źródło zarządzane usunięte wraz z zapisanymi kalendarzami i zajętymi terminami.
admin-ews-row-remove = Usuń
admin-ews-row-remove-confirm = Usunąć zarządzane źródło Exchange użytkownika { $email } wraz z zapisanymi kalendarzami i zajętymi terminami? Automatyczne udostępnianie utworzy je ponownie przy następnym zapisie, potwierdzeniu lub logowaniu SSO; zawieszenie konta temu zapobiega.
admin-ews-trust-no-mailbox = brak (adres nie wskazuje żadnej skrzynki)
admin-ews-notice-selections-reset = Skrzynka czytana przez niektóre źródła zarządzane się zmieniła, więc ich kalendarze są wykrywane ponownie. Typy wydarzeń ze zresetowanym wyborem kalendarzy: { $count } (lista w dzienniku serwera).
admin-ews-notice-reconfirm = Zastąpienie domeny przypisuje teraz niektóre potwierdzone adresy do innej skrzynki. Adresy do ponownego potwierdzenia: { $count } (lista poniżej).
admin-ews-row-taken-over = Przejęte od { $user } dnia { $when }
admin-ews-notice-trust-changed = Niczego nie potwierdzono: adres tego konta lub skrzynka, którą otwiera, zmieniły się od wyświetlenia strony. Sprawdź listę ponownie.
sources-managed-user-untrusted = To źródło jest zarządzane przez administratora, ale adres konta nie został jeszcze potwierdzony, więc nie jest synchronizowane.
sources-managed-user-suspended = To źródło jest zarządzane przez administratora, ale konto jest wyłączone, więc nie jest synchronizowane.
admin-ews-save = Zapisz ustawienia EWS
admin-ews-save-provision = Zapisz i udostępnij teraz wszystkim użytkownikom
admin-ews-status-title = Stan synchronizacji według użytkownika
admin-ews-status-summary = Synchronizuje się { $ok } z { $total } zarządzanych skrzynek. Użytkownik bez skrzynki Exchange (np. lokalne konto administratora) zawsze będzie pokazywał błąd. To normalne.
admin-ews-col-user = Użytkownik
admin-ews-col-mailbox = Skrzynka
admin-ews-col-last-sync = Ostatnia synchronizacja
admin-ews-col-status = Stan
admin-ews-row-disabled = wyłączone
admin-ews-row-synced = Zsynchronizowano
admin-ews-row-never = Nigdy nie synchronizowano
admin-ews-row-no-mailbox = Brak skrzynki Exchange
admin-ews-notice-saved = Ustawienia Exchange zapisane.
admin-ews-notice-provisioned = Ustawienia Exchange zapisane. Utworzone źródła zarządzane: { $count }.
admin-ews-notice-invalid-url = Adres URL punktu końcowego EWS jest nieprawidłowy (tylko http(s), bez adresów prywatnych spoza listy dozwolonych). Nic nie zapisano.
admin-ews-notice-incomplete = Aby włączyć globalny Exchange, podaj adres URL punktu końcowego, konto usługi i jego hasło. Nic nie zapisano.
admin-ews-notice-provision-failed = Ustawienia zapisane, ale udostępnianie zarządzanych źródeł nie powiodło się. Sprawdź log serwera.
admin-ews-registration-warning = Rejestracja jest otwarta. Tak utworzone konta nigdy nie otrzymują zarządzanego źródła Exchange, nawet przez „udostępnij teraz wszystkim użytkownikom”: nic nie dowodzi, że adres należy do nich. Aby dać któremuś skrzynkę, potwierdź jego adres poniżej lub uruchom calrs user trust-email, gdy wiesz, że należy do tej osoby.
admin-ews-from-domain = Domena użytkowników
admin-ews-notice-override-domains = Zastąpienie domeny wymaga obu domen, każda jako zwykła domena, np. example.com: tej, którą logują się twoi użytkownicy, i domeny ich skrzynek. Nic nie zostało zapisane.
admin-ews-notice-trusted = Adres potwierdzony. Gdy globalny Exchange jest włączony, zarządzane źródło użytkownika jest tworzone teraz: zobacz tabelę stanu.
admin-ews-row-suspended = Konto wyłączone: bez synchronizacji
admin-ews-row-untrusted = Adres niepotwierdzony: bez synchronizacji
admin-ews-row-conflict = Nie udostępniono: źródło innego użytkownika już czyta tę skrzynkę
admin-ews-trust-title = Adresy do potwierdzenia
admin-ews-trust-help = Te aktywne konta w dozwolonych domenach mają adres, za który nikt nie poręczył (rejestracja otwarta lub konto sprzed tej kontroli), więc nie otrzymują zarządzanego źródła Exchange. Potwierdź adres tylko wtedy, gdy wiesz, że należy do tej osoby: po potwierdzeniu calrs czyta dla niej kalendarz tej skrzynki.
admin-ews-trust-confirm = Potwierdź
admin-ews-search = Szukaj według użytkownika lub skrzynki
admin-ews-no-match = Żadna zarządzana skrzynka ani adres do potwierdzenia nie pasuje do wyszukiwania.
admin-ews-conflicts-more = Skrzynka używana już przez innego użytkownika: wyświetlono { $shown } z { $total }.
admin-ews-http-warning = Punkt końcowy używa http://: hasło konta usługi jest wysyłane bez szyfrowania. Lepiej użyj https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Nieobecności
time-off-page-title = Nieobecności
time-off-heading = Nieobecności
time-off-subtitle = Okresy, w których nie przyjmujesz rezerwacji. Stosują się do nich wszystkie typy wydarzeń, które prowadzisz, osobiste i zespołowe. Goście widzą tylko, że te terminy są niedostępne.
time-off-upcoming = Zaplanowane
time-off-empty = Brak zaplanowanych nieobecności.
time-off-kept-notice = Rezerwacje już dokonane w danym okresie pozostają: dodanie nieobecności niczego nie odwołuje. W razie potrzeby odwołaj je lub przełóż w Rezerwacjach.
time-off-pending-notice = Prośby czekające na twoje zatwierdzenie w danym okresie nie mogą już zostać zatwierdzone: odrzuć je albo najpierw usuń nieobecność.
time-off-in-progress = Trwa
time-off-entered-in = Wprowadzono w strefie { $timezone }
time-off-delete = Usuń
time-off-delete-confirm = Usunąć tę nieobecność? Jej terminy znów będzie można rezerwować.
time-off-add-heading = Dodaj nieobecność
time-off-from = Od
time-off-to = Do
time-off-time-optional = Godzina (opcjonalnie)
time-off-times-help = Zostaw godziny puste, aby zablokować całe dni, łącznie z obiema datami. Godziny są w twojej strefie czasowej, { $timezone }.
time-off-label = Notatka (opcjonalnie)
time-off-label-help = Widzisz ją tylko ty, tutaj i w Diagnostyce. Goście i członkowie zespołu nigdy jej nie widzą.
time-off-team-admins-notice = Administratorzy twoich zespołów i administratorzy instancji widzą daty i godziny twoich nieobecności, nigdy notatkę.
time-off-add-submit = Dodaj nieobecność
time-off-added = Nieobecność dodana.
time-off-deleted = Nieobecność usunięta.
time-off-range = Od { $start } do { $end }
time-off-at = { $date }, { $time }
time-off-same-day = { $date }, od { $start } do { $end }
time-off-from-time = { $date }, od { $time }
time-off-until-time = { $date }, do { $time }
time-off-impersonating = Oglądasz tę stronę jako { $name }. Nieobecności są tu dla ciebie tylko do odczytu, a notatki są ukryte.
time-off-error-date = Wpisz daty jako RRRR-MM-DD, a godziny jako GG:MM.
time-off-error-order = Koniec musi być po początku.
time-off-error-too-long = Okres może trwać najwyżej rok.
time-off-error-past = Ten okres już się zakończył.
time-off-error-label = Notatka może mieć najwyżej 200 znaków.
time-off-error-too-many = Masz już zaplanowanych 100 okresów. Usuń część, zanim dodasz kolejne.
time-off-hint = Aby zablokować daty we wszystkich typach wydarzeń naraz, użyj strony { $link }.
troubleshoot-label-time-off = Nieobecność
troubleshoot-legend-time-off = Nieobecność

directory-all-favorites = Wszystkie ulubione
pager-label = Strony
pager-range = Od { $from } do { $to } z { $total }
pager-previous = Poprzednia
pager-next = Następna
admin-users-search = Szukaj
admin-figures-cached = Dane o rezerwacjach obliczone { $seconds } s temu.

# OAuth connection consent (templates/auth/consent.html)
oauth-title = Połącz aplikację
oauth-intro = Zezwolić tej aplikacji na dostęp do calrs jako { $email }? Nazwę podaje jej twórca. Sprawdź adres powrotu przed zatwierdzeniem.
oauth-events = Odczytywanie dostępnych dla ciebie typów wydarzeń
oauth-blocks = Odczytywanie zajętych terminów w twoim kalendarzu
oauth-invites = Tworzenie linków zaproszeń z twoimi uprawnieniami
oauth-allow = Zezwól na dostęp
oauth-deny = Odmów

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = Połączone aplikacje
apps-heading = Połączone aplikacje
apps-subtitle = Aplikacje, którym pozwolono działać w Twoim imieniu, np. asystenci AI połączeni przez MCP. Cofnięcie dostępu działa natychmiast.
apps-approved = Zatwierdzono { $date }
apps-last-used = Ostatnio użyto { $date }
apps-never-used = Jeszcze nieużywana
apps-revoke = Cofnij dostęp
apps-revoke-confirm = Cofnąć dostęp dla { $name }? Aby połączyć się ponownie, aplikacja będzie wymagała nowego zatwierdzenia.
apps-revoked = Dostęp cofnięty.
apps-empty = Brak połączonych aplikacji. Klient MCP prosi o Twoje zatwierdzenie przy pierwszym połączeniu.
oauth-slots = Odczyt dostępnych terminów typów wydarzeń, którymi zarządzasz
oauth-bookings-read = Odczyt rezerwacji, których jesteś gospodarzem, z danymi gości
oauth-bookings-write = Rezerwowanie, odwoływanie i przekładanie w typach wydarzeń, którymi zarządzasz, z e-mailami do gości
oauth-api-closed = Ta aplikacja chce korzystać z REST API, z którego na tej instancji mogą korzystać tylko administratorzy. Nie można jej zatwierdzić.
api-tokens-page-title = Tokeny API
api-tokens-heading = Tokeny API
api-tokens-subtitle = Tokeny, którymi twoje własne skrypty wywołują REST API calrs w twoim imieniu. Token działa, dopóki nie wygaśnie albo go nie cofniesz.
api-tokens-not-allowed = Na tej instancji tylko administratorzy mogą tworzyć tokeny API.
api-tokens-new = Nowy token
api-tokens-name = Nazwa
api-tokens-name-hint = Do czego służy, np. Synchronizacja CRM
api-tokens-scopes = Uprawnienia
api-tokens-expiry = Wygasa
api-tokens-expiry-7 = Za 7 dni
api-tokens-expiry-30 = Za 30 dni
api-tokens-expiry-90 = Za 90 dni
api-tokens-expiry-365 = Za rok
api-tokens-expiry-never = Nigdy
api-tokens-create = Utwórz token
api-tokens-created = Skopiuj ten token teraz: zostanie pokazany tylko raz.
api-tokens-created-on = Utworzony { $date }
api-tokens-expires-on = Wygasa { $date }
api-tokens-never-expires = Nigdy nie wygasa
api-tokens-revoke-confirm = Cofnąć { $name }? Skrypty, które go używają, od razu przestaną działać.
api-tokens-revoked = Token cofnięty.
api-tokens-empty = Nie ma jeszcze żadnego tokenu API.
api-tokens-error-name = Nadaj tokenowi nazwę o długości najwyżej 100 znaków.
api-tokens-error-scope = Wybierz co najmniej jedno uprawnienie.
api-tokens-error-limit = Masz już 20 tokenów. Najpierw cofnij jeden.
api-tokens-docs = Sposób użycia tokenu opisuje rozdział REST API w dokumentacji calrs.
api-docs-title = Dokumentacja API
api-docs-subtitle = Wszystkie endpointy REST API calrs, opisane przez tę instancję.
api-docs-closed = Na tej instancji z REST API mogą korzystać tylko administratorzy.
api-docs-try = Aby wypróbować zapytanie, wybierz Authorize i wklej osobisty token dostępu. Ta strona nigdy nie wysyła twojej sesji do API.
api-docs-tokens = Tokeny API
api-docs-spec = Dokument OpenAPI (JSON)
api-docs-guide = Przewodnik po REST API
api-docs-noscript = Interaktywna dokumentacja wymaga JavaScriptu. Dokument OpenAPI opisuje to samo API.
admin-api-tokens = Tokeny API
admin-api-tokens-allow-all = Pozwól wszystkim użytkownikom korzystać z REST API
admin-api-tokens-allow-all-help = Domyślnie wyłączone: tylko administratorzy mogą tworzyć osobiste tokeny dostępu lub łączyć aplikacje z REST API przez OAuth, bo jedno i drugie odczytuje dane gości. Wyłączenie wstrzymuje tokeny i aplikacje API innych użytkowników do czasu ponownego włączenia. Nie dotyczy to klientów MCP.
admin-revoke-apps = Cofnij dostęp połączonych aplikacji ({ $count })

# Write destination per event type (#47)
etf-write-destination = Zapisuj potwierdzone rezerwacje w
etf-write-destination-default = Domyślnie (ustawienie źródła)
etf-write-destination-help = Tylko dla tego typu wydarzenia. Domyślnie trafiają do kalendarza zapisu każdego z twoich źródeł. W typie wydarzenia zespołu dotyczy to tylko rezerwacji, które prowadzisz.
etf-write-destination-team = Każdy członek sam wybiera, gdzie zapisywane są prowadzone przez niego rezerwacje (strona { $link }).
sources-destinations-heading = Rezerwacje według typu wydarzenia
sources-destinations-help = Wybierz kalendarz, w którym zapisywane są potwierdzone rezerwacje każdego typu wydarzenia. W typie wydarzenia zespołu dotyczy to rezerwacji, które prowadzisz; pozostali członkowie wybierają własny. Rezerwacje już zapisane przenoszą się przy następnym zapisie: przełożeniu, zatwierdzeniu, ponownej próbie lub przejęciu.
sources-destinations-saved = Zapisano. Nowe rezerwacje trafiają do wybranych tutaj kalendarzy.
write-destination-not-yours = Nic nie zapisano: wybierz jeden z własnych kalendarzy, dla typu wydarzenia, który prowadzisz.
write-destination-unavailable = { $name } (niedostępny)
write-destination-refused = Ten kalendarz odrzucił ostatnią rezerwację ({ $error }), więc zapisano ją według ustawienia źródła. Następna rezerwacja spróbuje ponownie.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Webhooki
webhooks-back = Wróć do typów wydarzeń
webhooks-subtitle = calrs wysyła podpisaną wiadomość JSON na te adresy, gdy rezerwacja zostanie utworzona, zgłoszona, zatwierdzona, odrzucona, wygaśnie, zostanie anulowana lub przeniesiona.
webhooks-not-allowed = Na tej instancji webhooki są dostępne tylko dla administratorów.
webhooks-endpoints = Adresy docelowe
webhooks-empty = Nie ma jeszcze webhooków. Dodaj jeden poniżej, aby calrs powiadamiał inny system o Twoich rezerwacjach.
webhooks-scope = Wysyłaj zdarzenia dla
webhooks-scope-personal = Wszystkie moje osobiste typy wydarzeń
webhooks-scope-event-type = Typ wydarzenia: { $title }
webhooks-scope-team-event-type = Typ wydarzenia: { $title } ({ $team })
webhooks-added-by = Dodane przez: { $name }
webhooks-state-off = Wyłączony
webhooks-never-sent = Jeszcze nic nie wysłano
webhooks-state-ok = Ostatnie doręczenie udane
webhooks-state-failing = Ostatnie doręczenie nieudane
webhooks-queued =
    { $count ->
        [one] 1 doręczenie czeka na ponowną próbę
        [few] { $count } doręczenia czekają na ponowną próbę
        [many] { $count } doręczeń czeka na ponowną próbę
       *[other] { $count } doręczenia czeka na ponowną próbę
    }
webhooks-gave-up =
    { $count ->
        [one] 1 doręczenie porzucone po wszystkich próbach
        [few] { $count } doręczenia porzucone po wszystkich próbach
        [many] { $count } doręczeń porzuconych po wszystkich próbach
       *[other] { $count } doręczenia porzucone po wszystkich próbach
    }
webhooks-send-test = Wyślij test
webhooks-enable = Włącz
webhooks-disable = Wyłącz
webhooks-delete = Usuń
webhooks-delete-confirm = Usunąć ten webhook? Oczekujące doręczenia zostaną odrzucone.
webhooks-edit = Edytuj
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Sekret podpisu
webhooks-secret-hint = (co najmniej { $min } znaków, podpisuje każde żądanie, nie będzie już wyświetlany)
webhooks-save = Zapisz
webhooks-add = Dodaj webhook
webhooks-add-submit = Dodaj webhook
webhooks-privacy-note = Każda wiadomość zawiera imię i nazwisko, e-mail, numer telefonu i notatki gościa. Wysyłaj ją tylko do systemu, któremu powierzasz te dane.
webhooks-notice-created = Dodano webhook. Użyj „Wyślij test”, aby sprawdzić, czy dociera.
webhooks-notice-updated = Zapisano webhook.
webhooks-notice-deleted = Usunięto webhook.
webhooks-notice-enabled = Włączono webhook.
webhooks-notice-disabled = Wyłączono webhook. Oczekujące doręczenia zostały odrzucone.
webhooks-notice-test-ok = Test doręczony: adres docelowy odpowiedział statusem 2xx.
webhooks-error-url = Podaj pełny adres URL, na przykład https://hooks.example.com/calrs.
webhooks-error-https = Adres URL musi zaczynać się od https://. Zwykłe http działa tylko dla hosta z listy dozwolonych hostów prywatnych.
webhooks-error-credentials = Usuń nazwę użytkownika i hasło z adresu URL: calrs uwierzytelnia sekret podpisu.
webhooks-error-secret = Sekret podpisu musi mieć od 16 do 256 znaków.
webhooks-error-scope = Nie możesz dodać webhooka do tego typu wydarzenia.
webhooks-error-limit = Ten zakres ma już maksymalną liczbę 10 webhooków.
webhooks-error-test = Test nie został doręczony. Przyczyna jest widoczna przy webhooku.
admin-webhooks = Webhooki rezerwacji
admin-webhooks-help =
    { $count ->
        [one] Na tej instancji skonfigurowano 1 webhook.
        [few] Na tej instancji skonfigurowano { $count } webhooki.
        [many] Na tej instancji skonfigurowano { $count } webhooków.
       *[other] Na tej instancji skonfigurowano { $count } webhooka.
    }
admin-webhooks-allow-all = Pozwól każdemu użytkownikowi dodawać webhooki
admin-webhooks-allow-all-help = Domyślnie wyłączone: webhook wysyła imiona, adresy e-mail i numery telefonów gości na adres wybrany przez użytkownika, więc tylko administratorzy mogą go dodać. Wyłączenie zatrzymuje webhooki dodane przez innych użytkowników.
admin-webhooks-manage = Zarządzaj swoimi webhookami
webhooks-events = Zdarzenia
webhooks-events-all = Wszystkie zdarzenia
webhooks-event-created = Zarezerwowano (potwierdzone)
webhooks-event-requested = Zgłoszono (czeka na zatwierdzenie)
webhooks-event-confirmed = Zatwierdzono
webhooks-event-declined = Odrzucono
webhooks-event-expired = Wygasło bez odpowiedzi
webhooks-event-cancelled = Anulowano
webhooks-event-rescheduled = Przeniesiono
webhooks-error-events = Wybierz co najmniej jedno zdarzenie.
webhooks-error-test-limit = Zbyt wiele testów w krótkim czasie. Odczekaj kilka minut i spróbuj ponownie.
webhooks-added-by-former = Dodane przez byłego członka
webhooks-signature-help = Każde żądanie jest podpisane: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> to HMAC-SHA256 surowej treści z sekretem podpisu jako kluczem. Treść i kontrole po stronie odbiorcy opisuje strona Webhooki w dokumentacji calrs.
webhooks-state-suspended = Wstrzymany: osoba, która go dodała, nie może już zarządzać tym typem wydarzenia. Przejmij go, aby go wznowić.
webhooks-adopt = Przejmij
webhooks-notice-adopted = Przejęto i wznowiono webhook.
webhooks-event-claimed = Przejęta przez obserwatora
webhooks-error-address = Tego adresu nie można użyć: calrs wysyła tylko na publiczne adresy internetowe, chyba że host jest na liście dozwolonych hostów prywatnych.
webhooks-adopt-help = Przejęcie sprawia, że webhook staje się Twój i zostaje wznowiony. Potwierdź adres, na który wysyła, i ustaw nowy sekret podpisu: osoba, która go dodała, może znać poprzedni. Oczekujące doręczenia zostaną odrzucone.
webhooks-error-not-suspended = Przejąć można tylko wstrzymany webhook.
webhooks-error-new-secret = Adres URL wskazuje teraz na inny host: podaj też nowy sekret podpisu.
webhooks-url-masked-hint = (pełny adres URL widzi tylko osoba, która go dodała: wpisz go ponownie, aby zapisać)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Wybierz jedną opcję
book-question-pick-one = Zaznacz co najmniej jedno pole.
book-question-read-policy = Przeczytaj zasady
book-question-new-tab = (otwiera się w nowej karcie)
answer-yes = Tak
answer-no = Nie
answer-agreed = Zgoda
answer-not-agreed = Brak zgody
answer-you-agreed = Wyrażasz zgodę
answer-you-did-not-agree = Nie wyrażasz zgody
answer-agreed-recorded-by = Zgoda, zapisana przez: { $name }
answer-recorded-for-you-by = Zapisane w twoim imieniu przez: { $name }
bookings-answers = Odpowiedzi
validate-notes-required = Dodaj notatkę dla organizatora.
validate-question-required = Odpowiedz na pytanie „{ $question }”.
validate-question-too-long = Odpowiedź na pytanie „{ $question }” jest za długa.
validate-question-unknown-option = Odpowiedź na pytanie „{ $question }” nie jest jedną z proponowanych opcji.
validate-questions-invalid = Nie udało się odczytać pytań rezerwacji. Odśwież stronę i spróbuj ponownie.
validate-questions-too-many = Typ wydarzenia może zadawać najwyżej { $max } pytań rezerwacji.
validate-question-kind = Pytanie { $position }: ten rodzaj pytania jest niedostępny.
validate-question-kind-change = Pytanie { $position }: zapisane pytanie zachowuje swój rodzaj. Usuń je i dodaj nowe.
validate-question-label-empty = Pytanie { $position }: pytanie jest puste.
validate-question-label-too-long = Pytanie { $position }: pytanie jest za długie (200 znaków, 1000 dla pola wyboru).
validate-question-help-too-long = Pytanie { $position }: tekst pomocy jest za długi (najwyżej 500 znaków).
validate-question-options-few = Pytanie { $position }: podaj co najmniej dwie opcje.
validate-question-options-many = Pytanie { $position }: najwyżej 30 opcji.
validate-question-option-empty = Pytanie { $position }: jedna z opcji jest pusta.
validate-question-option-too-long = Pytanie { $position }: jedna z opcji jest za długa (najwyżej 200 znaków).
validate-question-option-duplicate = Pytanie { $position }: dwie opcje mają ten sam tekst.
validate-question-link = Pytanie { $position }: link do zasad musi być pełnym adresem zaczynającym się od https:// lub http://.
etf-section-booking-form = Formularz rezerwacji
etf-booking-form-help = Goście zawsze podają imię i adres e-mail. Dodaj pytania, których potrzebuje ten typ wydarzenia: goście odpowiadają na nie przy rezerwacji, a odpowiedzi trafiają do ciebie razem z rezerwacją.
etf-notes-mode = Pole notatek
etf-notes-mode-off = Ukryte
etf-notes-mode-optional = Opcjonalne
etf-notes-mode-required = Wymagane
etf-q-empty = Nie ma jeszcze pytań.
etf-q-add = Dodaj pytanie
etf-q-kind = Rodzaj
etf-q-kind-short-text = Krótki tekst
etf-q-kind-long-text = Długi tekst
etf-q-kind-single-choice = Jedna opcja
etf-q-kind-multiple-choice = Kilka opcji
etf-q-kind-checkbox = Pole wyboru
etf-q-label = Pytanie
etf-q-help = Tekst pomocy
etf-q-required = Wymagane
etf-q-options = Opcje
etf-q-option = Opcja %1
etf-q-add-option = Dodaj opcję
etf-q-remove-option = Usuń tę opcję
etf-q-consent = To pole zapisuje zgodę (polityka prywatności, nagrywanie)
etf-q-link = Link do zasad
etf-q-link-help = Opcjonalnie. Wyświetlany pod polem, otwiera się w nowej karcie.
etf-q-in-calendar = Zapisz odpowiedź w wydarzeniu w kalendarzu
etf-q-in-calendar-help = Wyłącz dla odpowiedzi poufnych: każdy, kto może czytać twój kalendarz, by je zobaczył.
etf-q-not-in-calendar = Poza wydarzeniem w kalendarzu
etf-q-consent-word = Zgoda
etf-q-edit = Edytuj
etf-q-done = Gotowe
etf-q-move-up = W górę
etf-q-move-down = W dół
etf-q-remove = Usuń
etf-q-untitled = Pytanie bez tytułu
etf-q-kind-locked = Zapisane pytanie zachowuje swój rodzaj.
etf-q-limit = Najwyżej %1 pytań.
etf-q-preview = Podgląd strony rezerwacji
etf-q-key = Klucz dla webhooków: %1
etf-hint-questions-one = 1 pytanie
etf-hint-questions-other = Pytania: %1
etf-hint-no-questions = Brak pytań

# Language names, for the languages a host speaks (landing.rs).
language-name-en = angielski
language-name-fr = francuski
language-name-de = niemiecki
language-name-es = hiszpański
language-name-it = włoski
language-name-pt = portugalski
language-name-nl = niderlandzki
language-name-pl = polski
language-name-et = estoński
language-name-ar = arabski
language-name-zh = chiński
language-name-ja = japoński
language-name-ko = koreański
language-name-ru = rosyjski
language-name-uk = ukraiński
language-name-sv = szwedzki
language-name-da = duński
language-name-nb = norweski
language-name-fi = fiński
language-name-cs = czeski
language-name-ro = rumuński
language-name-el = grecki
language-name-tr = turecki
language-name-hi = hindi
language-name-he = hebrajski
language-name-hu = węgierski

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Sekcja
etf-section-placeholder = Na początek
etf-section-help = Spotkania z tą samą sekcją są zgrupowane pod nią na stronie publicznej, tak jak ją zapisano.
etf-section-order-link = Zmień kolejność
settings-based-in = Lokalizacja
settings-based-in-placeholder = Paryż, Francja
settings-based-in-help = Miasto lub region, widoczne pod Twoim imieniem na Twojej stronie publicznej.
settings-speaks = Języki, którymi mówisz
settings-speaks-help = Widoczne pod Twoim imieniem na Twojej stronie publicznej, w języku każdego odwiedzającego.
page-order-heading = Kolejność na Twojej stronie
page-order-team-heading = Kolejność na stronie { $team }
page-order-subtitle = Sekcje i spotkania pojawiają się na stronie publicznej w tej kolejności. Sekcję spotkania ustawia się w jego ustawieniach.
page-order-back = Wróć
page-order-empty = Nie ma jeszcze spotkań.
page-order-up = Przenieś wyżej
page-order-down = Przenieś niżej
page-order-section-up = Przenieś { $section } wyżej
page-order-section-down = Przenieś { $section } niżej
page-order-type-up = Przenieś { $title } wyżej
page-order-type-down = Przenieś { $title } niżej
page-order-not-listed = Nie ma go na stronie publicznej (wyłączone, wewnętrzne lub prywatne)
# Lead capture: host dashboard (templates/dashboard_leads.html)

nav-leads = Leady
leads-title = Leady
leads-heading = Leady
leads-purge-note = Automatycznie usuwane po { $days } dniach
leads-intro = Goście, którzy zaczęli wypełniać formularz rezerwacji, ale go nie dokończyli. Aby pojawiały się nowe wpisy, zbieranie musi być włączone globalnie i dla danego typu wydarzenia.
leads-disabled = Zbieranie leadów jest obecnie wyłączone przez administratora.
leads-disabled-admin = Można ją włączyć w <a href="/dashboard/admin" style="color: var(--accent);">panelu administratora</a>.
leads-stat-started = Rozpoczęte
leads-stat-completed = Ukończone
leads-stat-open = Otwarte leady
leads-stat-conversion = Konwersja
leads-col-when = Kiedy
leads-col-event = Typ wydarzenia
leads-col-name = Imię i nazwisko
leads-col-email = E-mail
leads-col-phone = Telefon
leads-col-slot = Termin
leads-col-source = Źródło
leads-contacted = Skontaktowano
leads-uncontact = Cofnij kontakt
leads-mark-contacted = Oznacz jako skontaktowany
leads-mark-not-contacted = Oznacz jako niekontaktowany
leads-archive = Archiwizuj
leads-empty = Brak zarejestrowanych porzuconych rezerwacji.

# Lead capture: slot picker gate (templates/slots.html)

slots-lead-gate-title = Zanim wybierzesz termin
slots-lead-gate-subtitle = Podaj { $host } dane kontaktowe. Zapisujemy je, aby można było się z Tobą skontaktować, nawet jeśli nie dokończysz rezerwacji.
slots-lead-gate-button = Przejdź do terminów

# Lead capture: event type form (templates/event_type_form.html)

event-type-form-lead-capture-heading = Zbieranie leadów
event-type-form-lead-capture-intro = Zapisuje to, co goście wpisują w formularzu rezerwacji przed jego wysłaniem, abyś mógł się odezwać, jeśli go nie dokończą.
event-type-form-lead-capture-admin-disabled = Zbieranie leadów jest obecnie globalnie wyłączone przez administratora.
event-type-form-lead-capture-toggle = Zapisuj częściowe rezerwacje dla tego typu wydarzenia
event-type-form-lead-capture-help = Zapisane dane są przechowywane przez { $days } dni, a następnie automatycznie usuwane.
event-type-form-lead-capture-ack-label = Potwierdzam, że informuję rezerwujących, iż ich dane są zapisywane przed wysłaniem formularza
event-type-form-lead-capture-acknowledged = Potwierdzono { $date }, że goście są informowani.
event-type-form-lead-capture-ack-required = Przed włączeniem zbierania leadów potwierdź, że rezerwujący są informowani.
event-type-form-lead-capture-save-failed = Nie udało się zapisać ustawienia zbierania leadów. Nic nie zostało zmienione.

# Lead capture: admin card and legal notice (templates/admin.html)

admin-legal-heading = Informacje prawne
admin-legal-intro = Link do informacji prawnych lub polityki prywatności. Jest wyświetlany gościom tam, gdzie zbierane są ich dane osobowe.
admin-legal-url-label = Adres URL informacji prawnych
admin-legal-url-help = Publiczny adres URL strony z informacjami prawnymi lub polityką prywatności.
admin-legal-save = Zapisz informacje prawne
admin-legal-mentions-invalid = Adres URL informacji prawnych musi zaczynać się od http:// lub https://.
admin-lead-heading = Zbieranie leadów
admin-lead-intro = Włącza globalnie zapisywanie tego, co goście wpisują w formularzach rezerwacji przed ich wysłaniem. Każdy typ wydarzenia musi również wyrazić zgodę.
admin-lead-enable = Włącz zbieranie leadów globalnie
admin-lead-retention-label = Okres przechowywania
admin-lead-retention-hint = (liczba dni do usunięcia zapisanych leadów)
admin-lead-rgpd-strong = RODO:
admin-lead-rgpd-body = Odpowiadasz za poinformowanie rezerwujących, że ich dane są zapisywane, oraz za udostępnienie informacji prawnych. Zapisane dane są automatycznie usuwane po upływie okresu przechowywania.
admin-lead-save = Zapisz ustawienia zbierania leadów
admin-lead-save-failed = Nie udało się zapisać ustawień zbierania leadów.

# Lead capture: public booking pages footer (templates/base.html)

lead-footer-legal = Twoje dane mogą być zapisywane — informacja o prywatności
lead-notice-summary = Twoje dane mogą być zapisywane
book-lead-capture-notice = To, co wpiszesz na tej stronie, może zostać zapisane przez gospodarza, aby mógł się z Tobą skontaktować, nawet jeśli nie dokończysz rezerwacji. Dane są przechowywane przez { $days } dni, a następnie usuwane.
lead-notice-more = Dowiedz się więcej

# Lead capture: abandoned booking email (src/email/leads.rs)

email-lead-abandoned-subject = Porzucona rezerwacja: { $event }
email-lead-abandoned-heading = Porzucona rezerwacja
email-lead-abandoned-message = Gość zaczął wypełniać jeden z Twoich formularzy rezerwacji, ale go nie dokończył. Jego dane znajdziesz poniżej, abyś mógł się z nim skontaktować.
email-lead-detail-name = Imię i nazwisko:
email-lead-detail-email = E-mail:
email-lead-action-view = Zobacz leady

# Lead capture: views, search and deletion (templates/dashboard_leads.html)

leads-tab-open = Otwarte
leads-tab-completed = Zarezerwowane
leads-tab-archived = Zarchiwizowane
leads-search-placeholder = Imię, e-mail lub telefon
leads-search-button = Szukaj
leads-unarchive = Przywróć
leads-delete = Usuń
leads-delete-confirm = Usunąć tego leada na stałe? Zapisanych danych nie można odzyskać.
leads-empty-search = Żaden lead nie pasuje do tego wyszukiwania.
leads-empty-archived = Brak zarchiwizowanych leadów.
leads-empty-completed = Żaden lead nie zamienił się jeszcze w rezerwację.
leads-delete-all = Usuń wszystkie te
leads-delete-all-confirm = Usunąć na stałe wszystkie leady z tej listy, także te poza pierwszym ekranem? Zapisanych danych nie można odzyskać.

# Lead capture: export, paging, digest and anonymise settings

admin-lead-anonymize = Gdy gość zarezerwuje, wyczyść w leadzie jego imię, e-mail, telefon, notatki i IP (licznik zostaje dla statystyk)
admin-lead-alert-after-label = Powiadom gospodarza po
admin-lead-alert-after-hint = (minuty bez pisania, od 5 do 1440)
admin-lead-digest-label = Grupuj powiadomienia
admin-lead-digest-hint = (minuty między dwoma e-mailami na osobę, od 0 do 1440; 0 wysyła jeden e-mail na leada)
leads-export = Eksportuj CSV
leads-page = Strona { $page } z { $pages }
leads-prev = Poprzednia
leads-next = Następna
leads-anonymised = zanonimizowano
leads-badge-title = Leady do obsłużenia
email-lead-digest-subject = Porzucone rezerwacje: { $count }
email-lead-digest-message = Goście, którzy od Twojego ostatniego e-maila zaczęli rezerwację, ale jej nie dokończyli: { $count }. Ich dane znajdziesz poniżej, abyś mógł się z nimi skontaktować.
email-lead-digest-more = Pozostałe na stronie leadów:
