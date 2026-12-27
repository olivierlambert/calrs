# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Reserva pendiente
confirmed-page-title-booked = Reserva confirmada

confirmed-heading-reschedule-requested = Reprogramación solicitada
confirmed-heading-rescheduled = ¡Reprogramado!
confirmed-heading-pending = Pendiente de confirmación
confirmed-heading-booked = ¡Listo, reservado!

confirmed-subtitle-reschedule-requested = Tu solicitud de reprogramación se ha enviado a { $host }. Recibirás un correo en { $email } una vez que se apruebe.
confirmed-subtitle-rescheduled = Tu reserva ha sido reprogramada. Se ha enviado un correo de confirmación a { $email }.
confirmed-subtitle-pending = Tu solicitud de reserva se ha enviado a { $host }. Recibirás un correo en { $email } una vez que se confirme.
confirmed-subtitle-booked = Se ha enviado un correo de confirmación a { $email }.

confirmed-detail-event = Evento:
confirmed-detail-date = Fecha:
confirmed-detail-time = Hora:
confirmed-detail-with = Con:
confirmed-detail-location = Lugar:
confirmed-detail-notes = Notas:
confirmed-detail-additional-guests = Invitados adicionales:

confirmed-book-another = Reservar otro horario

confirmed-add-to-calendar = Añadir al calendario

# Slot picker (templates/slots.html)

slots-location-video = Videollamada
slots-location-phone = Llamada telefónica
slots-location-google-meet = Google Meet

slots-tz-label = Tu zona horaria
slots-tz-fixed = Horas mostradas en { $tz }
slots-time-format-label = Formato de hora
tz-group-common = Zonas horarias habituales
tz-region-africa = África
tz-region-america = América
tz-region-antarctica = Antártida
tz-region-arctic = Ártico
tz-region-asia = Asia
tz-region-atlantic = Océano Atlántico
tz-region-australia = Australia
tz-region-europe = Europa
tz-region-indian = Océano Índico
tz-region-pacific = Océano Pacífico
slots-offset-note-day = Las horas del %1 están en %2 (cambio de hora el %3).
slots-offset-note-range = Cambio de hora el %1: a partir de entonces, las horas están en %2.

slots-view-month = Vista mensual
slots-view-week = Vista semanal
slots-view-column = Vista en lista

slots-weekday-mon = Lun
slots-weekday-tue = Mar
slots-weekday-wed = Mié
slots-weekday-thu = Jue
slots-weekday-fri = Vie
slots-weekday-sat = Sáb
slots-weekday-sun = Dom

slots-weekday-mon-short = L
slots-weekday-tue-short = M
slots-weekday-wed-short = X
slots-weekday-thu-short = J
slots-weekday-fri-short = V
slots-weekday-sat-short = S
slots-weekday-sun-short = D

slots-select-date = Selecciona una fecha
slots-loading-availability = Cargando disponibilidad...
slots-click-highlighted = Haz clic en una fecha resaltada para ver los horarios disponibles
slots-bookable-range-both = Reservable del { $from } al { $until }
slots-bookable-range-from = Reservable desde el { $from }
slots-bookable-range-until = Reservable hasta el { $until }
slots-no-longer-bookable = Este evento ya no se puede reservar.
slots-no-times-month = No hay horarios disponibles este mes
slots-no-times-day = No hay horarios disponibles este día
slots-no-availability-participants = No se ha encontrado disponibilidad común para todos los participantes este mes
slots-week-more = más

# Booking form (templates/book.html)

book-page-title = Reservar { $title }
book-back-to-times = Volver a los horarios
book-name-label = Tu nombre
book-name-placeholder = Juana Pérez
book-email-label = Correo electrónico
book-email-placeholder = juana@example.com
book-email-invalid = Por favor, introduce una dirección de correo completa, incluido el dominio (p. ej. jane@example.com).
book-notes-label = Notas
book-notes-optional = (opcional)
book-notes-placeholder = ¿Hay algún tema que te gustaría tratar?
book-additional-guests-label = Invitados adicionales
book-additional-guests-hint = (opcional, hasta { $max })
book-add-guest-btn = + Añadir invitado
book-guest-email-placeholder = colega@example.com
book-phone-label = Número de teléfono
book-phone-placeholder = 612 34 56 78
book-phone-help = Los números locales valen; si no empiezas por +, se asume { $country }.
book-phone-optional-consequence = Déjalo vacío si prefieres no recibir mensajes de texto sobre esta reserva.
book-phone-required = Esta reserva requiere un número de teléfono.
book-phone-invalid-title = Número de teléfono no válido
book-phone-invalid = Por favor, introduce un número al que podamos enviar SMS, o deja el campo vacío.
book-phone-country-search = Buscar
book-phone-country-label = Selecciona un país
book-phone-country-none = Ningún país seleccionado
book-phone-country-no-results = Ningún país coincide con esa búsqueda
captcha-label = Verificación de seguridad
captcha-initial-state = Verifique que es humano
captcha-verifying = Verificando...
captcha-solved = Eres humano
captcha-error = Error
captcha-troubleshooting = Solución de problemas
captcha-wasm-disabled = Active WASM para una resolución significativamente más rápida
captcha-verify-aria = Haga clic para verificar que es humano
captcha-verifying-aria = Verificando, por favor espere
captcha-verified-aria = Verificado
captcha-required = Por favor, verifique que es humano
captcha-error-aria = Se ha producido un error, por favor inténtelo de nuevo
book-confirm-button = Confirmar reserva

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Reserva confirmada: { $event }, { $date } a las { $time } ({ $tz }).
sms-cancelled = Reserva cancelada: { $event }, { $date } a las { $time } ({ $tz }).
sms-rescheduled = Reserva movida: { $event } pasa al { $date } a las { $time } ({ $tz }).
sms-reminder = Recordatorio: { $event } empieza el { $date } a las { $time } ({ $tz }).

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Invitado:
common-detail-reason = Motivo:
common-reason-optional = (opcional)
common-close-page = Puedes cerrar esta página.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Cancelar reserva
cancel-heading = Cancelar reserva
cancel-subtitle = Estás a punto de cancelar tu reserva.
cancel-reason-label = Motivo
cancel-reason-placeholder-host = Indícale al organizador el motivo...
cancel-button = Cancelar reserva
cancelled-heading = Reserva cancelada
cancelled-subtitle = Tu reserva se ha cancelado y se ha notificado al organizador.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Rechazar reserva
decline-heading = Rechazar reserva
decline-subtitle = Estás a punto de rechazar esta solicitud de reserva.
decline-reason-placeholder-guest = Indícale al invitado el motivo...
decline-button = Rechazar reserva
declined-heading = Reserva rechazada
declined-subtitle = La reserva se ha rechazado y se ha notificado al invitado.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Aprobar reserva
approve-heading = Aprobar reserva
approve-subtitle = Estás a punto de aprobar esta solicitud de reserva.
approve-button = Aprobar reserva
approved-heading = Reserva aprobada
approved-subtitle = La reserva se ha confirmado y se ha enviado un correo de confirmación a { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Tomar reserva
claim-heading = Tomar reserva
claim-subtitle = Estás a punto de tomar esta reserva. Serás añadido como participante.
claim-assigned-to = Asignada a:
claim-button = Tomar esta reserva
claimed-page-title = Reserva tomada
claimed-heading = Reserva tomada
claimed-subtitle = Has tomado esta reserva. Se ha enviado una invitación de calendario a tu correo.
already-claimed-page-title = Ya tomada
already-claimed-heading = Ya tomada
already-claimed-subtitle = Esta reserva ya ha sido tomada por { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Error en la acción de reserva

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Reprogramar reserva — calrs
host-resched-heading = Reprogramar reserva
host-resched-subtitle = Esto enviará a { $guest } un correo pidiéndole que elija un nuevo horario.
host-resched-currently = Actualmente:
host-resched-button = Enviar solicitud de reprogramación
host-resched-cancel-link = Cancelar

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Confirmar reprogramación
resched-confirm-heading = Confirmar reprogramación
resched-confirm-subtitle = Estás a punto de mover tu reserva a un nuevo horario.
resched-was = Antes:
resched-new = Ahora:
resched-button = Confirmar reprogramación
resched-back-to-picker = Volver al selector de horarios

# Base layout chrome (templates/base.html)

base-loader-checking = Comprobando disponibilidad
base-loader-please-wait = Por favor espera, cargando los datos del calendario...
base-stop-impersonating = Dejar de suplantar
base-theme-toggle = Cambiar de tema
base-powered-by = Desarrollado por

# Profile (templates/profile.html)

profile-pick-event-type-invite = Elige un tipo de evento para reservar un hueco.
profile-no-event-type = Aún no hay tipos de evento disponibles.

duration-short-m = { $minutes } min
duration-short-h = { $hours } h
duration-short-hm = { $hours } h { $minutes } min
duration-long-m =
    { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minutos
    }
duration-long-h =
    { $hours ->
        [one] { $hours } hora
       *[other] { $hours } horas
    }
duration-long-hm =
    { $hours ->
        [one] { $hours } hora
       *[other] { $hours } horas
    } { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minutos
    }
duration-long-d =
    { $days ->
        [one] { $days } día
       *[other] { $days } días
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = con uno de
faces-and-more = y { $count } más
landing-with-everyone = con todos
landing-days-range = de { $first } a { $last }
landing-days-every = todos los días
landing-on-request-hint = Cada solicitud se confirma a mano antes de reservarse.
landing-how-it-works = Elige un tema y una hora que te venga bien, y recibirás una confirmación por correo electrónico.
landing-based-in = Ubicación: { $place }
landing-speaks = Habla { $languages }
landing-meetings = Reuniones
landing-hours-vary = Disponible normalmente { $days } (hora de { $zone }), con horario distinto según el día
landing-time-range = de %1 a %2
landing-time-range-next = de %1 a %2 del día siguiente
landing-other-meetings = Otras reuniones
landing-hours-heading = Disponible normalmente, hora de { $zone }
landing-hours-heading-yours = Disponible normalmente, en tu hora
landing-hours-toggle = Mi hora
landing-hours-toggle-hint = Mostrar este horario en tu zona horaria
landing-days-every-short = Todos los días
landing-days-span = { $first } a { $last }
landing-host-confirms = El anfitrión confirma
list-and = { $first } { $e ->
        [yes] e
       *[other] y
    } { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = enero
common-month-2 = febrero
common-month-3 = marzo
common-month-4 = abril
common-month-5 = mayo
common-month-6 = junio
common-month-7 = julio
common-month-8 = agosto
common-month-9 = septiembre
common-month-10 = octubre
common-month-11 = noviembre
common-month-12 = diciembre
common-month-short-1 = ene
common-month-short-2 = feb
common-month-short-3 = mar
common-month-short-4 = abr
common-month-short-5 = may
common-month-short-6 = jun
common-month-short-7 = jul
common-month-short-8 = ago
common-month-short-9 = sept
common-month-short-10 = oct
common-month-short-11 = nov
common-month-short-12 = dic

common-weekday-long-mon = lunes
common-weekday-long-tue = martes
common-weekday-long-wed = miércoles
common-weekday-long-thu = jueves
common-weekday-long-fri = viernes
common-weekday-long-sat = sábado
common-weekday-long-sun = domingo

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday }, { $day } de { $month } de { $year }
common-format-date = { $day } de { $month } de { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = Reprogramar
email-action-cancel-booking = Cancelar reserva

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Hola { $name },
email-confirm-headline = ¡Tu reserva se ha confirmado!
email-confirm-ics-attached-plain = Se adjunta una invitación de calendario.
email-confirm-ics-attached-html = Se adjunta una invitación de calendario a este correo.
email-confirm-need-to-cancel = ¿Necesitas cancelar? { $url }

# Email: guest reminder

email-reminder-subject = Recordatorio: { $event } a las { $time }
email-reminder-headline = Tu reunión está cerca.

# Email: guest cancellation

email-cancel-subject = Cancelada: { $event } — { $date }
email-cancel-headline-by-host = Tu reserva ha sido cancelada por { $host }.
email-cancel-headline-by-guest = Tu reserva ha sido cancelada.
email-cancel-ics-attached-plain = Se adjunta una cancelación de calendario.
email-cancel-ics-attached-html = Se adjunta una cancelación de calendario a este correo.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Nota: cancelar requiere al menos { $duration } de antelación.
email-confirm-reschedule-notice = Nota: reprogramar requiere al menos { $duration } de antelación.

# Event type form: cancel/reschedule minimum notice (templates/event_type_form.html)

# Google Meet (templates/event_type_form.html, src/google_meet.rs)
event-type-form-location-google-meet = Google Meet (enlace generado automáticamente)
event-type-form-location-google-meet-hint = Al confirmar se crea un enlace de Google Meet único, a nombre del organizador asignado. Cada organizador (tú, o cada miembro del equipo elegible) debe tener Google Calendar conectado con un calendario de escritura seleccionado.
google-meet-prereq-no-host = Google Meet requiere un organizador con Google Calendar conectado.
google-meet-prereq-no-eligible = Google Meet requiere al menos un miembro del equipo elegible con Google Calendar conectado.
google-meet-prereq-missing = Google Meet requiere que todos los organizadores tengan Google Calendar conectado con un calendario de escritura seleccionado. Todavía faltan: { $names }. Conéctalos en Panel → Fuentes de calendario.
google-meet-unavailable-title = Google Meet no está disponible
google-meet-dynamic-group-unavailable = El organizador necesita Google Calendar conectado con un calendario de escritura seleccionado.

event-type-form-cancel-notice-label = Antelación mínima para cancelar
event-type-form-reschedule-notice-label = Antelación mínima para reprogramar
event-type-form-notice-help = Déjalo vacío para no poner límite.
event-type-form-resources-label = Recursos necesarios
event-type-form-resources-hint = Solo se ofrecen huecos cuando los recursos seleccionados están disponibles, según el modo de abajo.
event-type-form-resources-mode-all = Todos los recursos seleccionados deben estar libres
event-type-form-resources-mode-round-robin = Basta con un recurso libre (se asigna a la reserva)
event-type-form-notice-unit-minutes = minutos
event-type-form-notice-unit-hours = horas
event-type-form-notice-unit-days = días
event-type-form-booking-horizon-label = Horizonte de reserva
event-type-form-booking-horizon-help = Con cuántos días de antelación pueden reservar los invitados. Vacío para no poner límite, 0 para solo hoy.
event-type-form-bookable-range-label = Periodo reservable
event-type-form-bookable-from = desde
event-type-form-bookable-until = hasta
event-type-form-bookable-range-help = Solo se pueden reservar estos días. Déjalo vacío para no poner límite. Usa las excepciones para otros horarios en días concretos.
event-type-form-bookable-range-past-warning = Este periodo ya ha terminado. El tipo de evento ya no se muestra públicamente.
event-type-form-bookable-range-too-far-warning = Este periodo empieza dentro de más de un año. Los invitados pueden reservar como máximo con un año de antelación, así que las reservas se abren el { $date }.
event-type-form-bookable-range-horizon-warning = El horizonte de reserva termina antes de que empiece este periodo. Los invitados pueden reservar a partir del { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 reserva existente queda fuera del periodo reservable.
       *[other] { $count } reservas existentes quedan fuera del periodo reservable.
    }
event-type-form-bookable-range-bookings-link = Ver reservas
event-type-form-saved = Guardado.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = Cancelar requiere al menos { $duration } de antelación antes de la reunión.
confirmed-reschedule-notice-info = Reprogramar requiere al menos { $duration } de antelación antes de la reunión.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = Esta reserva ya no se puede cancelar en línea
booking-blocked-title-reschedule = Esta reserva ya no se puede reprogramar en línea
booking-blocked-body = El anfitrión exige al menos { $duration } de antelación. Si no puedes asistir, escribe directamente a <a href="mailto:{ $host_email }">{ $host_email }</a>.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Copiar
dashboard-event-types-copied = ¡Copiado!
dashboard-event-types-copy-title = Copiar enlace de reserva
dashboard-event-types-copy-failed = No se pudo copiar

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Programación
nav-overview = Resumen
nav-event-types = Tipos de evento
nav-bookings = Reservas
nav-teams = Equipos
nav-section-shared-links = Enlaces compartidos
nav-invite-links = Enlaces de invitación
nav-section-calendars = Calendarios
nav-sources = Fuentes
nav-section-personal = Personal
nav-settings = Perfil y ajustes
nav-troubleshoot = Diagnóstico
nav-section-admin = Administración
nav-admin-panel = Panel de administración
nav-sign-out = Cerrar sesión
nav-release-notes = Ver las notas de la versión
dash-skip-to-content = Saltar al contenido
dash-open-menu = Abrir menú
dash-shortcuts-title = Atajos de teclado
dash-shortcut-search = Buscar en esta página
dash-shortcut-new = Crear nuevo
dash-shortcut-save = Guardar el formulario
dash-shortcut-close = Cerrar menús y diálogos
dash-shortcut-help = Mostrar esta ayuda
dash-shortcut-go = Ir a { $page }
dash-shortcut-then = luego
dash-close = Cerrar
dash-copied = Enlace copiado al portapapeles
dash-copy-manual = Copia este enlace:
dash-confirm-again = Haz clic de nuevo para confirmar
dash-unsaved = Cambios sin guardar
dash-no-matches = Nada coincide con tu búsqueda.
dash-more-actions = Más acciones

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = La zona horaria de tu navegador es { $detected }, pero tu zona horaria de reservas es { $current }.
tz-banner-update = Actualizar
tz-banner-dismiss = Descartar

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Introduce la URL:
editor-link-default-label = texto del enlace
editor-placeholder-text = texto
editor-nothing-to-preview = Nada que previsualizar

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Panel
overview-avail-banner-body = Tu horario laboral por defecto se ha fijado de lunes a viernes, de 9:00 a 17:00. Se usa cuando otras personas te incluyen en reuniones de grupo dinámicas.
overview-avail-banner-cta = Revisa tu disponibilidad
overview-dismiss = Descartar
overview-step-connect-calendar = Conectar un calendario
overview-step-first-event-type = Crear tu primer tipo de evento
overview-pending-approval = Pendiente de aprobación
overview-confirm = Confirmar
overview-decline = Rechazar
overview-copy-link = Copiar enlace de reserva
overview-chart-title = Reuniones por semana
overview-chart-this-week = Esta semana
overview-chart-week-of = Semana del { $date }
overview-series-confirmed = Confirmadas
overview-series-pending = Pendientes
overview-series-cancelled = Canceladas o rechazadas
overview-view-data = Ver como tabla
overview-table-week = Semana
overview-types-title = Por tipo de reunión
overview-types-other = Otros tipos
overview-agenda-title = Próximas
overview-agenda-today = Hoy
overview-agenda-tomorrow = Mañana
overview-agenda-join = Unirse
overview-agenda-empty = Ninguna reunión en los próximos 14 días. Comparte tu enlace de reserva para recibir alguna.
overview-agenda-all = Todas las reservas
nav-main-label = Navegación principal
dash-shortcuts-short = Atajos
dash-hint-to-decide = { $count } por decidir
dash-hint-failing = { $count } con errores
common-format-day-date = { $weekday }, { $day } de { $month }
common-format-short-date = { $day } { $month }
bookings-summary = Próximas: { $upcoming }. Esperando tu decisión: { $pending }. Horas en { $tz }.
sources-state-failing = Con errores
troubleshoot-previous-day = Día anterior
troubleshoot-next-day = Día siguiente
overview-new-meeting-type = Nuevo tipo de evento
overview-step-connect = Conectar
overview-step-create = Crear
overview-links-title = Tus enlaces de reserva
overview-open-calendar = Abrir tu calendario
overview-week-title = Esta semana
overview-week-closed = cerrado
overview-week-total = { $booked } reservadas
overview-week-short = S{ $week }
overview-time-range = de { $from } a { $to }
overview-until = hasta { $time }
overview-expires = Vence { $when }
overview-guest-and-more = { $name } y { $count } más
overview-greeting-night = Hola, { $name }
overview-greeting-morning = Buenos días, { $name }
overview-greeting-afternoon = Buenas tardes, { $name }
overview-greeting-evening = Buenas noches, { $name }
overview-mast-date = { $date }, semana { $week }
overview-sum-now = Tu reunión con { $guest } sigue hasta las { $time }.
overview-sum-today = Hoy te reúnes con { $guest } a las { $time }.
overview-sum-tomorrow = Mañana te reúnes con { $guest } a las { $time }.
overview-sum-later = Tu próxima reunión es con { $guest } el { $day } a las { $time }.
overview-sum-more-today = { $count ->
    [one] Después tienes una reunión más hoy.
   *[other] Después tienes { $count } reuniones más hoy.
}
overview-sum-none = No hay nada reservado en los próximos 14 días.
overview-sum-pending = { $count ->
    [one] Una solicitud espera tu respuesta.
   *[other] { $count } solicitudes esperan tu respuesta.
}
overview-sum-guests = { $count ->
    [one] { $name } y otra persona
   *[other] { $name } y { $count } personas más
}
overview-hero-title = A continuación
overview-when-now = Ahora, hasta las { $time }
overview-when-minutes = { $count ->
    [one] en 1 minuto
   *[other] en { $count } minutos
}
overview-when-hours = { $count ->
    [one] en 1 hora
   *[other] en { $count } horas
}
overview-when-today-night = más tarde esta noche
overview-when-today-morning = esta mañana
overview-when-today-afternoon = esta tarde
overview-when-today-evening = esta noche
overview-when-tomorrow-night = mañana de madrugada
overview-when-tomorrow-morning = mañana por la mañana
overview-when-tomorrow-afternoon = mañana por la tarde
overview-when-tomorrow-evening = mañana por la noche
overview-when-weekday-night = el { $day } de madrugada
overview-when-weekday-morning = el { $day } por la mañana
overview-when-weekday-afternoon = el { $day } por la tarde
overview-when-weekday-evening = el { $day } por la noche
overview-when-days = { $count ->
    [one] en 1 día
   *[other] en { $count } días
}
overview-pulse-held = { $count ->
    [one] Una reunión en los últimos 30 días, { $time } con invitados.
   *[other] { $count } reuniones en los últimos 30 días, { $time } con invitados.
}
overview-pulse-held-vs = { $count ->
    [one] Una reunión en los últimos 30 días, { $time } con invitados, frente a { $prev } en los 30 días anteriores.
   *[other] { $count } reuniones en los últimos 30 días, { $time } con invitados, frente a { $prev } en los 30 días anteriores.
}
overview-pulse-booked = { $count ->
    [one] En el mismo periodo llegó una reserva nueva.
   *[other] En el mismo periodo llegaron { $count } reservas nuevas.
}
overview-pulse-booked-only = { $count ->
    [one] En los últimos 30 días llegó una reserva nueva.
   *[other] En los últimos 30 días llegaron { $count } reservas nuevas.
}
overview-links-page = Tu página
overview-agenda-nothing-else = Nada más en los próximos 14 días.
overview-setup-count = { $count ->
    [one] 1 cosa por configurar
   *[other] { $count } cosas por configurar
}
overview-ruler-booked = Reservado
overview-ruler-pending = Esperando una decisión
overview-ruler-unavailable = No disponible (tu calendario)
overview-key-open = Abierto a reservas
overview-ruler-unreadable = Evento periódico que calrs no puede leer
overview-ruler-unreadable-tip = Se cuenta como ocupado por precaución. El diagnóstico muestra de qué evento se trata.
overview-figures-title = Últimos 30 días

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Reservas
bookings-pending-approval = Pendiente de aprobación
bookings-available-to-claim = Disponibles para asumir
bookings-upcoming = Próximas reservas
bookings-guest-booked = Reservado por el invitado:
bookings-resource = Recurso:
bookings-confirm = Confirmar
bookings-reschedule = Reprogramar
bookings-decline = Rechazar
bookings-claim = Asumir
bookings-badge-awaiting-reschedule = reprogramación pendiente
bookings-badge-writeback-failed = no está en tu calendario
bookings-writeback-failed-detail = Falló la escritura en el calendario: { $error }
bookings-cancel = Cancelar
bookings-reason-placeholder = Motivo (opcional)
bookings-confirm-cancel = Confirmar la cancelación
bookings-back = Volver
bookings-empty = Aún no hay reservas próximas.<br>Comparte tus { $link } para que puedan reservar contigo.
bookings-empty-link-label = enlaces de tipos de evento
bookings-search-placeholder = Buscar invitados, correos o reuniones
bookings-recent = Últimos 30 días
bookings-cancelled = Canceladas y rechazadas

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Notas de los organizadores
host-notes-hint = Las ven los organizadores de esta reserva, un miembro del equipo que la haya reclamado y un administrador mientras actúa como uno de sus organizadores. Nunca se muestran al invitado ni se añaden a la invitación o al evento del calendario.
host-notes-placeholder = Por ejemplo: lo que se dijo en una llamada, lo que hay que preparar.
host-notes-save = Guardar notas
host-notes-saved = Notas guardadas.
host-notes-too-long = Las notas de los organizadores pueden tener como máximo { $max } caracteres.
host-notes-conflict = Estas notas cambiaron después de abrir esta página. La versión guardada aparece abajo; al guardar de nuevo se reemplaza por el texto del campo.
host-notes-current = Versión guardada:
host-notes-last-edit = Última edición de { $name }, { $when }
host-notes-last-edit-anon = Última edición: { $when }
host-notes-edit = Editar la nota
host-notes-marker = Nota de los organizadores
host-notes-cleared = (borradas)
host-notes-last-edit-as = Última edición de { $name } (administrador, como { $host }), { $when }
dash-not-found-title = No encontrado
dash-not-found-body = Esta página no existe o esta cuenta no tiene acceso a ella.
host-notes-from-guest = Del invitado:
bookings-host-notes = Notas de los organizadores:
email-detail-host-notes = Notas de los organizadores:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Equipos
teams-heading = Equipos
teams-new = Nuevo
teams-badge-public = público
teams-badge-private = privado
teams-settings = Ajustes
teams-view = Ver
teams-empty = Aún no hay equipos.
teams-empty-admin = { $link } para colaborar con tu equipo.
teams-empty-admin-link-label = Crea uno
teams-empty-member = Los equipos los crea administración. Pídeles que creen uno y te añadan como miembro.
teams-subtitle = Personas que comparten reuniones, asignadas por turnos o todas juntas.
teams-search-placeholder = Filtrar por nombre o enlace

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Enlaces de invitación
invite-links-heading = Enlaces de invitación
invite-links-new = Nuevo evento interno
invite-links-help = Genera enlaces de reserva de un solo uso para tipos de evento internos. Cualquier compañero autenticado puede crear y compartir enlaces aquí.
invite-links-hosted-by = Organiza { $host }
invite-links-get-link = Obtener enlace
invite-links-invites = Invitaciones
invite-links-empty = Aún no hay tipos de evento internos.<br>{ $link } con visibilidad «Interno» para que cualquier compañero pueda generar enlaces de reserva.
invite-links-empty-link-label = Crea un tipo de evento
invite-links-js-generating = Generando...
invite-links-js-copied = ¡Copiado!
invite-links-js-error = Error

teams-member-count =
    { $count ->
        [one] { $count } miembro
       *[other] { $count } miembros
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Fuentes de calendario
sources-heading = Fuentes de calendario
sources-add = Añadir
sources-last-sync = Última sincronización:
sources-sync-failing = La sincronización falla desde { $since } UTC: { $error }
sources-sync-check-password = El servidor de calendario ha rechazado tus credenciales. Selecciona «{ $edit }», comprueba tu nombre de usuario y guarda tu contraseña actual.
sources-sync = Sincronizar
sources-full-resync = Resincronización completa
sources-full-resync-title = Vaciar la caché y volver a descargar todos los eventos del servidor
sources-test = Probar
sources-reconnect = Volver a conectar
sources-reconnect-title = Repetir el flujo de consentimiento de Google
sources-edit = Editar
sources-remove = Eliminar
sources-remove-confirm = ¿Eliminar la fuente «{ $name }»? Se borrarán todos los eventos sincronizados desde ella.
sources-no-write-calendar = No hay calendario de escritura seleccionado. Las reservas confirmadas se quedan en calrs y no se envían a este calendario. Elige uno abajo para activar la escritura.
sources-write-calendar-read-only = El calendario en el que se escriben las reservas ahora es de solo lectura, así que no llegan a él. Elige abajo uno en el que puedas escribir.
sources-write-calendar-refused = Ese calendario no puede recibir reservas: no es uno de los calendarios de esta fuente o la cuenta no puede escribir en él. Elige otro.
sources-microsoft-not-ready = calrs aún no ha terminado de leer este calendario. Hasta entonces, tus páginas de reserva no muestran horas libres. Tarda hasta un minuto aproximadamente tras conectarlo; si tarda más, el error de sincronización de arriba explica por qué.
sources-write-bookings-to = Escribir las reservas en:
sources-write-none = Ninguno (no escribir)
sources-empty = No hay fuentes de calendario conectadas. { $link } para comprobar la disponibilidad.
sources-empty-link-label = Añade una
sources-subtitle = Calendarios que calrs lee para saber cuándo estás ocupado, y donde escribe las nuevas reservas.
sources-never-synced = Nunca sincronizado
sources-calendars = Calendarios
sources-calendars-synced = Calendarios sincronizados: { $synced } de { $total }
source-calendars-page-title = Calendarios que sincronizar
source-calendars-heading = Calendarios que sincronizar
source-calendars-back = Volver a las fuentes de calendario
source-calendars-help = Elige qué calendarios de { $name } sincroniza calrs. Los calendarios sin marcar nunca se descargan y no bloquean tu disponibilidad.
source-calendars-select-all = Seleccionar todos
source-calendars-select-none = No seleccionar ninguno
source-calendars-write-badge = Las reservas se escriben aquí
source-calendars-write-hint = Las reservas confirmadas se escriben en este calendario, esté sincronizado o no.
source-calendars-save = Guardar
source-calendars-saved = Guardado. Los calendarios recién marcados se descargan en la próxima sincronización; usa Sincronizar en la página de fuentes para descargarlos ahora.
source-calendars-empty = Todavía no se ha encontrado ningún calendario en esta fuente. Sincroniza para descubrirlos.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Tipos de evento
event-types-heading = Tipos de evento
event-types-new = Nuevo
event-types-badge-disabled = desactivado
event-types-badge-internal = interno
event-types-badge-private = privado
event-types-badge-resources = recursos
event-types-badge-active = activo
event-types-badge-expired = caducado
event-types-badge-range-from = desde el { $date }
event-types-badge-range-until = hasta el { $date }
event-types-send-invites = Enviar invitaciones
event-types-mode-collective = colectivo
event-types-mode-round-robin = por turnos
event-types-edit = Editar
event-types-disable = Desactivar
event-types-enable = Activar
event-types-embed = Insertar
event-types-overrides = Excepciones
event-types-team-settings = Ajustes del equipo
event-types-invites = Invitaciones
event-types-view-public = Ver la página pública
event-types-view-page = Ver la página
event-types-delete = Eliminar
event-types-delete-confirm = ¿Eliminar el tipo de evento «{ $title }»? Esta acción no se puede deshacer.
event-types-duplicate = Duplicar
event-types-duplicate-title = { $title } (copia)
event-types-empty = Aún no hay tipos de evento. { $link } para empezar a aceptar reservas.
event-types-empty-link-label = Crea uno
event-types-subtitle = Las reuniones que pueden reservar contigo. Copia un enlace o insértalo en tu sitio.
event-types-search-placeholder = Filtrar por título o enlace
event-types-switch-label = Acepta reservas

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Negrita (Ctrl+B)
editor-italic = Cursiva (Ctrl+I)
editor-strikethrough = Tachado
editor-code = Código en línea
editor-link = Insertar enlace (Ctrl+K)
editor-toggle-preview = Mostrar u ocultar la vista previa
editor-preview = Vista previa

# Profile and settings (templates/settings.html)

settings-page-title = Ajustes
settings-heading = Perfil y ajustes
settings-subtitle = Tu perfil público, idioma, zona horaria y horario laboral predeterminado.
settings-public-page-label = Tu página de reserva pública
settings-copy = Copiar
settings-copied = ¡Copiado!
settings-open = Abrir
settings-avatar = Avatar
settings-upload = Subir
settings-remove = Eliminar
settings-display-name = Nombre visible
settings-display-name-placeholder = Tu nombre
settings-username = Nombre de usuario
settings-username-hint = (se usa en tu URL de reserva)
settings-username-pattern-title = Solo minúsculas, números y guiones
settings-username-help = Tu página de reserva pública:
settings-title = Cargo
settings-title-placeholder = p. ej. Ingeniera de software, Jefe de producto
settings-title-help = Se muestra en tu perfil público y en la barra lateral.
settings-bio = Biografía
settings-bio-placeholder = Cuenta algo sobre ti...
settings-bio-help = Se muestra en tu página de reserva pública. Admite **negrita**, *cursiva*, ~~tachado~~, `código` y [enlaces](url).
settings-booking-email = Correo de reservas
settings-booking-email-help = Esta dirección aparecerá en tus páginas de reserva públicas y en las notificaciones por correo. Déjala vacía para usar tu correo de acceso.
settings-booking-email-warning = Asegúrate de que esta dirección existe en tu proveedor de correo. Si no, las notificaciones no se entregarán.
settings-timezone = Zona horaria
settings-timezone-help = Tus reglas de disponibilidad y tus horas de reserva se calculan en esta zona horaria.
settings-language = Idioma
settings-language-auto = Automático (idioma del navegador)
settings-language-help = Elige un idioma de la interfaz, o déjalo en Automático para seguir el ajuste de tu navegador.
settings-public-page-language = Idioma de las páginas de reserva públicas
settings-public-page-language-visitor = El idioma de cada visitante
settings-public-page-language-host = Siempre mi idioma
settings-public-page-language-help = Idioma de tu perfil público, de tus páginas de reserva y de los correos que reciben tus invitados. «Siempre mi idioma» usa el idioma elegido arriba.
settings-error-public-page-language = Elige un idioma válido para las páginas de reserva públicas.
settings-dynamic-group = Permitir que otras personas me incluyan en enlaces de grupo dinámicos
settings-dynamic-group-help = Si lo activas, otros usuarios pueden crear URL de reunión colectiva improvisadas que te incluyan (p. ej. { $example }).
settings-lend-resource = Prestar mi acceso al calendario para reservar recursos
settings-lend-resource-help = Cuando una reserva necesite reservar un recurso compartido (laboratorio de demostraciones, sala de reuniones) en el que tu cuenta de calendario puede escribir, permite que calrs use tus credenciales guardadas para esa escritura.
settings-default-availability = Disponibilidad por defecto
settings-default-availability-help = Tu horario laboral por defecto. Se usa en los enlaces de grupo dinámicos cuando otras personas te incluyen en una reunión.
settings-copy-to-all = Copiar a todos los días
settings-copy-to-all-title = Copiar las franjas del primer día activado al resto de días activados
settings-add-window = Añadir franja horaria
settings-remove-window = Quitar franja
settings-save = Guardar ajustes
settings-appearance = Apariencia
settings-card-profile = Perfil
settings-card-languages = Idiomas
settings-theme-system = Sistema
settings-theme-light = Claro
settings-theme-dark = Oscuro

# Sign in (templates/auth/login.html)

login-page-title = Iniciar sesión
login-heading = Iniciar sesión
login-subtitle = Inicia sesión en tu cuenta de calrs
login-sso = Iniciar sesión con SSO
login-or = o
login-email = Correo electrónico
login-password = Contraseña
login-submit = Iniciar sesión con correo
login-no-account = ¿Aún no tienes cuenta? { $link }
login-register-link = Regístrate

# Registration (templates/auth/register.html)

register-page-title = Registro
register-heading = Crear una cuenta
register-subtitle = Regístrate para tener una cuenta de calrs
register-domains-limited = El registro está limitado a: { $domains }
register-name = Nombre
register-name-placeholder = Tu nombre
register-email = Correo electrónico
register-password = Contraseña
register-password-hint = (mín. 12 caracteres)
register-submit = Crear una cuenta
register-have-account = ¿Ya tienes una cuenta? { $link }
register-signin-link = Inicia sesión

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Demasiados intentos de inicio de sesión. Por favor, inténtalo de nuevo más tarde.
auth-error-invalid-credentials = Correo o contraseña incorrectos
auth-error-internal = Error interno
auth-error-registration-disabled = El registro está desactivado.
auth-error-name-length = El nombre debe tener entre 1 y 255 caracteres
auth-error-email-length = El correo debe tener entre 1 y 255 caracteres
auth-error-email-invalid = Por favor, introduce una dirección de correo válida
auth-error-email-domain = Dominio de correo no permitido
auth-error-password-length = La contraseña debe tener al menos 12 caracteres
auth-error-email-taken = Ese correo ya está registrado
auth-sso-linked-elsewhere = Ya hay una cuenta con esta dirección de correo vinculada a otra identidad SSO. Habla con tu administración.
auth-sso-local-mfa = Ya existe una cuenta con esta dirección de correo que usa la autenticación de dos factores, así que no se puede vincular automáticamente a SSO. Habla con tu administración.
auth-sso-no-account = No hay ninguna cuenta con esta dirección de correo y las cuentas nuevas no se crean automáticamente. Habla con tu administración.
auth-sso-unverified = Tu proveedor de identidad no ha verificado tu dirección de correo. Pide a tu administración que la verifique en el proveedor y vuelve a intentarlo.
auth-sso-no-email = Tu proveedor de identidad no ha enviado ninguna dirección de correo. Pide a tu administración que la comparta con calrs y vuelve a intentarlo.
auth-error-create-failed = No se pudo crear la cuenta

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Fuente de calendario
source-test-sync-heading = Sincronización: { $name }
source-test-heading = Prueba de conexión
source-write-page-title = Configurar la escritura en el calendario
source-write-back = Volver al panel
source-write-heading = ¿Dónde deben guardarse las reservas?
source-write-help = Cuando alguien reserve una reunión contigo, calrs puede crear el evento automáticamente en tu calendario. Elige en qué calendario escribir las reservas de { $name }.
source-write-save = Guardar
source-write-skip = Omitir por ahora
source-write-sync-results = Resultados de la sincronización

source-write-event-count =
    { $count ->
        [one] { $count } evento
       *[other] { $count } eventos
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Excepciones por fecha
overrides-heading = Excepciones por fecha
overrides-back-teams = Volver a los equipos
overrides-back-event-types = Volver a los tipos de evento
overrides-intro = Añade excepciones para fechas concretas en { $title }
overrides-add-heading = Añadir una excepción
overrides-date = Fecha
overrides-type = Tipo de excepción
overrides-type-blocked = Bloquear todo el día
overrides-type-custom = Horario personalizado
overrides-start-time = Hora de inicio
overrides-end-time = Hora de fin
overrides-add-submit = Añadir la excepción
overrides-existing = Excepciones existentes
overrides-badge-blocked = bloqueado
overrides-badge-custom = horario personalizado
overrides-delete = Eliminar
overrides-delete-confirm = ¿Eliminar esta excepción?
overrides-empty = Aún no hay excepciones por fecha.<br>Usa el formulario de arriba para bloquear fechas concretas (festivos, días libres) o fijar un horario personalizado.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Elige un tipo de evento para reservar un hueco.
team-profile-empty = Aún no hay tipos de evento disponibles.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Diagnóstico
troubleshoot-empty = No se han encontrado tipos de evento. { $link } para empezar a diagnosticar la disponibilidad.
troubleshoot-empty-link-label = Crea uno
troubleshoot-subtitle = Descubre por qué los huecos de { $title } están disponibles o bloqueados
troubleshoot-buffer-before = { $duration } de margen antes
troubleshoot-buffer-after = { $duration } de margen después
troubleshoot-min-notice = { $duration } de antelación
troubleshoot-blocked-override = Bloqueado por una excepción de fecha (día libre)
troubleshoot-custom-hours-active = Excepción de horario personalizado activa (sustituye a las reglas semanales)
troubleshoot-microsoft-not-ready = Tu calendario de Microsoft aún no ha terminado su primera sincronización: hasta entonces todas las horas aparecen ocupadas. Consulta Fuentes de calendario.
troubleshoot-legend-available = Disponible
troubleshoot-legend-calendar-event = Evento de calendario
troubleshoot-legend-booking = Reserva
troubleshoot-legend-resource = Recurso ocupado
troubleshoot-legend-outside = Fuera de horario
troubleshoot-legend-buffer = Margen / antelación mínima
troubleshoot-blocked-slots = Huecos bloqueados
troubleshoot-none-date-blocked = Esta fecha está bloqueada por una excepción de disponibilidad (día libre). No hay huecos disponibles.
troubleshoot-none-custom-hours = Hay una excepción de horario personalizado activa, pero ninguna franja coincide. Revisa los ajustes de la excepción.
troubleshoot-none-no-rules = No hay reglas de disponibilidad para este día de la semana. Este tipo de evento no se puede reservar el { $date }.
troubleshoot-none-all-bookable = No hay huecos bloqueados dentro del horario de disponibilidad. Se puede reservar a cualquier hora.
troubleshoot-label-outside = Fuera de la disponibilidad
troubleshoot-label-available = Disponible
troubleshoot-label-min-notice = Antelación mínima ({ $duration })
troubleshoot-label-beyond-horizon = Más allá del horizonte de reserva ({ $days } días)
troubleshoot-label-outside-date-range = Fuera del periodo reservable
troubleshoot-label-buffer = Margen ({ $duration })
troubleshoot-label-resource-busy = Recurso ocupado: { $names }
troubleshoot-detail-around = Alrededor de: { $label }
troubleshoot-detail-around-booking = Alrededor de la reserva de { $guest }
troubleshoot-reason-calendar-event = Evento de calendario: { $label }
troubleshoot-reason-booking = Reserva: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Invitaciones
invites-back-teams = Volver a los equipos
invites-back-event-types = Volver a los tipos de evento
invites-intro = Envía enlaces de invitación para { $title }
invites-capped = <strong>La entrada se ha limitado a { $max } destinatarios por envío.</strong> Envía el resto en otra tanda.
invites-failed-hint = Consulta los registros del servidor para más detalles.
invites-quick-link = Enlace rápido
invites-quick-link-help = Genera un enlace de un solo uso y cópialo al portapapeles.
invites-get-link = Obtener enlace
invites-or-email = O enviar por correo
invites-recipients = Destinatarios
invites-recipients-hint = (un correo por línea, máximo { $max })
invites-message = Mensaje personal
invites-message-hint = (opcional, se envía a todos los destinatarios)
invites-message-placeholder = Tengo ganas de enseñarte una demostración...
invites-expires-in = Caduca en
invites-expires-days = { $days } días
invites-expires-never = Nunca
invites-allow-multiple = Permitir varias reservas por destinatario
invites-send = Enviar invitaciones
invites-sent-heading = Invitaciones enviadas
invites-badge-expired = caducada
invites-badge-used = usada
invites-badge-active = activa
invites-sent-by = Enviada por { $name }
invites-uses = { $used }/{ $max } usos
invites-expires-at = Caduca el { $date }
invites-copy-link = Copiar enlace
invites-delete = Eliminar
invites-delete-confirm = ¿Eliminar esta invitación?
invites-empty = Aún no has enviado invitaciones. Usa el formulario de arriba para mandar a alguien un enlace de reserva.
invites-js-generating = Generando...
invites-js-copied = ¡Copiado!
invites-js-error = Error

invites-sent-count =
    { $count ->
        [one] { $count } invitación enviada.
       *[other] { $count } invitaciones enviadas.
    }

invites-skipped-invalid =
    { $count ->
        [one] { $count } fila no válida omitida:
       *[other] { $count } filas no válidas omitidas:
    }

invites-skipped-duplicate =
    { $count ->
        [one] { $count } fila duplicada omitida:
       *[other] { $count } filas duplicadas omitidas:
    }

invites-failed =
    { $count ->
        [one] { $count } invitación fallida (BD o SMTP):
       *[other] { $count } invitaciones fallidas (BD o SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Editar la fuente de calendario
source-form-title-add = Añadir un calendario
source-form-heading-edit = Editar la fuente de calendario
source-form-heading-add = Conectar un calendario
source-form-subtitle-edit = Actualiza la conexión. Deja la contraseña vacía para conservar la actual. Si cambias la URL o el usuario, sincroniza para actualizar la lista de calendarios detectados.
source-form-subtitle-add = Conecta un servidor CalDAV o Microsoft Exchange (EWS) para que calrs pueda comprobar tu disponibilidad cuando alguien reserve.
source-form-server-title = Servidor CalDAV o Exchange
source-form-backend = Backend
source-form-preset = Preajuste
source-form-connect-google = Conectar con Google
source-form-google-unavailable = Google Calendar no está disponible. Habla con tu administración.
source-form-name = Nombre visible
source-form-name-placeholder = Mi calendario
source-form-url-caldav = URL de CalDAV
source-form-url-ews = URL del punto de conexión EWS
source-form-username = Usuario
source-form-password = Contraseña
source-form-password-keep = Déjala vacía para conservar la actual
source-form-password-placeholder = Contraseña de aplicación o de la cuenta
source-form-skip-test = Omitir la prueba de conexión
source-form-skip-test-help = Úsalo si la prueba se queda colgada (pasa en algunas instalaciones de BlueMind o Zimbra). Puedes probar la conexión más tarde.
source-form-save = Guardar los cambios
source-form-add = Añadir la fuente de calendario
source-form-help-google-configured = Pulsa el botón de abajo para autorizar a calrs a acceder a tu Google Calendar.
source-form-help-google-unconfigured = La integración con Google Calendar aún no está configurada. Pide a tu administración que configure las credenciales OAuth2 de Google en el panel de administración.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Usa el punto de conexión DAV de tu servidor BlueMind.<br> Normalmente: <code>https://mail.yourcompany.com/dav/</code><br> El usuario es tu <strong>dirección de correo</strong> (p. ej. <code>alice@yourcompany.com</code>), no solo el nombre de acceso.<br> Si la prueba de conexión se queda colgada, marca «Omitir la prueba de conexión» y sincroniza directamente.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Usa la raíz WebDAV, no la URL de un calendario concreto.<br> Normalmente: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Usa tu dirección completa en la ruta de la URL.<br> Ejemplo: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Usa una contraseña de aplicación (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Usa <code>https://caldav.icloud.com/</code><br> Necesitas una contraseña de aplicación de <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Seguridad &rarr; Contraseñas de aplicación).
source-form-help-zimbra = <strong>Zimbra</strong> — Usa el punto de conexión DAV de tu servidor Zimbra.<br> Normalmente: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Usa el punto de conexión DAV de SOGo.<br> Normalmente: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Usa la URL raíz del servidor.<br> Normalmente: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: Usa el endpoint DAV de tu servidor Baikal.<br> Normalmente: <code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: Usa el endpoint CalDAV de tu servidor Kerio Connect.<br> Normalmente: <code>https://mail.example.com/caldav/</code><br> Kerio muestra todos los calendarios a los que estás suscrito. Después de añadir la fuente, elige cuáles sincronizar con el botón <em>Calendarios</em>.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Usa el punto de conexión SOAP:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> El usuario es la dirección del buzón; la contraseña debe admitir HTTP Basic sobre TLS (actívalo en un buzón de servicio si tu organización lo tiene desactivado).<br> Elige además <strong>Microsoft Exchange (EWS)</strong> en el desplegable Backend de arriba.
source-form-help-google = <strong>Google Calendar</strong>: conexión mediante OAuth2. No hace falta contraseña.<br>
source-form-help-other = Introduce la <strong>URL raíz DAV</strong> de tu servidor CalDAV, no la de un calendario concreto ni un enlace público.<br> calrs detectará tus calendarios automáticamente mediante PROPFIND (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Negrita
editor-italic-short = Cursiva
editor-link-short = Insertar enlace

# Team creation (templates/team_form.html)

team-form-heading = Nuevo equipo
team-form-name = Nombre del equipo
team-form-name-placeholder = Ingeniería
team-form-slug = Identificador
team-form-slug-hint = (identificador apto para URL)
team-form-slug-pattern-title = Solo minúsculas, números y guiones
team-form-description = Descripción
team-form-optional = (opcional)
team-form-description-placeholder = De qué se ocupa este equipo...
team-form-description-help = Se muestra en la página del equipo. Admite **negrita**, *cursiva* y [enlaces](url).
team-form-visibility = Visibilidad
team-form-public = Público
team-form-private = Privado
team-form-visibility-help = Los equipos privados reciben un token de invitación para compartir. Los públicos aparecen en la página de perfil del equipo.
team-form-members = Miembros
team-form-members-help = Se te añadirá automáticamente como administrador del equipo. Añade usuarios concretos o vincula grupos OIDC.
team-form-search-placeholder = Buscar usuarios o grupos...
team-form-search-users = Usuarios
team-form-search-groups = Grupos OIDC
team-form-you = (tú)
team-form-submit = Crear el equipo

# Team settings (templates/team_settings.html)

team-settings-page-title = Ajustes
team-settings-subtitle = Ajustes del equipo: los administradores del equipo pueden editarlos.
team-settings-public-url = URL pública
team-settings-public-url-help = Cualquiera puede reservar con este enlace.
team-settings-invite-link = Enlace de invitación
team-settings-invite-link-help = Comparte este enlace para dar acceso a la página de reserva de este equipo privado.
team-settings-avatar = Avatar del equipo
team-settings-profile = Perfil
team-settings-description-placeholder = Habla de este equipo...
team-settings-description-help = Se muestra en la página de reserva pública del equipo. Admite **negrita**, *cursiva* y [enlaces](url).
team-settings-visibility-help = Los equipos públicos aparecen en la página de perfil del equipo. Los privados necesitan un enlace de invitación.
team-settings-members-help = Gestiona quién pertenece a este equipo. Añade usuarios concretos o vincula grupos OIDC para sincronizarlos automáticamente.
team-settings-time-off-help = Ausencias previstas de los miembros, en tu zona horaria, { $timezone }. Sus notas son privadas.
team-settings-role-member = Miembro
team-settings-role-admin = Administrador
team-settings-oidc-group = Grupo OIDC
team-settings-remove = Quitar
team-settings-save = Guardar los cambios
team-settings-danger-zone = Zona de peligro
team-settings-danger-help = Elimina este equipo de forma permanente. Los tipos de evento se desvincularán, no se borrarán. Esta acción no se puede deshacer.
team-settings-delete = Eliminar este equipo
team-settings-delete-confirm = ¿Eliminar el equipo «{ $name }»? Esta acción no se puede deshacer.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Editar el tipo de evento
etf-heading-new = Nuevo tipo de evento
etf-disabled-banner = Este tipo de evento está desactivado, así que nadie puede reservarlo todavía.
etf-team = Equipo
etf-team-hint = (opcional: déjalo vacío para un tipo de evento personal)
etf-team-personal = Personal
etf-scheduling-mode = Modo de asignación
etf-mode-round-robin = Por turnos: asignar a un miembro disponible
etf-mode-collective = Colectivo: todos los miembros deben estar disponibles
etf-scheduling-mode-help = «Por turnos» asigna la reserva a un miembro disponible (primero el menos ocupado). «Colectivo» exige que todos los miembros estén libres a la vez.
etf-title = Título
etf-title-placeholder = Llamada de presentación de 30 min
etf-slug = Identificador
etf-slug-placeholder = se genera a partir del título
etf-description-placeholder = Una llamada breve de presentación para hablar de...
etf-description-help = Se muestra en la página de reserva. Admite **negrita**, *cursiva* y [enlaces](url).
etf-location = Ubicación
etf-location-link = Videollamada (URL fija)
etf-location-jitsi = Jitsi (sala generada automáticamente)
etf-location-webhook = Webhook (proveedor propio)
etf-location-phone = Teléfono
etf-location-in-person = Presencial
etf-location-custom = Personalizada
etf-location-details = Detalles
etf-location-details-placeholder = https://meet.example.com/mi-sala
etf-pattern-placeholder = Déjalo vacío para usar el patrón por defecto de la organización
etf-duration = Duración (minutos)
etf-slot-interval = Intervalo entre huecos (minutos)
etf-slot-interval-placeholder = Igual que la duración
etf-slot-interval-help = Cada cuánto empiezan los huecos. Déjalo vacío para que siga a la duración.
etf-required-members = Miembros necesarios
etf-required-members-help = Todos los miembros marcados deben estar libres para que se ofrezca un hueco. Desmarca a quienes quieras excluir (se ignorará su disponibilidad).
etf-member-priority = Prioridad de los miembros
etf-member-priority-help = Los miembros con más prioridad reciben antes las reservas cuando están disponibles. A igual prioridad, se equilibra según las reservas recientes.
etf-member-timezone-title = Zona horaria del miembro. Su horario laboral personal se interpreta en esta zona.
etf-priority-high = Alta
etf-priority-medium = Media
etf-priority-low = Baja
etf-section-availability = Disponibilidad
etf-timezone-help = Las horas de abajo se interpretan en esta zona horaria. En los tipos de evento de equipo, elige la zona horaria de trabajo del equipo (no necesariamente la de quien lo crea).
etf-reset-default = Restablecer mis valores por defecto
etf-reset-default-title = Sustituir estas horas por la disponibilidad por defecto de tu perfil
etf-availability-prefilled = Rellenado a partir de tu { $link }. Puedes cambiarlo aquí para este tipo de evento.
etf-availability-prefilled-link = disponibilidad por defecto
etf-section-buffers = Márgenes y antelación
etf-buffer-before = Margen antes (min)
etf-buffer-after = Margen después (min)
etf-min-notice = Antelación mínima
etf-min-notice-help = Con cuánta antelación hay que reservar.
etf-section-limits = Límites de reserva
etf-first-slot-only = Un hueco al día
etf-first-slot-only-help = Mostrar solo la primera hora disponible de cada día.
etf-freq-limit = Limitar la frecuencia de reservas
etf-freq-limit-help = Limitar cuántas veces se puede reservar este evento por periodo.
etf-add-limit = Añadir un límite
etf-section-options = Opciones de reserva
etf-requires-confirmation = Requiere confirmación
etf-requires-confirmation-help = Las reservas quedarán pendientes hasta que las apruebes desde el panel.
etf-sms = Notificaciones por SMS
etf-sms-off = Desactivadas, no se pide el teléfono
etf-sms-optional = Opcional, los invitados pueden dejar un número
etf-sms-required = Obligatorio, los invitados deben dejar un número
etf-sms-help = Envía un SMS al invitado, además del correo, cuando su reserva se confirma, se mueve, se cancela o está a punto de empezar. Quien deje el campo vacío simplemente no recibe SMS. Requiere una pasarela de SMS en el { $link }.
etf-admin-panel-link = panel de administración
etf-additional-guests = Invitados adicionales
etf-guests-none = Los invitados no pueden añadir a nadie
etf-additional-guests-help = Permitir que quien reserva invite a más asistentes, que recibirán la invitación de calendario.
etf-default-view = Vista de calendario por defecto
etf-view-month = Mes: cuadrícula de calendario con lista de huecos
etf-view-week = Semana: columnas de 7 días con sus huecos
etf-view-column = Columna: días en lista con sus huecos
etf-view-week-short = semanal
etf-view-column-short = de columna
etf-default-view-help = La vista que ven los invitados al entrar. Pueden cambiarla cuando quieran.
etf-conflict-calendars = Calendarios para conflictos
etf-conflict-calendars-help = Elige qué calendarios se consultan para detectar conflictos. Si no eliges ninguno, se consultan tus calendarios ocupados, pero no los que te han compartido tus compañeros: elige todos los calendarios que deban bloquear, incluidos los compartidos.
etf-no-resources = Aún no hay recursos compartidos configurados. Añade uno (laboratorio de demostraciones, sala de reuniones) en el { $link } para exigirlo aquí.
etf-section-access = Acceso y notificaciones
etf-visibility-public = Público: visible en tu perfil
etf-visibility-internal = Interno: cualquier compañero puede generar enlaces de invitación
etf-visibility-private = Privado: solo con enlace de invitación
etf-visibility-help = Controla quién puede ver y reservar este tipo de evento.
etf-vis-internal = Interno
etf-reminder = Recordatorio de la reserva
etf-reminder-none = Sin recordatorio
etf-reminder-help = Enviar un correo de recordatorio a ti y a tu invitado antes de la reunión.
etf-guest-footer = Pie de página del correo
etf-guest-footer-placeholder = p. ej. ¿Preguntas? Teléfono: +34 600 000 000
etf-guest-footer-help = Se añade al final de cada correo que el invitado recibe sobre esta reserva, en todos los idiomas. Sustituye el pie de página predeterminado definido por el administrador. Solo negrita, cursiva y enlaces.
etf-dynamic-group = Enlace de grupo dinámico
etf-dynamic-group-help = Crea un enlace de reunión improvisado que comprueba tu disponibilidad y la de otros usuarios.
etf-dynamic-group-search = Busca un usuario para añadirlo...
etf-dynamic-group-note = Solo se muestran los usuarios que permiten enlaces de grupo dinámicos.
etf-dynamic-group-url = URL del enlace de grupo
etf-watcher-teams = Equipos observadores
etf-watcher-teams-help = Los equipos seleccionados recibirán un aviso con cada reserva. Sus miembros pueden asumir una reserva para participar en ella.
etf-watcher-team-locked = No es uno de tus equipos, se mantiene
etf-watcher-team-private = Un equipo privado
etf-save = Guardar los cambios
etf-create = Crear el tipo de evento
etf-js-loading = Cargando...
etf-js-no-default = Sin valor por defecto
etf-js-reset-done = ¡Restablecido!
etf-js-error = Error
etf-js-remove-limit = Quitar el límite
etf-period-day = Al día
etf-period-week = A la semana
etf-period-month = Al mes
etf-period-year = Al año

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = Ningún día definido
etf-hint-every-day = Todos los días
etf-fmt-day-one = %1 día
etf-fmt-day-other = %1 días
etf-fmt-hours = %1 h
etf-fmt-minutes = %1 min
etf-hint-buffer-both = %1 min antes, %2 min después
etf-hint-buffer-before = %1 min de margen antes
etf-hint-buffer-after = %1 min de margen después
etf-hint-notice = %1 de antelación
etf-hint-no-buffers = Sin márgenes, se puede reservar a cualquier hora
etf-hint-max = Máx. %1
etf-hint-period-day = /día
etf-hint-period-week = /semana
etf-hint-period-month = /mes
etf-hint-period-year = /año
etf-hint-no-limits = Sin límites
etf-hint-confirmation-required = Requiere confirmación
etf-hint-auto-confirmed = Confirmación automática
etf-hint-extra-guests-one = hasta %1 invitado más
etf-hint-extra-guests-other = hasta %1 invitados más
etf-hint-view = vista %1
etf-hint-reminder = recordatorio %1 antes
etf-hint-no-reminder = sin recordatorio

etf-guests-up-to =
    { $count ->
        [one] Hasta { $count } invitado adicional
       *[other] Hasta { $count } invitados adicionales
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } hora antes
       *[other] { $count } horas antes
    }

etf-reminder-days =
    { $count ->
        [one] { $count } día antes
       *[other] { $count } días antes
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Estás creando un tipo de evento <strong>público</strong> &mdash; cualquiera con el enlace puede reservar.
etf-preset-private = Estás creando un tipo de evento <strong>privado</strong> &mdash; solo pueden reservar las personas a las que invites.
etf-preset-internal = Estás creando un tipo de evento <strong>interno</strong> &mdash; cualquier compañero puede compartir el enlace de reserva.
etf-preset-team = Estás creando un tipo de evento <strong>de equipo</strong> &mdash; las reservas se reparten entre los miembros del equipo.
etf-pattern-hint = Patrón propio opcional. Comodines: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Déjalo vacío para usar el valor por defecto de la organización configurado por administración.
etf-pattern-random-warning = Este patrón no lleva el comodín <code>{"{"}random{"}"}</code>. Dos reservas de este tipo de evento el mismo día compartirán sala, y el segundo invitado puede entrar en la reunión del primero. Usa salas fijas solo si es justo lo que quieres.
etf-webhook-hint = La URL de reunión de cada reserva se obtiene del webhook que haya configurado administración en Administración &rarr; Webhook de reunión. Aquí no hace falta ninguna URL.

# Admin panel (templates/admin.html)

admin-page-title = Administración
admin-action-refused = Acción rechazada:
admin-error-last-admin = Es el último administrador activo. Asciende o activa primero a otro administrador.
admin-logo = Logotipo de la empresa
admin-logo-help = Se muestra en las páginas de reserva públicas. PNG, JPEG, GIF o WebP, máx. 2 MB.
admin-logo-light = Tema claro
admin-logo-dark = Tema oscuro
admin-logo-dark-help = Opcional. Se muestra cuando el visitante usa el tema oscuro; sin él, se usa el logotipo claro en ambos temas.
admin-logo-refused = No se ha guardado el logotipo. Sube una imagen PNG, JPEG, GIF o WebP de 2 MB como máximo.
admin-favicon = Favicon
admin-favicon-help = Se muestra en las pestañas del navegador y en los marcadores. Recomendado: un PNG cuadrado de al menos 32×32 píxeles, máx. 512 KB. Si no hay ninguno, se muestra el cangrejo de calrs.
admin-favicon-saved = Se ha guardado el favicon.
admin-favicon-refused = No se ha guardado el favicon. Sube una imagen PNG, JPEG, GIF o WebP de 512 KB como máximo.
admin-upload-save-failed = No se ha podido escribir el archivo en el directorio de datos del servidor. El registro del servidor tiene los detalles.

# User and team avatar uploads (#307)
avatar-upload-refused = La imagen no se ha guardado. Sube una imagen PNG, JPEG, GIF o WebP de 2 MB como máximo.
avatar-upload-save-failed = No se ha podido guardar la imagen en el servidor. Inténtalo más tarde o pide a tu administrador que revise el registro del servidor.
admin-company-link = Enlace de la empresa
admin-company-link-help = En las páginas de reserva públicas, el logotipo enlazará a esta URL. Déjalo vacío para no poner enlace.
admin-theme = Tema
admin-theme-help = Elige un tema de color para todas las páginas. El cambio entre claro y oscuro es independiente: los temas se adaptan a ambos modos.
admin-theme-default = Por defecto
admin-theme-default-desc = Azul limpio
admin-theme-nord-desc = Escarcha ártica
admin-theme-dracula-desc = Morado oscuro
admin-theme-gruvbox-desc = Retro cálido
admin-theme-solarized-desc = El clásico de Ethan
admin-theme-tokyo-desc = Ciudad de neón
admin-theme-custom = Personalizado
admin-theme-custom-desc = Tus colores
admin-custom-colors = Colores personalizados
admin-color-accent = Color de acento
admin-color-accent-hover = Acento al pasar el cursor
admin-color-bg = Fondo
admin-color-surface = Superficie
admin-color-text = Texto
admin-save-theme = Guardar el tema
admin-users = Usuarios
admin-user-filter = Filtrar por nombre o correo…
admin-badge-admin = administración
admin-badge-disabled = desactivado
admin-impersonate = Suplantar
admin-demote = Degradar
admin-promote = Ascender
admin-disable = Desactivar
admin-enable = Activar
admin-delete = Eliminar
admin-no-users-match = Ningún usuario coincide con el filtro.
admin-no-users = Aún no hay usuarios.
admin-groups = Grupos
admin-group-filter = Filtrar por nombre de grupo…
admin-group-name = Nombre del grupo
admin-weight = peso:
admin-no-groups-match = Ningún grupo coincide con el filtro.
admin-no-groups = Aún no se ha sincronizado ningún grupo. Los grupos se sincronizan automáticamente desde tu proveedor OIDC.
admin-auth-settings = Ajustes de acceso
admin-registration-enabled = Registro activado
admin-allowed-domains = Dominios de correo permitidos
admin-allowed-domains-hint = (separados por comas, vacío para permitir todos)
admin-save-auth = Guardar los ajustes de acceso
admin-system-settings = Ajustes del sistema
admin-base-url = URL base
admin-base-url-help = URL pública de esta instancia. Se usa en las redirecciones OIDC y en los enlaces de los correos (aprobar/rechazar, cancelar, recordatorios).
admin-private-hosts = Lista de hosts privados permitidos
admin-private-hosts-help = Nombres de host, separados por comas, que pueden resolverse a IP privadas o reservadas en las fuentes CalDAV/EWS (excepción a la protección SSRF). Añade solo hosts que controles (por ejemplo, un servidor de calendario en la misma red Docker). Déjalo vacío para mantener la protección activa en todos los hosts.
admin-trusted-proxies = Proxies de confianza
admin-trusted-proxies-help = Direcciones o rangos CIDR de los proxies inversos cuya cabecera X-Forwarded-For se cree al distinguir a los clientes para los límites de frecuencia. Déjalo vacío para el valor por defecto (rangos de loopback, privados, locales únicos y de enlace local: un proxy en el mismo host o la misma red de Docker). Escribe none si se accede a calrs directamente, para que un cliente no pueda hacerse pasar por otra dirección.
admin-trusted-proxies-everyone = Proxies de confianza: «{ $entry }» confiaría en todas las direcciones, y cualquier cliente podría hacerse pasar por otro. Indica en su lugar la dirección o el rango de tu proxy.
admin-trusted-proxies-invalid = Proxies de confianza: «{ $entry }» no es una dirección IP ni un rango CIDR.
admin-german-formal = Tratamiento en alemán
admin-german-formal-du = Informal (du)
admin-german-formal-sie = Formal (Sie)
admin-german-formal-help = Cómo se dirigen las páginas y los correos a los visitantes cuyo navegador pide alemán. Quienes eligieron un idioma en Perfil y ajustes conservan el suyo.
admin-unset-env = Quita la variable de entorno para poder editar esto desde aquí.
admin-save-system = Guardar los ajustes del sistema
admin-status = Estado:
admin-status-enabled = activado
admin-status-disabled = desactivado
admin-status-disabled-paren = (desactivado)
admin-status-configured = configurado
admin-status-not-configured = sin configurar
admin-via-environment = (mediante el entorno)
admin-issuer = Emisor:
admin-client-id = ID de cliente:
admin-instance = Instancia:
admin-oidc-settings = Ajustes de OIDC
admin-oidc-enabled = OIDC activado
admin-issuer-url = URL del emisor
admin-client-id-label = ID de cliente
admin-client-secret = Secreto de cliente
admin-keep-current-hint = (déjalo vacío para conservar el actual)
admin-keep-current-set-hint = (déjalo vacío para conservar el actual: ya hay uno guardado)
admin-keep-unchanged = Déjalo vacío para no cambiarlo
admin-oidc-auto-register = Registrar automáticamente a los usuarios nuevos de OIDC
admin-save-oidc = Guardar los ajustes de OIDC
admin-google = Google Calendar (OAuth2)
admin-save-google = Guardar los ajustes de OAuth2 de Google
admin-captcha = Captcha
admin-instance-url = URL de la instancia
admin-site-key = Clave del sitio
admin-secret = Secreto
admin-widget-url = URL del script del widget
admin-widget-url-help = Cámbiala si el CDN está bloqueado. Los cambios se aplican nada más guardar.
admin-wasm-url = URL del WASM del widget
admin-wasm-url-help = Desde dónde carga el widget su solucionador. Indica el archivo WASM que sirve tu servidor Cap para que las páginas de reserva no contacten con cdn.jsdelivr.net. Déjala vacía para usar el valor por defecto.
admin-captcha-wasm-url-invalid = La URL del WASM del widget debe ser una URL http(s) absoluta.
admin-captcha-disable-help = Deja vacías la URL de la instancia, la clave del sitio y el secreto para desactivar el captcha en las páginas de reserva.
admin-save-captcha = Guardar los ajustes del captcha
admin-resources = Recursos
admin-resources-help = Recursos compartidos reservables (laboratorio de demostraciones, salas de reuniones) basados en un feed de calendario. Al asociarlos a tipos de evento, un recurso ocupado bloquea las reservas.
admin-resource-stats = Eventos en caché: { $events } &middot; Asociado a { $attached } tipo(s) de evento
admin-never = nunca
admin-resource-sync-failed = (el último intento falló: { $error })
admin-writeback-enabled = Escritura: activada ({ $via })
admin-writeback-readonly = Escritura: solo lectura
admin-teams-allowed = Equipos permitidos:
admin-teams-allowed-none = ninguno (solo administración global)
admin-sync-now = Sincronizar ahora
admin-test-write = Probar la escritura
admin-delete-resource-confirm = ¿Eliminar este recurso? Los tipos de evento que lo usan dejarán de comprobarlo.
admin-name = Nombre
admin-name-help = Déjalo vacío para tomar el nombre del feed.
admin-feed-url = URL del feed ICS (dirección de publicación)
admin-feed-url-help = BlueMind: la dirección de calendario pública o privada del calendario del recurso.
admin-caldav-url = URL de la colección CalDAV (para la escritura)
admin-caldav-url-help = Opcional. En BlueMind se deduce automáticamente de la URL del feed.
admin-caldav-username = Usuario de CalDAV
admin-caldav-password = Contraseña de CalDAV
admin-resource-teams = Equipos que pueden usar este recurso
admin-resource-teams-help = Los administradores de estos equipos pueden asociar el recurso a sus tipos de evento de equipo. Vacío: solo administración global.
admin-no-teams = Aún no hay equipos.
admin-save-resource = Guardar el recurso
admin-add-resource = Añadir un recurso
admin-jitsi = Jitsi (enlaces de reunión generados automáticamente)
admin-jitsi-help = Cuando la ubicación de un tipo de evento es «Jitsi (sala generada automáticamente)», calrs crea una URL de sala nueva para cada reserva añadiendo el patrón de abajo a tu URL base de Jitsi. No hace falta ninguna llamada a una API externa.
admin-display-name = Nombre visible
admin-jitsi-display-name-placeholder = p. ej. Meet DYB
admin-jitsi-display-name-help = Se muestra a los invitados en el selector de huecos y en el formulario de reserva. Si lo dejas vacío, se usa «Videollamada».
admin-room-pattern = Patrón del nombre de sala
admin-jitsi-disable-help = Deja vacía la URL base para desactivar la generación automática de Jitsi.
admin-save-jitsi = Guardar los ajustes de Jitsi
admin-meeting-webhook = Webhook de reunión (proveedor propio)
admin-webhook-url = URL del webhook
admin-webhook-display-name-placeholder = p. ej. Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Se muestra a los invitados en lugar de la etiqueta genérica «Videollamada».
admin-authentication = Autenticación
admin-auth-none = Ninguna
admin-auth-hmac = HMAC-SHA256 (cabecera X-Calrs-Signature)
admin-shared-secret = Secreto compartido
admin-webhook-disable-help = Deja vacía la URL para desactivar el webhook de reunión.
admin-save-webhook = Guardar los ajustes del webhook
admin-smtp = Ajustes de SMTP
admin-smtp-test-sent = Correo de prueba enviado.
admin-smtp-test-failed = No se ha podido enviar el correo de prueba. Revisa los registros del servidor y tus ajustes de SMTP.
admin-smtp-env-error = Error en la configuración de SMTP del entorno:
admin-smtp-host = Servidor:
admin-smtp-from = Remitente:
admin-smtp-enabled = SMTP activado
admin-host = Servidor
admin-port = Puerto
admin-tls-mode = Modo TLS
admin-tls-starttls = STARTTLS (puerto 587)
admin-tls-implicit = TLS implícito (puerto 465)
admin-tls-none = Ninguno, sin cifrar (solo MTA local)
admin-smtp-username-hint = (déjalo vacío para un relay sin autenticación)
admin-from-email = Correo del remitente
admin-from-name = Nombre del remitente
admin-save-smtp = Guardar los ajustes de SMTP
admin-send-test-email = Enviar un correo de prueba a
admin-send-test-email-hint = (por defecto, el correo de tu cuenta)
admin-send-test-email-btn = Enviar el correo de prueba
admin-smtp-clear-confirm = ¿Eliminar la configuración de SMTP guardada en la base de datos?
admin-clear-db-config = Borrar la configuración de la base de datos
admin-sms = Ajustes de SMS
admin-sms-help = Opcional. Solo se envían SMS en las reservas de tipos de evento con las «Notificaciones por SMS» activadas, y solo si el invitado ha dejado un número de teléfono.
admin-sms-test-sent = Mensaje de prueba enviado.
admin-sms-test-checked = Credenciales aceptadas.
admin-sms-test-error = La pasarela de SMS ha rechazado la petición.
admin-sms-captcha-warning = El formulario de reserva es público y el número de destino lo pone el invitado, así que un SMS sin captcha es un relay abierto que otra persona puede pagarte. Configura el captcha de arriba y restringe los países de destino en los ajustes de tu pasarela.
admin-sms-sent-today = Enviados hoy:
admin-sms-segments-today = Segmentos facturados hoy:
admin-sms-unknown-today = Sin respuesta de la pasarela, contados en el límite:
admin-sms-of-cap = de { $cap }
admin-sms-config-error = Error en la configuración de SMS:
admin-sms-gateway = Pasarela:
admin-sms-account = Cuenta:
admin-sms-sender = Remitente:
admin-sms-enabled = SMS activados
admin-sms-gateway-label = Pasarela
admin-required-on-switch = Obligatorio al cambiar de pasarela
admin-sms-docs = Documentación de la API de { $provider }
admin-sms-country = Prefijo de país por defecto
admin-sms-country-hint = (se usa cuando los invitados escriben un número local)
admin-sms-daily-cap = Límite diario
admin-sms-daily-cap-hint = (segmentos SMS facturados por día UTC para toda la instancia, 0 para no poner límite)
admin-sms-daily-cap-help = Un mensaje de hasta 160 caracteres es un segmento, o de hasta 70 si contiene un carácter fuera del alfabeto GSM; uno más largo se factura a un segmento por cada 153 caracteres (67), y los mensajes de prueba también cuentan. Superado el límite, calrs deja de enviar SMS y sigue enviando correos, de modo que ninguna reserva falle porque se haya agotado el presupuesto de SMS.
admin-save-sms = Guardar los ajustes de SMS
admin-send-test-sms = Enviar un mensaje de prueba a
admin-send-test-sms-hint-check = (déjalo vacío para comprobar solo las credenciales)
admin-send-test-sms-hint-e164 = (formato E.164)
admin-test-gateway = Probar la pasarela
admin-sms-clear-confirm = ¿Eliminar la configuración de SMS guardada en la base de datos?
admin-sms-allow-all = Permitir que cualquier usuario active los SMS en sus tipos de evento
admin-sms-allow-all-help = Desactivado por defecto: los SMS gastan saldo de la cuenta configurada aquí, así que solo administración puede poner un tipo de evento en modo SMS.
admin-save-policy = Guardar la política
admin-guest-footer = Pie de página de los correos a invitados
admin-guest-footer-help = Un texto breve que se añade al final de cada correo enviado a invitados y asistentes: confirmaciones, recordatorios, cancelaciones, etc. Los correos al anfitrión y al miembro del equipo que asumió la reserva no cambian.
admin-guest-footer-default = Pie de página predeterminado
admin-guest-footer-default-help = Se usa cuando un tipo de evento no tiene pie de página propio. El mismo texto se envía en todos los idiomas. Solo negrita, cursiva y enlaces.
admin-guest-footer-allow-all = Permitir que cualquier usuario defina un pie de página en sus tipos de evento
admin-guest-footer-allow-all-help = Desactivado por defecto: el pie de página sale en nombre de esta instancia, así que solo los administradores pueden escribirlo. Un pie de página definido en un tipo de evento sustituye al predeterminado de arriba.
admin-save-guest-footer = Guardar el pie de página

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Copiar
admin-copied = Copiado
admin-sections = Secciones de administración
admin-tab-overview = Resumen
admin-tab-users = Usuarios
admin-tab-access = Acceso y seguridad
admin-tab-notifications = Correo y SMS
admin-tab-meetings = Enlaces de reunión
admin-tab-resources = Recursos
admin-tab-branding = Marca
admin-tab-system = Sistema
admin-att-title = Requiere atención
admin-mast-users = { $count ->
    [one] { $count } usuario
   *[other] { $count } usuarios
}
admin-mast-bookings = { $count ->
    [one] { $count } reserva
   *[other] { $count } reservas
}
admin-mast-attention = { $count ->
    [one] { $count } asunto requiere atención.
   *[other] { $count } asuntos requieren atención.
}
admin-mast-clear = Nada requiere atención.
admin-sev-failing = Falla
admin-sev-missing = Falta
admin-sev-off = Apagado
admin-sev-exposed = Expuesto
admin-sev-expiring = Caduca
admin-sev-stale = Atrasado
admin-fig-title = Cifras clave
admin-chart-week-short = Sem. { $week }
admin-chart-now = ahora
admin-chart-ended-key = Canceladas o rechazadas, contadas bajo cada semana
admin-pct = { $value } %
admin-att-review = Revisar
admin-att-smtp-error = La configuración SMTP del entorno no es válida: no se envía ningún correo.
admin-att-smtp-missing = El correo no está configurado: invitados y anfitriones no reciben confirmaciones, recordatorios ni cancelaciones.
admin-att-smtp-disabled = El envío de correo está desactivado.
admin-att-sources-failing = Fuentes de calendario que no se sincronizan
admin-att-writeback = Próximas reservas que faltan en el calendario del anfitrión
admin-att-sms-captcha = Los SMS están configurados sin captcha: el formulario público de reserva puede usarse para enviar mensajes de pago.
admin-att-resources-failing = Feeds de recursos que no se sincronizan
admin-att-pending-expiring = Solicitudes pendientes que caducan en 24 horas
admin-att-sources-stale = Fuentes de calendario sin sincronizar desde hace más de 24 horas
admin-att-base-url = La URL base pública no está definida: los enlaces de los correos y las redirecciones del inicio de sesión único pueden no funcionar.
admin-kpi-bookings = Reservas, últimos 30 días
admin-kpi-prev = 30 días anteriores: { $count }
admin-kpi-upcoming = Próximas reuniones
admin-kpi-upcoming-week = Próximos 7 días: { $count }
admin-kpi-pending = Solicitudes pendientes
admin-kpi-pending-expiring = Caducan en 24 horas: { $count }
admin-kpi-pending-none = Nada pendiente de aprobación
admin-kpi-pending-ok = Ninguna caduca en 24 horas
admin-kpi-active = Usuarios activos
admin-kpi-active-sub = Con sesión iniciada en los últimos 30 días, del total de cuentas activas
admin-chart-weekly = Reservas por semana
admin-chart-weekly-help = Reservas hechas cada semana durante las últimas 12 semanas, según su estado actual.
admin-series-confirmed = Confirmadas
admin-series-pending = Pendientes
admin-series-ended = Canceladas o rechazadas
admin-chart-bar-label = Semana del { $week }: { $confirmed } confirmadas, { $pending } pendientes, { $ended } canceladas o rechazadas
admin-chart-table = Ver como tabla
admin-chart-week = Semana del
admin-chart-total = Total
admin-chart-empty = Ninguna reserva en las últimas 12 semanas.
admin-status-title = Reservas por estado
admin-status-empty = Todavía no hay reservas.
admin-st-cancelled = Canceladas
admin-st-declined = Rechazadas
admin-svc-title = Servicios
admin-svc-email = Correo (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Inicio de sesión único (OIDC)
admin-svc-google = Google Calendar
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Registro abierto
admin-svc-jitsi = Enlaces de reunión Jitsi
admin-svc-webhook = Webhook de reunión
admin-svc-base-url = URL base pública
admin-state-error = error
admin-top-event-types = Tipos de evento más reservados
admin-top-hosts = Anfitriones con más reservas
admin-top-help = Reservas confirmadas hechas en los últimos 90 días.
admin-top-empty = Ninguna reserva confirmada en los últimos 90 días.
admin-top-team = equipo
admin-health-title = Estado de los calendarios
admin-health-help = Estado de sincronización de cada fuente de calendario y reservas que no se pudieron escribir en el calendario de un anfitrión.
admin-health-healthy = Correctas
admin-health-failing = Con errores
admin-health-stale = Sin sincronizar en 24 h
admin-health-disabled = Desactivadas
admin-health-writeback-count = Errores de escritura
admin-health-no-sources = Todavía no hay ninguna fuente de calendario conectada.
admin-health-failing-title = Fuentes que no se sincronizan
admin-health-col-source = Fuente
admin-health-col-owner = Propietario
admin-health-col-error = Último error
admin-health-col-since = Con errores desde
admin-health-attempts = Intentos fallidos: { $count }
admin-health-owner-hint = La disponibilidad se sigue calculando a partir de la última sincronización correcta. El propietario ve el error en su página de fuentes de calendario y recibe un correo si persiste.
admin-health-writeback-title = Reservas que faltan en el calendario del anfitrión
admin-health-col-booking = Reserva
admin-health-col-host = Anfitrión
admin-health-col-retry = Reintento
admin-health-retrying = reintento previsto
admin-health-retry-exhausted = reintentos agotados
admin-health-resources-title = Feeds de recursos que no se sincronizan
admin-inv-title = Inventario
admin-inv-users = Cuentas de usuario
admin-inv-users-sub = Administración: { $admins }, desactivadas: { $disabled }
admin-inv-signin-sub = Contraseña: { $local }, SSO: { $sso }
admin-inv-new-users = Cuentas nuevas, 30 días
admin-inv-mfa-sub = Cuentas locales con dos factores activado
admin-inv-teams = Equipos
admin-inv-groups-sub = Grupos OIDC: { $count }
admin-inv-event-types = Tipos de evento
admin-inv-event-types-sub = Activos: { $enabled }, de equipo: { $team }
admin-inv-bookings = Reservas
admin-inv-bookings-sub = Confirmadas: { $count }
admin-inv-sources = Fuentes de calendario
admin-inv-sources-sub = Activas: { $count }
admin-inv-resources-failing = Feeds con errores: { $count }
admin-inv-sms = SMS, últimos 30 días
admin-inv-sms-today = hoy: { $count }
admin-users-filter-label = Filtrar usuarios
admin-filter-all = Todos
admin-filter-admins = Administración
admin-filter-disabled = Desactivados
admin-filter-never = Nunca han iniciado sesión
admin-provider-local = Contraseña
admin-provider-oidc = SSO
admin-col-user = Usuario
admin-col-role = Rol
admin-col-signin = Acceso
admin-col-last = Último acceso
admin-col-created = Alta
admin-col-actions = Acciones
admin-user-actions = Acciones para { $name }
admin-role-user = miembro
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Eliminar definitivamente
admin-users-shown = %1 de %2 usuarios

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = ¿Eliminar de forma permanente al usuario { $email }?{"\u000A"}{"\u000A"}Se borrarán su cuenta de usuario, su perfil de agenda, sus fuentes de calendario, sus tipos de evento y todos los datos que le pertenezcan en exclusiva. Las reservas pasadas se borrarán junto con sus tipos de evento.{"\u000A"}{"\u000A"}Para usuarios de OIDC/SSO: si el registro automático está activado, esta persona se volverá a crear la próxima vez que inicie sesión.{"\u000A"}{"\u000A"}Esta acción no se puede deshacer.
admin-system-settings-help = URL pública y ajustes de seguridad de red. También se pueden definir con las variables de entorno <code>CALRS_BASE_URL</code> y <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. Si una variable de entorno está definida, <strong>tiene prioridad</strong> sobre el valor de abajo.
admin-set-by-env = definido por el entorno ({ $var }), tiene prioridad sobre el valor guardado
admin-google-help = Para activar la integración con Google Calendar, crea credenciales OAuth2 en la <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. Activa la <strong>CalDAV API</strong> (lectura de horas ocupadas y escritura de reservas) y la <strong>Google Calendar API</strong> (enlaces de Google Meet), y añade { $redirect_uri } como URI de redirección autorizada.
admin-room-pattern-help = Comodines disponibles: <code>{"{"}username{"}"}</code> (anfitrión), <code>{"{"}event{"}"}</code> (identificador del tipo de evento), <code>{"{"}date{"}"}</code> (AAAAMMDD), <code>{"{"}random{"}"}</code> (8 caracteres). Por defecto: { $default }.
admin-room-pattern-warning = Sin <code>{"{"}random{"}"}</code> el nombre de la sala es predecible: dos invitados que reserven el mismo tipo de evento el mismo día acabarán en la misma sala y podrán ver la reunión del otro. Las salas fijas están permitidas (por ejemplo, una sala personal por anfitrión), pero actívalo solo si entiendes lo que implica.
admin-meeting-webhook-help = Cuando la ubicación de un tipo de evento es «Webhook (proveedor propio)», calrs envía los datos de la reserva por POST a esta URL al confirmarla y espera como respuesta un cuerpo JSON <code>{"{"}"url": "https://..."{"}"}</code>.
admin-auth-hmac-help = Con HMAC, calrs envía <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> calculado sobre el cuerpo original de la petición.
admin-tls-none-warning = Elige <strong>Ninguno</strong> solo para un relay en esta misma máquina que no ofrezca STARTTLS o cuyo certificado sea autofirmado. El correo, y las credenciales que lleve, viajarán sin cifrar.
admin-smtp-env-error-help = Corrige las variables de entorno <code>CALRS_SMTP_*</code>, o quítalas para gestionar el SMTP desde la base de datos aquí.
admin-smtp-env-managed = Gestionado mediante <strong>variables de entorno</strong> (tienen prioridad sobre la base de datos). Cambia las variables <code>CALRS_SMTP_*</code>, o quítalas para gestionar el SMTP desde aquí.
admin-smtp-env-help = También puedes configurarlo con variables de entorno (que tienen prioridad sobre esto): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> o <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Solo <code>CALRS_SMTP_HOST</code> y <code>CALRS_SMTP_FROM_EMAIL</code> son obligatorias; omite el usuario y la contraseña para retransmitir a través de un MTA local sin autenticación.
admin-sms-env-error-help = Corrige las variables de entorno <code>CALRS_SMS_*</code>, o quítalas para gestionar los SMS desde la base de datos aquí.
admin-sms-env-managed = Gestionado mediante <strong>variables de entorno</strong> (tienen prioridad sobre la base de datos). Cambia las variables <code>CALRS_SMS_*</code>, o quítalas para gestionar los SMS desde aquí.
admin-sms-env-help = También puedes configurarlo con variables de entorno (que tienen prioridad sobre esto): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>El modo de prueba de Twilio está activado</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Los invitados reciben la plantilla predefinida de Twilio <code>sms_appointment_reminders</code> en lugar del mensaje real, y solo se llega a los números verificados en tu consola de Twilio. Es una ayuda para probar con cuentas de prueba. Quita la variable antes de aceptar reservas.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Elige el protocolo que habla tu servidor. EWS está pensado para Exchange 2019/2016/2013 instalado en tus servidores.

admin-sms-going-live = <strong>Antes de ponerlo en producción:</strong> restringe los países de destino en tu pasarela (en Twilio se llama Geo Permissions), mantén la cuenta de prepago sin recarga automática, y deja el captcha activado. Entre esas tres medidas queda acotado lo que puede costarte un intento de SMS pumping.

troubleshoot-heading = Diagnóstico de disponibilidad

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = El nombre y el identificador son obligatorios.
form-error-team-name-length = El nombre no puede superar los 255 caracteres.
form-error-team-description-length = La descripción no puede superar los 5000 caracteres.
form-error-slug-charset = El identificador solo puede contener minúsculas, números y guiones.
form-error-slug-reserved = Este identificador está reservado. Por favor, elige otro.
form-error-team-slug-taken = Ya existe un equipo con este identificador.
form-error-title-required = Hace falta un título para generar el identificador.
form-error-event-type-slug-taken = Ya existe un tipo de evento con este identificador.
form-error-event-type-slug-taken-team = Ya existe un tipo de evento con este identificador en este equipo.
form-error-event-type-title-required = El título es obligatorio.
form-error-event-type-title-length = El título debe tener 255 caracteres como máximo.
form-error-event-type-duration = La duración debe ser un número entero de minutos, de 1 a 1440 (24 horas).
form-error-event-type-number = Los márgenes, la antelación mínima, el recordatorio y los invitados adicionales deben ser números enteros, 0 o más.
form-error-event-type-horizon = El horizonte de reserva debe ser un número entero de días, 0 o más. Déjalo vacío para no poner límite.
form-error-location-required = Los datos de la ubicación son obligatorios (por ejemplo, un enlace de videollamada, un teléfono o una dirección).
form-error-bookable-range-order = La fecha de fin debe ser igual o posterior a la fecha de inicio.
form-error-bookable-range-invalid = Introduce las fechas con el formato AAAA-MM-DD.
form-error-not-team-admin = No eres administrador de este equipo.
form-error-no-account = No se ha encontrado ningún perfil de agenda. Por favor, habla con administración.
form-error-all-fields-required = Todos los campos son obligatorios.
form-error-encryption = Error de cifrado.
form-error-connection-failed = La conexión ha fallado: { $error }. Revisa la URL y las credenciales, o marca «Omitir la prueba de conexión» para guardar de todos modos.

# Settings page flash (src/web/mod.rs)

settings-saved = Ajustes guardados.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = El nombre debe tener entre 1 y 255 caracteres.
settings-error-username-length = El nombre de usuario debe tener al menos 2 caracteres.
settings-error-username-taken = Ese nombre de usuario ya está en uso.
settings-error-booking-email = Por favor, introduce una dirección de correo de reservas válida.
settings-error-save-failed = No se han podido guardar los ajustes.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = No se ha encontrado el equipo, o no eres administrador de él.
error-team-not-found = No se ha encontrado el equipo.
error-event-type-not-found = No se ha encontrado el tipo de evento.
error-decrypt-failed = No se han podido descifrar las credenciales guardadas.
error-source-not-found = No se ha encontrado la fuente.
error-source-no-password = Esta fuente no tiene contraseña guardada.
error-oauth-invalid-state = Parámetro de estado no válido. Por favor, inténtalo de nuevo.
error-oauth-no-code = No se ha recibido ningún código de autorización.
error-oauth-not-configured = Google OAuth2 no está configurado.
error-no-scheduling-account = No se ha encontrado ningún perfil de agenda.
error-private-event-type-not-found = No se ha encontrado el tipo de evento privado.
error-access-denied = Acceso denegado.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = Este hueco ya no está disponible.
error-slot-too-soon = Este hueco ya no está disponible (demasiado pronto).
error-slot-beyond-horizon = Este hueco queda fuera del periodo de reserva.
error-slot-not-yet-bookable = Este horario todavía no está abierto a reservas.
error-invite-required = Este tipo de evento requiere un enlace de invitación.
error-invite-invalid = Enlace de invitación no válido.
error-invite-expired = Este enlace de invitación ha caducado.
error-invite-used = Este enlace de invitación ya se ha usado.
error-invalid-date = Fecha no válida.
error-invalid-time = Hora no válida.
error-invalid-date-format = Formato de fecha no válido.
error-invalid-time-format = Formato de hora no válido.
error-too-many-bookings = Demasiados intentos de reserva. Por favor, inténtalo de nuevo en unos minutos.
error-too-many-requests = Demasiadas peticiones. Por favor, inténtalo de nuevo más tarde.
error-no-members-available = Ningún miembro del equipo está disponible para este hueco.
error-dynamic-group-public-only = Los enlaces de grupo dinámicos solo están disponibles para tipos de evento públicos.
error-user-not-found = Usuario no encontrado.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Ha fallado la verificación del captcha
bae-title-invalid-booking = Datos de la reserva no válidos
bae-title-unavailable = No disponible ahora mismo
bae-title-cannot-approve = No se puede aprobar esta reserva
bae-title-invalid-link = Enlace no válido
bae-title-invalid-or-expired = Enlace no válido o caducado
bae-title-booking-not-found = Reserva no encontrada
bae-title-already-approved = Ya aprobada
bae-title-already-declined = Ya rechazada
bae-title-already-cancelled = Ya cancelada
bae-title-booking-cancelled = Reserva cancelada
bae-title-booking-declined = Reserva rechazada

# Booking action error page: bodies

bae-body-go-back = Por favor, vuelve atrás e inténtalo de nuevo.
bae-body-unavailable = El anfitrión no acepta más reservas para esta fecha. Por favor, elige otra fecha o vuelve más tarde.
bae-body-resource-gone = Un recurso necesario ya no está disponible a esta hora. Pide al invitado que elija otro hueco.
bae-body-no-claim-token = No se ha proporcionado ningún token.
bae-body-claim-invalid = Este enlace ya no es válido.
bae-body-booking-gone = Esta reserva ya no existe.
bae-body-decline-link-invalid = Este enlace de rechazo no es válido, ha caducado, o la reserva ya se ha procesado.
bae-body-cancel-link-invalid = Este enlace de cancelación no es válido, ha caducado, o la reserva ya se ha cancelado.
bae-body-cancel-link-invalid-short = Este enlace de cancelación no es válido o ha caducado.
bae-body-reschedule-link-invalid = Este enlace de reprogramación no es válido, ha caducado, o la reserva ya se ha procesado.
bae-body-approval-link-invalid = Este enlace de aprobación no es válido o ha caducado.
bae-body-already-approved = Esta reserva ya se ha aprobado.
bae-body-already-declined = Esta reserva ya se ha rechazado.
bae-body-already-cancelled = Esta reserva ya se ha cancelado.
bae-body-was-cancelled = Esta reserva se canceló.
bae-body-declined-by-host = El anfitrión ha rechazado esta reserva.

# Booking form validation (src/web/mod.rs)

validate-name-length = El nombre debe tener entre 1 y 255 caracteres.
validate-email-length = El correo debe tener entre 1 y 255 caracteres.
validate-email-invalid = Por favor, introduce una dirección de correo válida.
validate-notes-length = Las notas no pueden superar los 5000 caracteres.
validate-date-too-far = No se puede reservar con más de un año de antelación.
validate-guest-footer-too-long = El pie de página del correo no puede superar los 500 caracteres.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = Este tipo de evento no admite invitados adicionales.
guests-too-many =
    { $max ->
        [one] Puedes añadir como máximo un invitado adicional.
       *[other] Puedes añadir como máximo { $max } invitados adicionales.
    }
guests-invalid-email = Correo de invitado adicional no válido: { $email }
dynamic-group-min-usernames = Los enlaces de grupo dinámico necesitan al menos dos nombres de usuario.
dynamic-group-user-not-found = Usuario «{ $username }» no encontrado.
dynamic-group-user-opted-out = El usuario «{ $username }» no ha activado los enlaces de grupo dinámico.

error-slot-unavailable-member = Este hueco ya no está disponible ({ $username } tiene un conflicto).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Solicitud caducada: { $event }, { $date } a las { $time } ({ $tz }). Sin respuesta a tiempo, elige otra hora.
email-pending-expired-status = Solicitud caducada
email-pending-expired-headline = Tu solicitud de reserva ha caducado: el anfitrión no respondió a tiempo. Elige otra hora, por favor.
email-pending-expired-action = Elegir otra hora
bae-body-host-busy = El anfitrión (o un miembro necesario del equipo) ya no está libre a esta hora. Pide al invitado que elija otro hueco.
bae-body-host-not-synced = El calendario de Microsoft de un anfitrión aún no ha terminado su primera sincronización, así que calrs no puede saber si esta hora está libre. Vuelve a intentarlo en un minuto o revisa el error de sincronización de la fuente en Fuentes de calendario.
bookings-error-generic = Algo salió mal.
bookings-error-no-bookable-dates = Este tipo de evento ya no tiene fechas reservables, así que el invitado no podría elegir otra hora. Amplía primero su periodo de reserva.
bookings-error-reschedule-pending = Ya se pidió al invitado que eligiera otro horario y todavía no ha respondido.
bookings-error-reschedule-resend-too-soon = La solicitud se envió al invitado hace menos de una hora. Inténtalo más tarde.
bookings-resend-reschedule = Reenviar solicitud
bookings-resend-reschedule-hint = Enviar de nuevo el mismo enlace al invitado (como mucho una vez por hora)
troubleshoot-detail-pending-request = { $title } (solicitud pendiente)
troubleshoot-detail-claimed-booking = { $title } (reserva tomada)
troubleshoot-detail-unsupported-recurrence = { $calendar } (regla de repetición que calrs no puede leer, contada como ocupada desde su inicio)
etf-pending-blocks-slot = Las solicitudes pendientes bloquean el hueco
etf-pending-blocks-slot-help = Mientras una solicitud espera tu respuesta, nadie más puede reservar esa hora, ni en este tipo de evento ni en los demás.
etf-pending-expiry = Caducidad de las solicitudes
etf-pending-expiry-help = Una solicitud que no hayas respondido para entonces se rechaza automáticamente y se pide al invitado que elija otra hora. Termina antes si la reunión está demasiado cerca para que otra persona reserve ese hueco. Recibes un recordatorio a mitad de plazo.
etf-pending-expiry-never = Nunca

etf-pending-expiry-hours =
    { $hours ->
        [one] Tras { $hours } hora
       *[other] Tras { $hours } horas
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Enviado por
email-sender-via = { $host } vía { $instance }
email-date-at-time = { $date } a las { $time }
email-detail-phone = Teléfono:
email-detail-expires = Caduca:
email-detail-new-date = Nueva fecha:
email-detail-new-time = Nueva hora:
email-detail-previous = Anterior:
email-detail-requested = Solicitada:
email-detail-originally = Originalmente:
email-detail-organizer = Organizador:
email-detail-booked-by = Reservado por:
email-detail-invited-by = Invitado por:
email-detail-message = Mensaje:
email-action-approve = Aprobar
email-action-decline = Rechazar
email-action-pick-new-time = Elegir una nueva hora
email-host-approve-line = Aprobar: { $url }
email-host-decline-line = Rechazar: { $url }
email-host-approval-dashboard = Inicia sesión en tu panel para confirmar o rechazar esta reserva.
email-host-new-subject = Nueva reserva: { $event }, { $guest } ({ $date })
email-host-new-heading = ¡Nueva reserva!
email-host-new-message = { $guest } ha reservado una cita contigo.
email-host-confirmed-subject = Confirmada: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Reserva confirmada
email-host-confirmed-message = Has aprobado la reserva con { $guest }.
email-host-confirmed-footer = El evento se ha añadido a tu calendario.
email-host-sync-failure-subject = Acción necesaria: calendario no actualizado para { $event } ({ $date })
email-host-sync-failure-heading = Tu calendario no se ha actualizado
email-host-sync-failure-intro = Esta reserva ha cambiado de hora, pero calrs no ha podido actualizar el evento en tu Google Calendar. El invitado tiene la nueva hora; tu calendario sigue mostrando la anterior.
email-host-sync-failure-action = Abre el evento en Google Calendar y muévelo a la hora indicada arriba. Mueve el evento existente en lugar de crearlo de nuevo, o el enlace de Google Meet que ya tiene el invitado dejará de funcionar.
email-writeback-failure-subject = Acción necesaria: { $event } ({ $date }) no está en tu calendario
email-writeback-failure-heading = Falta una reserva en tu calendario
email-writeback-failure-intro = calrs no pudo añadir esta reserva a tu calendario, ni siquiera tras varios intentos. La reserva está confirmada y el invitado tiene la invitación.
email-writeback-failure-action = Añade tú mismo el evento a tu calendario para no perdértelo y revisa la fuente de calendario en calrs. calrs seguirá reintentándolo unas horas más; no volverás a recibir este correo para esta reserva.
email-detail-error = Error:
email-source-failure-subject = Acción necesaria: la fuente de calendario «{ $source }» no se sincroniza
email-source-failure-heading = Una fuente de calendario dejó de sincronizarse
email-source-failure-intro = calrs lleva más de una hora sin poder sincronizar esta fuente de calendario. Tus páginas de reserva siguen ofreciendo horarios, pero se basan en la última sincronización correcta, así que no tienen en cuenta los eventos añadidos o movidos desde entonces.
email-source-failure-action = Revisa la fuente en la página Fuentes de calendario: lo habitual es una contraseña caducada o un acceso revocado. Solo volverás a saber de esta fuente si se recupera y vuelve a fallar.
email-detail-source = Fuente de calendario:
email-detail-failing-since = Falla desde:
email-host-reminder-subject = Recordatorio: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Próxima reserva
email-host-reminder-message = Recordatorio: tienes pronto una reserva con { $guest }.
email-host-cancel-subject = Cancelada: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = Has cancelado esta reserva.
email-host-cancel-message-by-guest = { $guest } ha cancelado su reserva.
email-host-approval-subject = Acción necesaria: { $event }, { $guest } ({ $date })
email-host-approval-heading = Acción necesaria
email-host-approval-message = { $guest } quiere reservar una cita contigo.
email-host-approval-reminder-subject = Recordatorio: { $guest } espera tu respuesta ({ $event }, { $date })
email-host-approval-reminder-heading = Recordatorio: acción necesaria
email-host-approval-reminder-message = { $guest } sigue esperando tu respuesta. Si no respondes, la solicitud se rechazará automáticamente el { $deadline }.
email-host-approval-footer = También puedes gestionarlo desde tu panel.
email-host-expired-subject = Caducada: { $event } con { $guest } ({ $date })
email-host-expired-heading = Solicitud de reserva caducada
email-host-expired-message = Nadie respondió a la solicitud de { $guest } antes del plazo, así que se rechazó automáticamente y se pidió al invitado que eligiera otra hora.
email-host-expired-footer = Puedes cambiar cuánto esperan las solicitudes en la configuración del tipo de evento.
email-host-reschedule-request-subject = Solicitud de reprogramación: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } quiere reprogramar su reserva.
email-watcher-claim-subject = Disponible para asumir: { $event }, { $guest } ({ $date })
email-watcher-claim-message = Hay una nueva reserva disponible para asumir. Haz clic abajo para unirte como participante.
email-watcher-claim-link = Asumir esta reserva: { $url }
email-watcher-claim-footer = También puedes asumirla desde tu panel.
email-claim-confirmed-subject = Reserva asumida: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = Se te añadirá como participante en esta reunión.
email-attendee-greeting = Hola,
email-attendee-message = Te han añadido como participante en una reserva.
email-attendee-rescheduled-message = Una reserva en la que participas ha cambiado de horario.
email-attendee-cancelled-message = Una reserva en la que participas ha sido cancelada.
email-attendee-cancelled-subject = Cancelada: { $event }
email-original-booking-cancelled = Tu reserva original también queda cancelada.
email-pick-new-time-subject = Reprogramación: { $event }, elige una nueva hora
email-pick-new-time-message = { $host } necesita reprogramar tu reserva. Elige una nueva hora, por favor.
email-pick-new-time-link = Elegir una nueva hora: { $url }
email-rescheduled-message = { $host } ha reprogramado tu reserva.
email-reschedule-approved-message = { $host } ha confirmado el nuevo horario de tu reserva.
email-rescheduled-ics-attached-plain = Se adjunta una invitación de calendario actualizada.
email-rescheduled-ics-attached-html = Se adjunta una invitación de calendario actualizada a este correo.
email-need-to-reschedule = ¿Necesitas reprogramar? { $url }
email-invite-subject = { $host } te ha invitado a reservar: { $event }
email-invite-message = { $host } te ha invitado a reservar: { $event }
email-invite-link = Haz clic en el enlace de abajo para elegir una hora:
email-invite-action = Elegir una hora
email-cancel-reason-calendar-deleted = El anfitrión eliminó el evento del calendario.

# Embed snippet generator (templates/embed.html)
embed-page-title = Insertar — { $title }
embed-heading = Insertar: { $title }
embed-subtitle = Genera un fragmento de código para insertar este tipo de evento en tu propio sitio web.
embed-warn-internal = Atención: este tipo de evento es <strong>interno</strong>. Los visitantes del sitio insertado necesitarán un enlace de invitación válido para reservar, y el fragmento generado no lo incluye. Considera cambiar la visibilidad a pública para insertarlo directamente.
embed-warn-private = Atención: este tipo de evento es <strong>privado</strong>. Los visitantes del sitio insertado necesitarán un enlace de invitación válido para reservar, y el fragmento generado no lo incluye. Considera cambiar la visibilidad a pública para insertarlo directamente.
embed-warn-private-team = Atención: este equipo es <strong>privado</strong>. Los visitantes del sitio insertado no pueden reservar sin el enlace de invitación del equipo, y el fragmento generado no lo incluye. Considera hacer público el equipo para insertarlo directamente.
embed-need-username = Debes definir un <strong>nombre de usuario</strong> antes de poder insertar este tipo de evento: el enlace de inserción es { $path }. { $link } y vuelve aquí.
embed-need-username-link = Define un nombre de usuario en los ajustes
embed-username-placeholder = usuario
embed-tab-inline = En línea
embed-tab-floating = Botón flotante
embed-tab-element = Clic en un elemento
embed-layout = Diseño
embed-theme = Tema
embed-theme-auto = Automático (según el visitante)
embed-brand-color = Color de marca
embed-use-org-color = Usar el color de la organización
embed-fix-time-format = Formato horario fijo (oculta el selector 12h/24h)
embed-fixed-tz = Mostrar las horas en la zona horaria del evento (oculta el selector de zona horaria)
embed-fixed-tz-hint = Ideal para citas presenciales. Los visitantes ven la hora local del evento, con la zona horaria indicada.
embed-button-text = Texto del botón
embed-button-default = Reservar una reunión
embed-button-position = Posición del botón
embed-pos-bottom-right = Abajo a la derecha
embed-pos-bottom-left = Abajo a la izquierda
embed-pos-top-right = Arriba a la derecha
embed-pos-top-left = Arriba a la izquierda
embed-button-colors = Colores del botón
embed-button-fg-placeholder = texto
embed-button-colors-hint = Fondo / texto
embed-show-icon = Mostrar icono de calendario
embed-element-help = Inserta el fragmento una sola vez en tu sitio y luego añade los atributos data indicados a cualquier elemento clicable (botón, enlace, div) que deba abrir la ventana de reserva.
embed-snippet = Fragmento de código
embed-loading = Cargando…
embed-preview = Vista previa en directo
embed-preview-back = volver a la vista previa
embed-preview-floating-hint = Haz clic en el botón para simular la ventana de reserva
embed-preview-element-hint = Disparadores de demostración: en tu sitio, añade los atributos data del fragmento a cualquier elemento. Haz clic en cualquiera de ellos para probar la ventana:
embed-preview-text-link = o haz clic en este enlace de texto
embed-snippet-attr-comment = Añade estos atributos a cualquier elemento clicable de tu página:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date } a las { $start } – { $end }
base-impersonating = Estás suplantando a { $name }
slots-rescheduling-banner = Reprogramando: { $title } (actualmente { $date } a las { $time })
slots-invite-required-title = Para reservar se necesita un enlace de invitación
team-settings-slug-url = Se usa en la URL del equipo: { $url }
team-event-type-no-teams = Todavía no hay equipos.
team-event-type-not-team-admin = No eres administrador de ningún equipo.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = La integración con Google Calendar no está configurada. Pide a tu administrador que configure las credenciales OAuth2 de Google en el panel de administración.
google-error-no-base-url = La URL base pública no está configurada. Defínela con la variable de entorno CALRS_BASE_URL o en el panel de administración, en Ajustes del sistema, antes de usar los flujos OAuth2.
google-error-authorization = La autorización de Google ha fallado: { $error }
google-error-token-exchange = El intercambio de token ha fallado: { $error }
google-error-account-email = No se pudo obtener el correo de la cuenta de Google: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = URL del feed no válida: { $error }
admin-resource-feed-check-failed = La comprobación del feed ha fallado: { $error }
admin-resource-caldav-invalid = URL de CalDAV no válida: { $error }
admin-resource-credentials-failed = No se pudieron guardar las credenciales: { $error }
admin-resource-added = Recurso «{ $name }» añadido. Eventos en caché: { $count }.
admin-resource-updated = Recurso actualizado. Eventos en caché: { $count }.
admin-resource-deleted = Recurso eliminado.
admin-resource-not-found = Recurso no encontrado.
admin-resource-synced = Feed sincronizado. Eventos en caché: { $count }.
admin-resource-sync-error = La sincronización ha fallado: { $error }
admin-resource-no-caldav-url = No hay ninguna URL de CalDAV configurada y no se pudo deducir ninguna de la URL del feed.
admin-resource-no-write-credentials = No hay credenciales de escritura disponibles (no hay cuenta de servicio y ningún miembro que lo haya permitido tiene una fuente de calendario compatible).
admin-resource-write-passed = Prueba de escritura superada con { $user } (creado: { $created }, limpiado: { $cleaned }).
admin-resource-write-verified = verificado
admin-resource-write-unverified = sin verificar
admin-resource-write-check-calendar = revisa el calendario del recurso
admin-resource-write-failed = La prueba de escritura ha fallado. Último error: { $error }
admin-base-url-invalid = La URL base debe ser una URL http(s) absoluta, p. ej. https://cal.example.com
admin-company-link-invalid = El enlace de la empresa debe empezar por http:// o https://
admin-smtp-host-required = El servidor SMTP es obligatorio.
admin-smtp-from-invalid = Introduce una dirección de correo de remitente válida.
admin-smtp-port-invalid = El puerto SMTP debe ser un número entre 1 y 65535.
admin-smtp-tls-invalid = El modo TLS debe ser «starttls», «tls» o «none».
admin-smtp-password-required = Se necesita una contraseña al configurar SMTP por primera vez.
admin-sms-switch-needs-secret = Para cambiar de pasarela SMS debes introducir la credencial de esa pasarela.
admin-sms-settings-invalid = Ajustes de SMS: { $error }.
admin-sms-sender-format = Un remitente SMS numérico debe estar en formato internacional, p. ej. +34612345678.
admin-sms-not-configured = Los SMS no están configurados.
admin-sms-load-failed = No se pudo cargar la configuración de SMS.
admin-sms-check-accepted = La pasarela ha aceptado las credenciales.
admin-sms-bad-number = Ese número de teléfono no es válido.
admin-sms-test-body = Mensaje de prueba de calrs. Tu pasarela SMS funciona.
admin-sms-test-accepted = La pasarela ha aceptado el mensaje de prueba.
admin-sms-test-over-cap = Se ha alcanzado el límite diario de SMS, así que no se ha enviado el mensaje de prueba. Los mensajes de prueba cuentan para el límite diario como los demás.
admin-sms-test-ledger-failed = No se pudo registrar el uso de SMS, así que no se ha enviado el mensaje de prueba.

## Local multi-factor authentication

mfa-title = Autenticación de dos factores
mfa-invalid = La verificación ha fallado. Comprueba tu contraseña o código. Cada código solo se puede usar una vez; espera uno nuevo si es necesario. Tras demasiados intentos, espera 15 minutos. Si la configuración ha caducado, empieza de nuevo.
mfa-restart = Volver al inicio de sesión
mfa-manage = Gestionar la autenticación de dos factores
mfa-recovery-help = Guarda estos códigos de recuperación en un lugar seguro. Solo se muestran una vez. Cada código sustituye a un código de tu aplicación para un solo uso. Los nuevos códigos reemplazan a todos los anteriores.
mfa-continue = Continuar al panel
mfa-continue-consent = Continuar a la página de aprobación
mfa-enabled = La autenticación de dos factores está activada.
mfa-disabled = La autenticación de dos factores está desactivada.
mfa-required-help = Tu administrador exige autenticación de dos factores para las cuentas locales. No puedes desactivarla.
mfa-code = Código de la aplicación o de recuperación
mfa-regenerate = Generar nuevos códigos de recuperación
mfa-disable = Desactivar la autenticación de dos factores
mfa-enable = Configurar la autenticación de dos factores
mfa-changes-help = Los cambios requieren tu contraseña. Desactivar la autenticación o reemplazar los códigos también requiere un código y cierra tus otras sesiones.
mfa-back = Volver a los ajustes
mfa-setup-help = Escanea este código QR con tu aplicación de autenticación o introduce la clave de abajo. Introduce un código de seis dígitos para terminar. La configuración caduca a los 10 minutos.
mfa-qr-alt = Código QR para configurar la aplicación
mfa-login-help = Introduce un código de tu aplicación de autenticación o uno de tus códigos de recuperación. Este inicio de sesión caduca a los 10 minutos.
mfa-totp-code = Código de seis dígitos de la aplicación
mfa-verify = Verificar
mfa-policy-help = Esta política se aplica a las cuentas locales. SSO utiliza la MFA del proveedor de identidad. Los administradores locales deben configurar MFA antes de cambiar esta política. Exigir MFA cierra las sesiones locales sin verificación MFA y obliga a configurarla en el siguiente inicio de sesión.
mfa-policy = Política MFA de cuentas locales
mfa-optional = Opcional
mfa-required = Obligatoria
mfa-save-policy = Guardar política MFA

# First day of the week (#330)
week-start-label = Primer día de la semana
week-start-inherit-site = Usar el valor predeterminado del sitio
week-start-inherit-owner = Usar el valor predeterminado del propietario

## Booking directory and personal favorites

directory-title = Directorio de reuniones
directory-help = Encuentra el enlace de reunión de un compañero o equipo. Añade las reuniones que compartes a menudo a tus favoritos para verlas en tu panel.
directory-search = Buscar por persona, equipo o título de reunión
directory-find = Buscar
directory-favorites-only = Solo favoritos
directory-favorites = Reuniones favoritas
directory-browse = Explorar directorio
directory-generate = Generar enlace de invitación
directory-invite-help = Invitación de un solo uso, válida durante 7 días.
directory-add = Añadir { $title } a favoritos
directory-remove = Quitar { $title } de favoritos
directory-added = Añadido a favoritos.
directory-removed = Eliminado de favoritos.
directory-error = No se pudo completar esta acción. Actualiza la página e inténtalo de nuevo.
directory-manual-copy = Copia este enlace manualmente:
directory-empty = No se encontraron reuniones. Prueba otra búsqueda.
directory-favorites-empty = No se encontraron favoritos. Añade reuniones a favoritos desde el directorio para verlas aquí.
directory-with-hosts = Con { $names }

microsoft-calendar-title = Calendario de Microsoft 365 / Outlook.com
microsoft-calendar-help = Conecta tu calendario Microsoft mediante consentimiento delegado. Tu cuenta Microsoft puede ser distinta de la cuenta de acceso a calrs. Para Exchange local, usa EWS abajo.
microsoft-calendar-connect = Conectar calendario Microsoft
microsoft-calendar-unconfigured = Un administrador debe configurar primero la aplicación Microsoft.
microsoft-admin-help = Registra una aplicación Web con esta URI de redirección exacta. Solicita permisos delegados Calendars.ReadWrite, User.Read y offline_access, no permisos de aplicación. Cada usuario conecta su propia cuenta. No se necesitan flujos implícitos ni de cliente público.
microsoft-tenant-label = Inquilino de Microsoft
microsoft-tenant-help = common permite deliberadamente cuentas profesionales, educativas y personales si el registro de la aplicación admite ambas categorías. Usa organizations para cuentas profesionales/educativas, consumers para personales, o un UUID de inquilino / dominio verificado para restringir el acceso.
microsoft-admin-save = Guardar configuración Microsoft
microsoft-error-impersonation = No puedes conectar el calendario Microsoft mientras actúas como otro usuario.
microsoft-error-start = No se pudo iniciar la autorización de Microsoft. Revisa la configuración de la aplicación, la URL pública HTTPS y que esta fuente pertenezca a tu cuenta.
microsoft-error-state = El estado de autorización de Microsoft no es válido, ha caducado, ya se usó o tu sesión cambió. Inicia la conexión de nuevo.
microsoft-error-consent = La autorización de Microsoft no se completó. Empieza de nuevo y permite la lectura y escritura del calendario, el perfil y el acceso sin conexión.
microsoft-error-connect = No se pudo conectar el calendario Microsoft. Revisa la configuración y los permisos. Para reconectar, elige la cuenta Microsoft original; para usar otra, añade una fuente.
microsoft-error-sync = Microsoft está conectado, pero la sincronización falló. Comprueba que la cuenta tenga un calendario de Exchange Online u Outlook.com. Vuelve a las fuentes de calendario para sincronizar de nuevo o reconectar.
microsoft-error-selection = Microsoft está conectado, pero no se pudo cargar la selección del calendario. Vuelve a las fuentes de calendario.
microsoft-error-settings = No se guardó la configuración de Microsoft. Revisa el UUID del cliente, el inquilino y el acceso a la base de datos. Un secreto vacío conserva el secreto existente.
microsoft-error-heading = Calendario de Microsoft no conectado
microsoft-error-settings-heading = Configuración de Microsoft no guardada
microsoft-error-back-admin = Volver al panel de administración
source-test-microsoft-ok = Conexión con el calendario Microsoft correcta.
source-test-microsoft-failed = La conexión con el calendario Microsoft ha fallado. Revisa el acceso al calendario o vuelve a conectar.
source-test-microsoft-credentials = No se pudieron cargar las credenciales del calendario Microsoft. Vuelve a conectar tu cuenta.
microsoft-callback-needs-https = Configura la URL base pública como un origen HTTPS, sin ruta, para ver la URL de retorno que debes registrar.
source-form-backend-ews = Microsoft Exchange local (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Gestionada por el admin
sources-admin-managed-title = Aprovisionada por el administrador
sources-locked-notice = Tu administrador gestiona Exchange de forma centralizada. Añadir otras fuentes de calendario está desactivado.
sources-locked-by-admin = El administrador ha desactivado la adición de fuentes de calendario personales. Tu calendario de Exchange se gestiona de forma centralizada.
sources-managed-no-edit = Esta fuente de calendario la aprovisiona el administrador y no se puede editar.
sources-managed-no-remove = Esta fuente de calendario la aprovisiona el administrador y no se puede eliminar.
sources-managed-global-disabled = Esta fuente la gestiona el administrador, pero Exchange global está desactivado.
admin-ews-title = Exchange (EWS): suplantación global
admin-ews-help = Configura un único punto de conexión de Exchange Web Services y una cuenta de servicio con el rol RBAC <code>ApplicationImpersonation</code>. El calendario de cada usuario se lee entonces mediante suplantación, sin que introduzca credenciales. PowerShell en Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@tudominio</code>.
admin-ews-endpoint = Punto de conexión
admin-ews-managed-count = Fuentes gestionadas:
admin-ews-enable = Activar Exchange global mediante suplantación
admin-ews-url = URL del punto de conexión EWS
admin-ews-username = Usuario de la cuenta de servicio
admin-ews-password = Contraseña de la cuenta de servicio
admin-ews-password-keep = (déjala vacía para conservar la actual)
admin-ews-password-unchanged = (sin cambios)
admin-ews-password-placeholder = contraseña de la cuenta de servicio
admin-ews-domain = Dominio de los buzones
admin-ews-optional = (opcional)
admin-ews-domain-help = Rellena ambos cuando las direcciones que conoce calrs (UPN de AD, correo de OIDC) estén en otro dominio que los buzones de Exchange. Solo se reescribe una dirección exactamente en el dominio de los usuarios, conservando su parte local: <code>alice@example.local</code> → <code>alice@example.com</code>. Las direcciones de cualquier otro dominio se usan tal cual. Deja ambos vacíos para suplantar la dirección de calrs de cada usuario tal cual.
admin-ews-auto = Aprovisionar para todos los usuarios (existentes + futuros)
admin-ews-auto-help = Si está marcada, cada usuario activo con una dirección de confianza recibe una fuente de Exchange gestionada: cuentas creadas con calrs user create, cuentas SSO cuyo correo verificó el proveedor de identidad y direcciones confirmadas abajo. Al guardar se ejecuta el proceso de inmediato.
admin-ews-lock = Impedir que los usuarios normales añadan sus propias fuentes de calendario
admin-ews-lock-help = Los administradores quedan exentos. Las fuentes que los usuarios ya hayan añadido permanecen hasta que las elimines.
admin-ews-disable-note = Mientras la función está desactivada, las fuentes gestionadas se conservan pero no se sincronizan, y no se escribe ninguna reserva en ellas. Al reactivarla, se reanudan.
admin-ews-remove = Eliminar las fuentes gestionadas y borrar la contraseña de la cuenta de servicio
admin-ews-remove-confirm = ¿Eliminar todas las fuentes de Exchange gestionadas, con los calendarios y las horas ocupadas que calrs guardó de ellas, y la contraseña guardada de la cuenta de servicio? Exchange global se desactiva. Las reservas ya escritas en los buzones permanecen allí.
admin-ews-notice-removed = Fuentes gestionadas eliminadas: { $count }. La contraseña de la cuenta de servicio se ha borrado y Exchange global está desactivado. Las reservas ya escritas en los buzones permanecen allí.
admin-ews-notice-https-required = El punto de conexión EWS debe usar https://: la contraseña de la cuenta de servicio se envía con cada solicitud. No se guardó nada.
admin-ews-notice-password-cleared = Ajustes guardados. El punto de conexión o la cuenta de servicio cambió, así que se borró la contraseña guardada: hay que introducirla de nuevo para que Exchange global funcione.
admin-ews-notice-source-removed = Fuente gestionada eliminada, con sus calendarios y horas ocupadas en caché.
admin-ews-row-remove = Eliminar
admin-ews-row-remove-confirm = ¿Eliminar la fuente de Exchange gestionada de { $email }, con sus calendarios y horas ocupadas en caché? El aprovisionamiento automático la vuelve a crear en el siguiente guardado, confirmación o inicio de sesión SSO; suspender la cuenta lo evita.
admin-ews-trust-no-mailbox = ninguno (la dirección no corresponde a ningún buzón)
admin-ews-notice-selections-reset = El buzón que leen algunas fuentes gestionadas cambió, así que sus calendarios se vuelven a descubrir. Tipos de evento cuya selección de calendarios se restableció: { $count } (listados en el registro del servidor).
admin-ews-notice-reconfirm = La sustitución de dominio asigna ahora algunas direcciones confirmadas a otro buzón. Direcciones que confirmar de nuevo: { $count } (ver la lista de abajo).
admin-ews-row-taken-over = Tomado de { $user } el { $when }
admin-ews-notice-trust-changed = No se confirmó nada: la dirección de esta cuenta, o el buzón que abre, cambió desde que se mostró la página. Revisa la lista de nuevo.
sources-managed-user-untrusted = Esta fuente la gestiona el administrador, pero la dirección de la cuenta aún no está confirmada, así que no se sincroniza.
sources-managed-user-suspended = Esta fuente la gestiona el administrador, pero la cuenta está desactivada, así que no se sincroniza.
admin-ews-save = Guardar ajustes de EWS
admin-ews-save-provision = Guardar y aprovisionar ahora a todos los usuarios
admin-ews-status-title = Estado de sincronización por usuario
admin-ews-status-summary = { $ok } de { $total } buzones gestionados se están sincronizando. Un usuario sin buzón de Exchange (p. ej. una cuenta de administrador local) siempre mostrará un error. Es lo esperado.
admin-ews-col-user = Usuario
admin-ews-col-mailbox = Buzón
admin-ews-col-last-sync = Última sincronización
admin-ews-col-status = Estado
admin-ews-row-disabled = desactivada
admin-ews-row-synced = Sincronizada
admin-ews-row-never = Nunca sincronizada
admin-ews-row-no-mailbox = Sin buzón de Exchange
admin-ews-notice-saved = Ajustes de Exchange guardados.
admin-ews-notice-provisioned = Ajustes de Exchange guardados. Fuentes gestionadas creadas: { $count }.
admin-ews-notice-invalid-url = La URL del punto de conexión EWS no es válida (solo http(s), sin direcciones privadas salvo que estén permitidas). No se ha guardado nada.
admin-ews-notice-incomplete = Para activar Exchange global, rellena la URL del punto de conexión, la cuenta de servicio y su contraseña. No se ha guardado nada.
admin-ews-notice-provision-failed = Ajustes guardados, pero el aprovisionamiento de las fuentes gestionadas ha fallado. Consulta el registro del servidor.
admin-ews-registration-warning = El registro abierto está activado. Las cuentas creadas así nunca reciben una fuente de Exchange gestionada, ni siquiera con «aprovisionar ahora a todos los usuarios»: nada demuestra que la dirección sea suya. Para dar un buzón a una de ellas, confirma su dirección abajo, o ejecuta calrs user trust-email, cuando sepas que pertenece a esa persona.
admin-ews-from-domain = Dominio de los usuarios
admin-ews-notice-override-domains = La sustitución de dominio necesita ambos dominios, cada uno un dominio simple como example.com: aquel con el que inician sesión tus usuarios y el de sus buzones. No se ha guardado nada.
admin-ews-notice-trusted = Dirección confirmada. Mientras Exchange global esté activo, la fuente gestionada del usuario se crea ahora: consulta la tabla de estado.
admin-ews-row-suspended = Cuenta desactivada: no se sincroniza
admin-ews-row-untrusted = Dirección sin confirmar: no se sincroniza
admin-ews-row-conflict = Sin aprovisionar: la fuente de otro usuario ya lee este buzón
admin-ews-trust-title = Direcciones por confirmar
admin-ews-trust-help = Estas cuentas activas de los dominios permitidos tienen una dirección que nadie ha avalado (registro abierto, o creadas antes de esta comprobación), así que no reciben ninguna fuente de Exchange gestionada. Confirma una solo cuando sepas que la dirección pertenece a esa persona: al confirmarla, calrs lee para ella el calendario de ese buzón.
admin-ews-trust-confirm = Confirmar
admin-ews-search = Buscar por usuario o buzón
admin-ews-no-match = Ningún buzón gestionado ni dirección por confirmar coincide con esta búsqueda.
admin-ews-conflicts-more = Buzón ya usado por otro usuario: se muestran { $shown } de { $total }.
admin-ews-http-warning = El punto de conexión usa http://: la contraseña de la cuenta de servicio se envía sin cifrar. Es preferible https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Ausencias
time-off-page-title = Ausencias
time-off-heading = Ausencias
time-off-subtitle = Periodos en los que no aceptas reservas. Todos los tipos de evento que ofreces los respetan, personales y de equipo. Los invitados solo ven que esas horas no están disponibles.
time-off-upcoming = Previstas
time-off-empty = No hay ausencias previstas.
time-off-kept-notice = Las reservas ya hechas dentro de un periodo se mantienen: añadir una ausencia no cancela nada. Cancélalas o cámbialas de fecha desde Reservas si lo necesitas.
time-off-pending-notice = Las solicitudes que esperan tu aprobación dentro de un periodo ya no se pueden aprobar: recházalas o elimina antes la ausencia.
time-off-in-progress = En curso
time-off-entered-in = Introducida en { $timezone }
time-off-delete = Eliminar
time-off-delete-confirm = ¿Eliminar esta ausencia? Sus horas vuelven a estar disponibles para reservar.
time-off-add-heading = Añadir ausencia
time-off-from = Desde
time-off-to = Hasta
time-off-time-optional = Hora (opcional)
time-off-times-help = Deja las horas vacías para bloquear días completos, ambas fechas incluidas. Las horas están en tu zona horaria, { $timezone }.
time-off-label = Nota (opcional)
time-off-label-help = Solo tú la ves, aquí y en Diagnóstico. Los invitados y tus compañeros de equipo nunca la ven.
time-off-team-admins-notice = Los administradores de tus equipos y los de la instancia ven las fechas y horas de tus ausencias, nunca la nota.
time-off-add-submit = Añadir ausencia
time-off-added = Ausencia añadida.
time-off-deleted = Ausencia eliminada.
time-off-range = Del { $start } al { $end }
time-off-at = { $date }, { $time }
time-off-same-day = { $date }, de { $start } a { $end }
time-off-from-time = { $date }, desde las { $time }
time-off-until-time = { $date }, hasta las { $time }
time-off-impersonating = Estás viendo esta página como { $name }. Aquí las ausencias son de solo lectura para ti y las notas están ocultas.
time-off-error-date = Introduce las fechas como AAAA-MM-DD y las horas como HH:MM.
time-off-error-order = El final debe ser posterior al inicio.
time-off-error-too-long = Un periodo puede durar como máximo un año.
time-off-error-past = Este periodo ya ha terminado.
time-off-error-label = La nota puede tener como máximo 200 caracteres.
time-off-error-too-many = Ya tienes 100 periodos previstos. Elimina algunos antes de añadir más.
time-off-hint = Para bloquear fechas en todos los tipos de evento a la vez, usa { $link }.
troubleshoot-label-time-off = Ausencia
troubleshoot-legend-time-off = Ausencia

directory-all-favorites = Todos los favoritos
pager-label = Páginas
pager-range = { $from } a { $to } de { $total }
pager-previous = Anterior
pager-next = Siguiente
admin-users-search = Buscar
admin-figures-cached = Cifras de reservas calculadas hace { $seconds } s.

# OAuth connection consent (templates/auth/consent.html)
oauth-title = Conectar una aplicación
oauth-intro = ¿Permitir que esta aplicación acceda a calrs como { $email }? El nombre lo proporciona su desarrollador. Comprueba la dirección de retorno antes de aprobar.
oauth-events = Consultar los tipos de eventos a los que tienes acceso
oauth-blocks = Consultar tus horarios ocupados
oauth-invites = Crear enlaces de invitación con tus permisos
oauth-allow = Permitir acceso
oauth-deny = Denegar

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = Aplicaciones conectadas
apps-heading = Aplicaciones conectadas
apps-subtitle = Aplicaciones a las que permitiste actuar en tu nombre, como asistentes de IA conectados por MCP. Al revocar una, pierde el acceso al instante.
apps-approved = Aprobada el { $date }
apps-last-used = Último uso el { $date }
apps-never-used = Sin usar todavía
apps-revoke = Revocar
apps-revoke-confirm = ¿Revocar el acceso de { $name }? La aplicación tendrá que aprobarse de nuevo para volver a conectarse.
apps-revoked = Acceso revocado.
apps-empty = No hay ninguna aplicación conectada. Un cliente MCP pide tu aprobación la primera vez que se conecta.
oauth-slots = Leer los horarios reservables de los tipos de evento que gestionas
oauth-bookings-read = Leer las reservas que organizas, con los datos de los invitados
oauth-bookings-write = Reservar, cancelar y reprogramar en los tipos de evento que gestionas, con correos a los invitados
oauth-api-closed = Esta aplicación pide usar la API REST, que en esta instancia solo puede usar administración. No se puede aprobar.
api-tokens-page-title = Tokens de API
api-tokens-heading = Tokens de API
api-tokens-subtitle = Tokens con los que tus propios scripts llaman a la API REST de calrs en tu nombre. Un token funciona hasta que caduca o lo revocas.
api-tokens-not-allowed = En esta instancia solo administración puede crear tokens de API.
api-tokens-new = Nuevo token
api-tokens-name = Nombre
api-tokens-name-hint = Para qué sirve, por ejemplo Sincronización CRM
api-tokens-scopes = Permisos
api-tokens-expiry = Caduca
api-tokens-expiry-7 = En 7 días
api-tokens-expiry-30 = En 30 días
api-tokens-expiry-90 = En 90 días
api-tokens-expiry-365 = En un año
api-tokens-expiry-never = Nunca
api-tokens-create = Crear token
api-tokens-created = Copia este token ahora: solo se muestra una vez.
api-tokens-created-on = Creado el { $date }
api-tokens-expires-on = Caduca el { $date }
api-tokens-never-expires = No caduca nunca
api-tokens-revoke-confirm = ¿Revocar { $name }? Los scripts que lo usan dejan de funcionar al instante.
api-tokens-revoked = Token revocado.
api-tokens-empty = Todavía no hay ningún token de API.
api-tokens-error-name = Ponle al token un nombre de 100 caracteres como máximo.
api-tokens-error-scope = Elige al menos un permiso.
api-tokens-error-limit = Ya tienes 20 tokens. Revoca uno primero.
api-tokens-docs = Cómo usar un token se explica en el capítulo API REST de la documentación de calrs.
api-docs-title = Referencia de la API
api-docs-subtitle = Todos los endpoints de la API REST de calrs, descritos por esta misma instancia.
api-docs-closed = En esta instancia solo administración puede usar la API REST.
api-docs-try = Para probar una petición, elige Authorize y pega un token de acceso personal. Esta página nunca envía tu sesión a la API.
api-docs-tokens = Tokens de API
api-docs-spec = Documento OpenAPI (JSON)
api-docs-guide = Guía de la API REST
api-docs-noscript = La referencia interactiva necesita JavaScript. El documento OpenAPI describe la misma API.
admin-api-tokens = Tokens de API
admin-api-tokens-allow-all = Permitir que todos los usuarios usen la API REST
admin-api-tokens-allow-all-help = Desactivado por defecto: solo administración puede crear tokens de acceso personal o conectar aplicaciones a la API REST mediante OAuth, porque ambos leen datos de los invitados. Al desactivarlo, los tokens y las aplicaciones de API de otros usuarios dejan de funcionar hasta que se vuelva a activar. Los clientes MCP no se ven afectados.
admin-revoke-apps = Revocar aplicaciones conectadas ({ $count })

# Write destination per event type (#47)
etf-write-destination = Escribir las reservas confirmadas en
etf-write-destination-default = Predeterminado (ajuste de la fuente)
etf-write-destination-help = Solo para este tipo de evento. De forma predeterminada se escriben en el calendario de escritura de cada una de tus fuentes. En un tipo de evento de equipo, solo afecta a las reservas que atiendes tú.
etf-write-destination-team = Cada miembro elige dónde se escriben las reservas que atiende, en { $link }.
sources-destinations-heading = Reservas por tipo de evento
sources-destinations-help = Elige el calendario en el que se escriben las reservas confirmadas de cada tipo de evento. En un tipo de evento de equipo afecta a las reservas que atiendes tú; los demás miembros eligen el suyo. Las reservas ya escritas se mueven en su próxima escritura: una reprogramación, una aprobación, un reintento o una asignación.
sources-destinations-saved = Guardado. Las nuevas reservas van a los calendarios elegidos aquí.
write-destination-not-yours = No se guardó nada: elige uno de tus propios calendarios, para un tipo de evento que atiendas.
write-destination-unavailable = { $name } (no disponible)
write-destination-refused = Este calendario rechazó la última reserva ({ $error }), que se escribió según el ajuste de la fuente. La próxima reserva lo volverá a intentar.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Webhooks
webhooks-back = Volver a los tipos de evento
webhooks-subtitle = calrs envía un mensaje JSON firmado a estas direcciones cuando una reserva se crea, se solicita, se aprueba, se rechaza, caduca, se cancela o se mueve.
webhooks-not-allowed = En esta instancia, los webhooks están reservados a los administradores.
webhooks-endpoints = Destinos
webhooks-empty = Todavía no hay webhooks. Añade uno abajo para que calrs avise a otro sistema de tus reservas.
webhooks-scope = Enviar eventos de
webhooks-scope-personal = Todos mis tipos de evento personales
webhooks-scope-event-type = Tipo de evento: { $title }
webhooks-scope-team-event-type = Tipo de evento: { $title } ({ $team })
webhooks-added-by = Añadido por { $name }
webhooks-state-off = Desactivado
webhooks-never-sent = Aún no se ha enviado nada
webhooks-state-ok = Último envío correcto
webhooks-state-failing = Último envío fallido
webhooks-queued =
    { $count ->
        [one] 1 envío esperando un nuevo intento
       *[other] { $count } envíos esperando un nuevo intento
    }
webhooks-gave-up =
    { $count ->
        [one] 1 envío abandonado tras todos los intentos
       *[other] { $count } envíos abandonados tras todos los intentos
    }
webhooks-send-test = Enviar prueba
webhooks-enable = Activar
webhooks-disable = Desactivar
webhooks-delete = Eliminar
webhooks-delete-confirm = ¿Eliminar este webhook? Los envíos que aún esperan se descartan.
webhooks-edit = Editar
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Secreto de firma
webhooks-secret-hint = (al menos { $min } caracteres, firma cada petición, no se vuelve a mostrar)
webhooks-save = Guardar
webhooks-add = Añadir un webhook
webhooks-add-submit = Añadir webhook
webhooks-privacy-note = Cada mensaje contiene el nombre, el correo, el teléfono y las notas del invitado. Envíalo solo a un sistema al que confíes esos datos.
webhooks-notice-created = Webhook añadido. Usa «Enviar prueba» para comprobar que llega.
webhooks-notice-updated = Webhook guardado.
webhooks-notice-deleted = Webhook eliminado.
webhooks-notice-enabled = Webhook activado.
webhooks-notice-disabled = Webhook desactivado. Los envíos que aún esperaban se han descartado.
webhooks-notice-test-ok = Prueba entregada: el destino respondió con un estado 2xx.
webhooks-error-url = Introduce una URL completa, por ejemplo https://hooks.example.com/calrs.
webhooks-error-https = La URL debe empezar por https://. El http simple solo funciona con un host de la lista de hosts privados permitidos.
webhooks-error-credentials = Quita el usuario y la contraseña de la URL: el secreto de firma autentica a calrs.
webhooks-error-secret = El secreto de firma debe tener entre 16 y 256 caracteres.
webhooks-error-scope = No puedes añadir un webhook a ese tipo de evento.
webhooks-error-limit = Este ámbito ya tiene el máximo de 10 webhooks.
webhooks-error-test = La prueba no se entregó. El motivo aparece junto al webhook.
admin-webhooks = Webhooks de reservas
admin-webhooks-help =
    { $count ->
        [one] Hay 1 webhook configurado en esta instancia.
       *[other] Hay { $count } webhooks configurados en esta instancia.
    }
admin-webhooks-allow-all = Permitir que cualquier usuario añada webhooks
admin-webhooks-allow-all-help = Desactivado por defecto: un webhook envía nombres, correos y teléfonos de invitados a una dirección elegida por el usuario, así que solo los administradores pueden añadirlos. Desactivarlo detiene los webhooks que añadieron otros usuarios.
admin-webhooks-manage = Gestionar tus webhooks
webhooks-events = Eventos
webhooks-events-all = Todos los eventos
webhooks-event-created = Reservada (confirmada)
webhooks-event-requested = Solicitada (esperando aprobación)
webhooks-event-confirmed = Aprobada
webhooks-event-declined = Rechazada
webhooks-event-expired = Caducada sin respuesta
webhooks-event-cancelled = Cancelada
webhooks-event-rescheduled = Movida
webhooks-error-events = Elige al menos un evento.
webhooks-error-test-limit = Demasiadas pruebas en poco tiempo. Espera unos minutos y vuelve a intentarlo.
webhooks-added-by-former = Añadido por un antiguo miembro
webhooks-signature-help = Cada petición va firmada: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> es un HMAC-SHA256 del cuerpo sin procesar, con el secreto de firma como clave. El contenido y las comprobaciones del receptor se describen en la página Webhooks de la documentación de calrs.
webhooks-state-suspended = Suspendido: quien lo añadió ya no puede gestionar este tipo de evento. Hazte cargo de él para reanudarlo.
webhooks-adopt = Hacerse cargo
webhooks-notice-adopted = Webhook asumido y reanudado.
webhooks-event-claimed = Asumida por un observador
webhooks-error-address = No se puede usar esta dirección: calrs solo envía a direcciones públicas de Internet, salvo que el host esté en la lista de hosts privados permitidos.
webhooks-adopt-help = Hacerte cargo de él lo hace tuyo y lo reanuda. Confirma la dirección a la que envía y define un nuevo secreto de firma: quien lo añadió puede conocer el anterior. Los envíos que aún esperan se descartan.
webhooks-error-not-suspended = Solo se puede asumir un webhook suspendido.
webhooks-error-new-secret = La URL apunta ahora a otro host: introduce también un nuevo secreto de firma.
webhooks-url-masked-hint = (solo quien lo añadió ve la URL completa: vuelve a introducirla para guardar)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Elige una opción
book-question-pick-one = Marca al menos una casilla.
book-question-read-policy = Leer la política
book-question-new-tab = (se abre en una pestaña nueva)
answer-yes = Sí
answer-no = No
answer-agreed = Aceptado
answer-not-agreed = No aceptado
answer-you-agreed = Aceptaste
answer-you-did-not-agree = No aceptaste
answer-agreed-recorded-by = Aceptado, registrado por { $name }
answer-recorded-for-you-by = Registrado en tu nombre por { $name }
bookings-answers = Respuestas
validate-notes-required = Por favor, añade una nota para el organizador.
validate-question-required = Por favor, responde a "{ $question }".
validate-question-too-long = La respuesta a "{ $question }" es demasiado larga.
validate-question-unknown-option = La respuesta a "{ $question }" no es una de las opciones ofrecidas.
validate-questions-invalid = No se pudieron leer las preguntas de reserva. Recarga la página e inténtalo de nuevo.
validate-questions-too-many = Un tipo de evento puede hacer como máximo { $max } preguntas de reserva.
validate-question-kind = Pregunta { $position }: este tipo de pregunta no está disponible.
validate-question-kind-change = Pregunta { $position }: una pregunta guardada conserva su tipo. Elimínala y añade una nueva.
validate-question-label-empty = Pregunta { $position }: la pregunta está vacía.
validate-question-label-too-long = Pregunta { $position }: la pregunta es demasiado larga (200 caracteres, 1000 para una casilla).
validate-question-help-too-long = Pregunta { $position }: el texto de ayuda es demasiado largo (500 caracteres como máximo).
validate-question-options-few = Pregunta { $position }: indica al menos dos opciones.
validate-question-options-many = Pregunta { $position }: 30 opciones como máximo.
validate-question-option-empty = Pregunta { $position }: una opción está vacía.
validate-question-option-too-long = Pregunta { $position }: una opción es demasiado larga (200 caracteres como máximo).
validate-question-option-duplicate = Pregunta { $position }: dos opciones tienen el mismo texto.
validate-question-link = Pregunta { $position }: el enlace a la política debe ser una dirección completa que empiece por https:// o http://.
etf-section-booking-form = Formulario de reserva
etf-booking-form-help = Los invitados siempre indican su nombre y su correo. Añade las preguntas que necesita este tipo de evento: los invitados las responden al reservar y las respuestas te llegan con la reserva.
etf-notes-mode = Campo de notas
etf-notes-mode-off = Oculto
etf-notes-mode-optional = Opcional
etf-notes-mode-required = Obligatorio
etf-q-empty = Todavía no hay preguntas.
etf-q-add = Añadir una pregunta
etf-q-kind = Tipo
etf-q-kind-short-text = Texto corto
etf-q-kind-long-text = Texto largo
etf-q-kind-single-choice = Una opción
etf-q-kind-multiple-choice = Varias opciones
etf-q-kind-checkbox = Casilla
etf-q-label = Pregunta
etf-q-help = Texto de ayuda
etf-q-required = Obligatoria
etf-q-options = Opciones
etf-q-option = Opción %1
etf-q-add-option = Añadir una opción
etf-q-remove-option = Eliminar esta opción
etf-q-consent = Esta casilla registra un consentimiento (política de privacidad, grabación)
etf-q-link = Enlace a la política
etf-q-link-help = Opcional. Se muestra bajo la casilla y se abre en una pestaña nueva.
etf-q-in-calendar = Escribir la respuesta en el evento del calendario
etf-q-in-calendar-help = Desactívalo para respuestas sensibles: quien pueda leer tu calendario las vería.
etf-q-not-in-calendar = Fuera del evento del calendario
etf-q-consent-word = Consentimiento
etf-q-edit = Editar
etf-q-done = Listo
etf-q-move-up = Subir
etf-q-move-down = Bajar
etf-q-remove = Eliminar
etf-q-untitled = Pregunta sin título
etf-q-kind-locked = Una pregunta guardada conserva su tipo.
etf-q-limit = Como máximo %1 preguntas.
etf-q-preview = Ver la página de reserva
etf-q-key = Clave para webhooks: %1
etf-hint-questions-one = 1 pregunta
etf-hint-questions-other = %1 preguntas
etf-hint-no-questions = Sin preguntas

# Language names, for the languages a host speaks (landing.rs).
language-name-en = inglés
language-name-fr = francés
language-name-de = alemán
language-name-es = español
language-name-it = italiano
language-name-pt = portugués
language-name-nl = neerlandés
language-name-pl = polaco
language-name-et = estonio
language-name-ar = árabe
language-name-zh = chino
language-name-ja = japonés
language-name-ko = coreano
language-name-ru = ruso
language-name-uk = ucraniano
language-name-sv = sueco
language-name-da = danés
language-name-nb = noruego
language-name-fi = finés
language-name-cs = checo
language-name-ro = rumano
language-name-el = griego
language-name-tr = turco
language-name-hi = hindi
language-name-he = hebreo
language-name-hu = húngaro

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Sección
etf-section-placeholder = Para empezar
etf-section-help = Las reuniones con la misma sección se agrupan bajo ella en la página pública, tal como está escrita.
etf-section-order-link = Cambiar el orden
settings-based-in = Ubicación
settings-based-in-placeholder = París, Francia
settings-based-in-help = Una ciudad o región, que se muestra bajo tu nombre en tu página pública.
settings-speaks = Idiomas que hablas
settings-speaks-help = Se muestran bajo tu nombre en tu página pública, en el idioma de cada visitante.
page-order-heading = Orden de tu página
page-order-team-heading = Orden de la página de { $team }
page-order-subtitle = Las secciones y las reuniones aparecen en este orden en la página pública. La sección de una reunión se elige en su configuración.
page-order-back = Volver
page-order-empty = Aún no hay reuniones.
page-order-up = Subir
page-order-down = Bajar
page-order-section-up = Subir { $section }
page-order-section-down = Bajar { $section }
page-order-type-up = Subir { $title }
page-order-type-down = Bajar { $title }
page-order-not-listed = No aparece en la página pública (desactivada, interna o privada)
# Lead capture: host dashboard (templates/dashboard_leads.html)

nav-leads = Contactos
leads-title = Contactos
leads-heading = Contactos
leads-purge-note = Se eliminan automáticamente a los { $days } días
leads-intro = Invitados que empezaron a rellenar un formulario de reserva pero no completaron la reserva. La captura debe estar activada globalmente y en cada tipo de evento para que aparezcan nuevas filas.
leads-disabled = La captura de contactos está desactivada actualmente por tu administrador.
leads-disabled-admin = Actívala desde el <a href="/dashboard/admin" style="color: var(--accent);">panel de administración</a>.
leads-stat-started = Iniciados
leads-stat-completed = Completados
leads-stat-open = Contactos abiertos
leads-stat-conversion = Conversión
leads-col-when = Cuándo
leads-col-event = Tipo de evento
leads-col-name = Nombre
leads-col-email = Correo
leads-col-phone = Teléfono
leads-col-slot = Franja
leads-col-source = Origen
leads-contacted = Contactado
leads-uncontact = Quitar contactado
leads-mark-contacted = Marcar como contactado
leads-mark-not-contacted = Marcar como no contactado
leads-archive = Archivar
leads-empty = No hay reservas abandonadas registradas.

# Lead capture: slot picker gate (templates/slots.html)

slots-lead-gate-title = Antes de elegir una hora
slots-lead-gate-subtitle = Dile a { $host } cómo contactarte. Tus datos se guardan para que pueda ponerse en contacto aunque no termines la reserva.
slots-lead-gate-button = Continuar a los horarios

# Lead capture: event type form (templates/event_type_form.html)

event-type-form-lead-capture-heading = Captura de contactos
event-type-form-lead-capture-intro = Registra lo que los invitados escriben en el formulario de reserva antes de enviarlo, para poder hacer seguimiento si no lo terminan.
event-type-form-lead-capture-admin-disabled = La captura de contactos está desactivada globalmente por tu administrador.
event-type-form-lead-capture-toggle = Capturar reservas parciales de este tipo de evento
event-type-form-lead-capture-help = Los datos capturados se conservan { $days } días y después se eliminan automáticamente.
event-type-form-lead-capture-ack-label = Confirmo que informo a quienes reservan de que sus datos se registran antes de enviarlos
event-type-form-lead-capture-acknowledged = Confirmaste el { $date } que los invitados están informados.
event-type-form-lead-capture-ack-required = Confirma que se informa a quienes reservan antes de activar la captura de contactos.
event-type-form-lead-capture-save-failed = No se pudo guardar el ajuste de captura de contactos. No se cambió nada.

# Lead capture: admin card and legal notice (templates/admin.html)

admin-legal-heading = Aviso legal
admin-legal-intro = Enlace a tu aviso legal o política de privacidad. Se muestra a los invitados donde se recogen sus datos personales.
admin-legal-url-label = URL del aviso legal
admin-legal-url-help = URL pública de la página de tu aviso legal o política de privacidad.
admin-legal-save = Guardar aviso legal
admin-legal-mentions-invalid = La URL del aviso legal debe empezar por http:// o https://.
admin-lead-heading = Captura de contactos
admin-lead-intro = Activa globalmente la captura de lo que los invitados escriben en los formularios de reserva antes de enviarlos. Cada tipo de evento también debe optar por ello.
admin-lead-enable = Activar la captura de contactos globalmente
admin-lead-retention-label = Conservación
admin-lead-retention-hint = (días antes de eliminar los contactos capturados)
admin-lead-rgpd-strong = RGPD:
admin-lead-rgpd-body = Eres responsable de informar a quienes reservan de que sus datos se registran y de facilitar un aviso legal. Los datos capturados se eliminan automáticamente al terminar el periodo de conservación.
admin-lead-save = Guardar ajustes de captura de contactos
admin-lead-save-failed = No se pudieron guardar los ajustes de captura de contactos.

# Lead capture: public booking pages footer (templates/base.html)

lead-footer-legal = Tus datos pueden registrarse — aviso de privacidad
lead-notice-summary = Tus datos pueden registrarse
book-lead-capture-notice = Lo que escribas en esta página puede ser guardado por el anfitrión para ponerse en contacto contigo, aunque no termines la reserva. Se conserva { $days } días y después se elimina.
lead-notice-more = Más información

# Lead capture: abandoned booking email (src/email/leads.rs)

email-lead-abandoned-subject = Reserva abandonada: { $event }
email-lead-abandoned-heading = Reserva abandonada
email-lead-abandoned-message = Un invitado empezó a rellenar uno de tus formularios de reserva pero no lo completó. Sus datos están abajo para que puedas hacer seguimiento.
email-lead-detail-name = Nombre:
email-lead-detail-email = Correo:
email-lead-action-view = Ver contactos

# Lead capture: views, search and deletion (templates/dashboard_leads.html)

leads-tab-open = Abiertos
leads-tab-completed = Reservados
leads-tab-archived = Archivados
leads-search-placeholder = Nombre, correo o teléfono
leads-search-button = Buscar
leads-unarchive = Restaurar
leads-delete = Eliminar
leads-delete-confirm = ¿Eliminar este contacto definitivamente? Los datos capturados no se pueden recuperar.
leads-empty-search = Ningún contacto coincide con la búsqueda.
leads-empty-archived = No hay contactos archivados.
leads-empty-completed = Ningún contacto se ha convertido aún en una reserva.
leads-delete-all = Eliminar todos estos
leads-delete-all-confirm = ¿Eliminar definitivamente todos los contactos de esta lista, también los que no se ven en pantalla? Los datos capturados no se pueden recuperar.

# Lead capture: export, paging, digest and anonymise settings

admin-lead-anonymize = Cuando un invitado reserva, borrar su nombre, correo, teléfono, notas e IP del contacto (el recuento se conserva para las estadísticas)
admin-lead-alert-after-label = Avisar al anfitrión tras
admin-lead-alert-after-hint = (minutos sin escribir, de 5 a 1440)
admin-lead-digest-label = Agrupar los avisos
admin-lead-digest-hint = (minutos entre dos correos por persona, de 0 a 1440; con 0 se envía un correo por contacto)
leads-export = Exportar CSV
leads-page = Página { $page } de { $pages }
leads-prev = Anterior
leads-next = Siguiente
leads-anonymised = anonimizado
leads-badge-title = Contactos por seguir
email-lead-digest-subject = Reservas abandonadas: { $count }
email-lead-digest-message = Invitados que empezaron una reserva y no la terminaron desde tu último correo: { $count }. Sus datos están abajo para que puedas hacer seguimiento.
email-lead-digest-more = Otros en la página de contactos:
