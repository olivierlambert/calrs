# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Agendamento pendente
confirmed-page-title-booked = Agendamento confirmado

confirmed-heading-reschedule-requested = Reagendamento solicitado
confirmed-heading-rescheduled = Reagendado!
confirmed-heading-pending = Aguardando confirmação
confirmed-heading-booked = Está agendado!

confirmed-subtitle-reschedule-requested = Seu pedido de reagendamento foi enviado para { $host }. Você receberá um e-mail em { $email } assim que for aprovado.
confirmed-subtitle-rescheduled = Seu agendamento foi remarcado. Um e-mail de confirmação foi enviado para { $email }.
confirmed-subtitle-pending = Sua solicitação de agendamento foi enviada para { $host }. Você receberá um e-mail em { $email } assim que for confirmada.
confirmed-subtitle-booked = Um e-mail de confirmação foi enviado para { $email }.

confirmed-detail-event = Evento:
confirmed-detail-date = Data:
confirmed-detail-time = Hora:
confirmed-detail-with = Com:
confirmed-detail-location = Local:
confirmed-detail-notes = Notas:
confirmed-detail-additional-guests = Convidados adicionais:

confirmed-book-another = Agendar outro horário

confirmed-add-to-calendar = Adicionar à agenda

# Slot picker (templates/slots.html)

slots-location-video = Chamada de vídeo
slots-location-phone = Ligação
slots-location-google-meet = Google Meet

slots-tz-label = Seu fuso horário
slots-tz-fixed = Horários exibidos no fuso horário: { $tz }
slots-time-format-label = Formato de horário
tz-group-common = Fusos horários comuns
tz-region-africa = África
tz-region-america = Américas
tz-region-antarctica = Antártida
tz-region-arctic = Ártico
tz-region-asia = Ásia
tz-region-atlantic = Oceano Atlântico
tz-region-australia = Austrália
tz-region-europe = Europa
tz-region-indian = Oceano Índico
tz-region-pacific = Oceano Pacífico
slots-offset-note-day = Os horários de %1 estão em %2 (mudança de horário em %3).
slots-offset-note-range = Mudança de horário em %1: a partir daí, os horários estão em %2.

slots-view-month = Visualização mensal
slots-view-week = Visualização semanal
slots-view-column = Visualização em colunas

slots-weekday-mon = Seg
slots-weekday-tue = Ter
slots-weekday-wed = Qua
slots-weekday-thu = Qui
slots-weekday-fri = Sex
slots-weekday-sat = Sáb
slots-weekday-sun = Dom

slots-weekday-mon-short = S
slots-weekday-tue-short = T
slots-weekday-wed-short = Q
slots-weekday-thu-short = Q
slots-weekday-fri-short = S
slots-weekday-sat-short = S
slots-weekday-sun-short = D

slots-select-date = Selecione uma data
slots-loading-availability = Carregando disponibilidade...
slots-click-highlighted = Selecione uma data destacada para ver horários disponíveis
slots-bookable-range-both = Agendável de { $from } até { $until }
slots-bookable-range-from = Agendável a partir de { $from }
slots-bookable-range-until = Agendável até { $until }
slots-no-longer-bookable = Este evento não está mais disponível para agendamento.
slots-no-times-month = Sem horários disponíveis nesse mês
slots-no-times-day = Sem horários disponíveis nesse dia
slots-no-availability-participants = Nenhuma disponibilidade encontrada para todos os participantes neste mês
slots-week-more = mais

# Booking form (templates/book.html)

book-page-title = Agendar { $title }
book-back-to-times = Voltar aos horários
book-name-label = Seu nome
book-name-placeholder = Maria Silva
book-email-label = E-mail
book-email-placeholder = maria@exemplo.com
book-email-invalid = Por favor, preencha um e-mail completo, incluindo o domínio (ex. maria@exemplo.com).
book-notes-label = Notas
book-notes-optional = (opcional)
book-notes-placeholder = Gostaria de conversar sobre algo em particular?
book-additional-guests-label = Convidados adicionais
book-additional-guests-hint = (opcional, até { $max })
book-add-guest-btn = + Adicionar e-mail de convidado
book-guest-email-placeholder = colega@exemplo.com
book-phone-label = Número de telefone
book-phone-placeholder = (11) 91234-5678
book-phone-help = Números locais funcionam; sem o + inicial, assumimos { $country }.
book-phone-optional-consequence = Deixe em branco se preferir não receber mensagens de texto sobre este agendamento.
book-phone-required = Este agendamento exige um número de telefone.
book-phone-invalid-title = Número de telefone inválido
book-phone-invalid = Por favor, informe um número para o qual possamos enviar SMS, ou deixe o campo em branco.
book-phone-country-search = Buscar
book-phone-country-label = Selecione o país
book-phone-country-none = Nenhum país selecionado
book-phone-country-no-results = Nenhum país corresponde a essa busca
captcha-label = Verificação de segurança
captcha-initial-state = Confirme que você é humano
captcha-verifying = Verificando...
captcha-solved = Você é humano
captcha-error = Erro
captcha-troubleshooting = Solução de problemas
captcha-wasm-disabled = Ative o WASM para resolver muito mais rapidamente
captcha-verify-aria = Clique para confirmar que você é humano
captcha-verifying-aria = Verificando, por favor espere
captcha-verified-aria = Verificado
captcha-required = Por favor, confirme que você é humano
captcha-error-aria = Ocorreu um erro, por favor tente novamente
book-confirm-button = Confirmar agendamento

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Agendamento confirmado: { $event }, { $date } às { $time } ({ $tz }).
sms-cancelled = Agendamento cancelado: { $event }, { $date } às { $time } ({ $tz }).
sms-rescheduled = Agendamento remarcado: { $event } agora é { $date } às { $time } ({ $tz }).
sms-reminder = Lembrete: { $event } começa { $date } às { $time } ({ $tz }).

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Convidado:
common-detail-reason = Motivo:
common-reason-optional = (opcional)
common-close-page = Você pode fechar a página.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Cancelar agendamento
cancel-heading = Cancelar agendamento
cancel-subtitle = Você está prestes a cancelar seu agendamento.
cancel-reason-label = Motivo
cancel-reason-placeholder-host = Explique ao anfitrião o motivo...
cancel-button = Cancelar agendamento
cancelled-heading = Agendamento cancelado
cancelled-subtitle = Seu agendamento foi cancelado e o anfitrião foi notificado.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Recusar agendamento
decline-heading = Recusar agendamento
decline-subtitle = Você está prestes a recusar esta solicitação de agendamento.
decline-reason-placeholder-guest = Explique ao convidado o motivo...
decline-button = Recusar agendamento
declined-heading = Agendamento recusado
declined-subtitle = O agendamento foi recusado e o convidado foi notificado.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Aprovar agendamento
approve-heading = Aprovar agendamento
approve-subtitle = Você está prestes a aprovar esta solicitação de agendamento.
approve-button = Aprovar agendamento
approved-heading = Agendamento aprovado
approved-subtitle = O agendamento foi confirmado e um e-mail de confirmação foi enviado para { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Assumir agendamento
claim-heading = Assumir agendamento
claim-subtitle = Você está prestes a assumir este agendamento. Você será adicionado como participante.
claim-assigned-to = Atribuído a:
claim-button = Assumir este agendamento
claimed-page-title = Agendamento assumido
claimed-heading = Agendamento assumido
claimed-subtitle = Você assumiu este agendamento. Um convite de calendário foi enviado para o seu e-mail.
already-claimed-page-title = Já foi assumido
already-claimed-heading = Já foi assumido
already-claimed-subtitle = Este agendamento já foi assumido por { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Erro na ação do agendamento

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Reagendar agendamento — calrs
host-resched-heading = Reagendar agendamento
host-resched-subtitle = Isso enviará um e-mail para { $guest } pedindo que escolha um novo horário.
host-resched-currently = Atualmente:
host-resched-button = Enviar pedido de reagendamento
host-resched-cancel-link = Cancelar

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Confirmar reagendamento
resched-confirm-heading = Confirmar reagendamento
resched-confirm-subtitle = Você está prestes a mover seu agendamento para um novo horário.
resched-was = Antes:
resched-new = Novo:
resched-button = Confirmar reagendamento
resched-back-to-picker = Voltar à seleção de horários

# Base layout chrome (templates/base.html)

base-loader-checking = Verificando disponibilidade
base-loader-please-wait = Aguarde, carregando os dados mais recentes do calendário...
base-stop-impersonating = Encerrar personificação
base-theme-toggle = Alternar tema
base-powered-by = Desenvolvido com

# Profile (templates/profile.html)

profile-pick-event-type-invite = Escolha um tipo de evento para agendar um horário.
profile-no-event-type = Ainda não há tipos de evento disponíveis.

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
        [one] { $days } dia
       *[other] { $days } dias
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = com um de
faces-and-more = e mais { $count }
landing-with-everyone = com todos
landing-days-range = de { $first } a { $last }
landing-days-every = todos os dias
landing-on-request-hint = Cada pedido é confirmado manualmente antes de ser agendado.
landing-how-it-works = Escolha um assunto e um horário que funcione para você, e você receberá uma confirmação por e-mail.
landing-based-in = Localização: { $place }
landing-speaks = Fala { $languages }
landing-meetings = Reuniões
landing-hours-vary = Normalmente disponível { $days } (horário de { $zone }), com horários diferentes conforme o dia
landing-time-range = das %1 às %2
landing-time-range-next = das %1 às %2 do dia seguinte
landing-other-meetings = Outras reuniões
landing-hours-heading = Normalmente disponível, horário de { $zone }
landing-hours-heading-yours = Normalmente disponível, no seu horário
landing-hours-toggle = Meu horário
landing-hours-toggle-hint = Mostrar estes horários no seu fuso horário
landing-days-every-short = Todos os dias
landing-days-span = { $first } a { $last }
landing-host-confirms = O anfitrião confirma
list-and = { $first } e { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = janeiro
common-month-2 = fevereiro
common-month-3 = março
common-month-4 = abril
common-month-5 = maio
common-month-6 = junho
common-month-7 = julho
common-month-8 = agosto
common-month-9 = setembro
common-month-10 = outubro
common-month-11 = novembro
common-month-12 = dezembro
common-month-short-1 = jan
common-month-short-2 = fev
common-month-short-3 = mar
common-month-short-4 = abr
common-month-short-5 = mai
common-month-short-6 = jun
common-month-short-7 = jul
common-month-short-8 = ago
common-month-short-9 = set
common-month-short-10 = out
common-month-short-11 = nov
common-month-short-12 = dez

common-weekday-long-mon = segunda-feira
common-weekday-long-tue = terça-feira
common-weekday-long-wed = quarta-feira
common-weekday-long-thu = quinta-feira
common-weekday-long-fri = sexta-feira
common-weekday-long-sat = sábado
common-weekday-long-sun = domingo

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } de { $year }
common-format-long-date = { $weekday }, { $day } de { $month } de { $year }
common-format-date = { $day } de { $month } de { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = Reagendar
email-action-cancel-booking = Cancelar agendamento

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Olá { $name },
email-confirm-headline = Seu agendamento foi confirmado!
email-confirm-ics-attached-plain = Um convite de calendário está anexado.
email-confirm-ics-attached-html = Um convite de calendário está anexado a este e-mail.
email-confirm-need-to-cancel = Precisa cancelar? { $url }

# Email: guest reminder

email-reminder-subject = Lembrete: { $event } às { $time }
email-reminder-headline = Sua reunião está próxima.

# Email: guest cancellation

email-cancel-subject = Cancelado: { $event } — { $date }
email-cancel-headline-by-host = Seu agendamento foi cancelado por { $host }.
email-cancel-headline-by-guest = Seu agendamento foi cancelado.
email-cancel-ics-attached-plain = Um cancelamento de calendário está anexado.
email-cancel-ics-attached-html = Um cancelamento de calendário está anexado a este e-mail.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Observação: o cancelamento exige pelo menos { $duration } de antecedência.
email-confirm-reschedule-notice = Observação: o reagendamento exige pelo menos { $duration } de antecedência.

# Event type form: cancel/reschedule minimum notice (templates/event_type_form.html)

# Google Meet (templates/event_type_form.html, src/google_meet.rs)
event-type-form-location-google-meet = Google Meet (link gerado automaticamente)
event-type-form-location-google-meet-hint = Na confirmação é criado um link exclusivo do Google Meet, em nome do anfitrião designado. Todo anfitrião (você ou cada membro elegível da equipe) precisa ter o Google Agenda conectado com uma agenda de gravação selecionada.
google-meet-prereq-no-host = O Google Meet exige um anfitrião com o Google Agenda conectado.
google-meet-prereq-no-eligible = O Google Meet exige pelo menos um membro elegível da equipe com o Google Agenda conectado.
google-meet-prereq-missing = O Google Meet exige que todo anfitrião tenha o Google Agenda conectado com uma agenda de gravação selecionada. Ainda faltam: { $names }. Conecte-os em Painel → Fontes de agenda.
google-meet-unavailable-title = O Google Meet não está disponível
google-meet-dynamic-group-unavailable = O anfitrião precisa do Google Agenda conectado com uma agenda de gravação selecionada.

event-type-form-cancel-notice-label = Antecedência mínima para cancelar
event-type-form-reschedule-notice-label = Antecedência mínima para reagendar
event-type-form-notice-help = Deixe em branco para não restringir.
event-type-form-resources-label = Recursos necessários
event-type-form-resources-hint = Os horários só são oferecidos quando os recursos selecionados estão disponíveis, conforme o modo abaixo.
event-type-form-resources-mode-all = Todos os recursos selecionados devem estar livres
event-type-form-resources-mode-round-robin = Basta um recurso livre (ele é atribuído ao agendamento)
event-type-form-notice-unit-minutes = minutos
event-type-form-notice-unit-hours = horas
event-type-form-notice-unit-days = dias
event-type-form-booking-horizon-label = Horizonte de agendamento
event-type-form-booking-horizon-help = Com quantos dias de antecedência os convidados podem agendar. Em branco para não limitar, 0 para apenas hoje.
event-type-form-bookable-range-label = Período agendável
event-type-form-bookable-from = de
event-type-form-bookable-until = até
event-type-form-bookable-range-help = Só é possível agendar nesses dias. Em branco para não limitar. Use as exceções para outros horários em dias específicos.
event-type-form-bookable-range-past-warning = Este período já terminou. O tipo de evento não é mais exibido publicamente.
event-type-form-bookable-range-too-far-warning = Este período começa daqui a mais de um ano. Os convidados podem agendar com no máximo um ano de antecedência, então os agendamentos abrem em { $date }.
event-type-form-bookable-range-horizon-warning = O horizonte de agendamento termina antes do início deste período. Os convidados podem agendar a partir de { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 agendamento existente fica fora do período agendável.
       *[other] { $count } agendamentos existentes ficam fora do período agendável.
    }
event-type-form-bookable-range-bookings-link = Ver agendamentos
event-type-form-saved = Salvo.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = O cancelamento exige pelo menos { $duration } de antecedência em relação à reunião.
confirmed-reschedule-notice-info = O reagendamento exige pelo menos { $duration } de antecedência em relação à reunião.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = Este agendamento não pode mais ser cancelado online
booking-blocked-title-reschedule = Este agendamento não pode mais ser reagendado online
booking-blocked-body = O anfitrião exige pelo menos { $duration } de antecedência. Se não puder comparecer, envie um e-mail diretamente para <a href="mailto:{ $host_email }">{ $host_email }</a>.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Copiar
dashboard-event-types-copied = Copiado!
dashboard-event-types-copy-title = Copiar link de agendamento
dashboard-event-types-copy-failed = Falha ao copiar

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Agendamento
nav-overview = Visão geral
nav-event-types = Tipos de evento
nav-bookings = Agendamentos
nav-teams = Equipes
nav-section-shared-links = Links compartilhados
nav-invite-links = Links de convite
nav-section-calendars = Agendas
nav-sources = Fontes
nav-section-personal = Pessoal
nav-settings = Perfil e configurações
nav-troubleshoot = Diagnóstico
nav-section-admin = Administração
nav-admin-panel = Painel de administração
nav-sign-out = Sair
nav-release-notes = Ver as notas da versão
dash-skip-to-content = Pular para o conteúdo
dash-open-menu = Abrir menu
dash-shortcuts-title = Atalhos de teclado
dash-shortcut-search = Buscar nesta página
dash-shortcut-new = Criar novo
dash-shortcut-save = Salvar o formulário
dash-shortcut-close = Fechar menus e janelas
dash-shortcut-help = Mostrar esta ajuda
dash-shortcut-go = Ir para { $page }
dash-shortcut-then = depois
dash-close = Fechar
dash-copied = Link copiado para a área de transferência
dash-copy-manual = Copie este link:
dash-confirm-again = Clique de novo para confirmar
dash-unsaved = Alterações não salvas
dash-no-matches = Nada corresponde à sua busca.
dash-more-actions = Mais ações

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = O fuso horário do seu navegador é { $detected }, mas o seu fuso de agendamento está definido como { $current }.
tz-banner-update = Atualizar
tz-banner-dismiss = Dispensar

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Informe a URL:
editor-link-default-label = texto do link
editor-placeholder-text = texto
editor-nothing-to-preview = Nada para pré-visualizar

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Painel
overview-avail-banner-body = Seu horário de trabalho padrão foi definido de segunda a sexta, das 9h às 17h. Ele é usado quando outras pessoas incluem você em reuniões de grupo dinâmicas.
overview-avail-banner-cta = Revise sua disponibilidade
overview-dismiss = Dispensar
overview-step-connect-calendar = Conectar uma agenda
overview-step-first-event-type = Criar seu primeiro tipo de evento
overview-pending-approval = Aguardando aprovação
overview-confirm = Confirmar
overview-decline = Recusar
overview-copy-link = Copiar link de agendamento
overview-chart-title = Reuniões por semana
overview-chart-this-week = Esta semana
overview-chart-week-of = Semana de { $date }
overview-series-confirmed = Confirmadas
overview-series-pending = Pendentes
overview-series-cancelled = Canceladas ou recusadas
overview-view-data = Ver como tabela
overview-table-week = Semana
overview-types-title = Por tipo de reunião
overview-types-other = Outros tipos
overview-agenda-title = Próximas
overview-agenda-today = Hoje
overview-agenda-tomorrow = Amanhã
overview-agenda-join = Entrar
overview-agenda-empty = Nenhuma reunião nos próximos 14 dias. Compartilhe seu link de agendamento para receber algumas.
overview-agenda-all = Todos os agendamentos
nav-main-label = Navegação principal
dash-shortcuts-short = Atalhos
dash-hint-to-decide = { $count } para decidir
dash-hint-failing = { $count } com falha
common-format-day-date = { $weekday }, { $day } de { $month }
common-format-short-date = { $day } { $month }
bookings-summary = Próximos: { $upcoming }. Aguardando sua decisão: { $pending }. Horários em { $tz }.
sources-state-failing = Com falha
troubleshoot-previous-day = Dia anterior
troubleshoot-next-day = Próximo dia
overview-new-meeting-type = Novo tipo de evento
overview-step-connect = Conectar
overview-step-create = Criar
overview-links-title = Seus links de agendamento
overview-open-calendar = Abrir sua agenda
overview-week-title = Esta semana
overview-week-closed = fechado
overview-week-total = { $booked } agendadas
overview-week-short = S{ $week }
overview-time-range = das { $from } às { $to }
overview-until = até { $time }
overview-expires = Expira { $when }
overview-guest-and-more = { $name } e mais { $count }
overview-greeting-night = Olá, { $name }
overview-greeting-morning = Bom dia, { $name }
overview-greeting-afternoon = Boa tarde, { $name }
overview-greeting-evening = Boa noite, { $name }
overview-mast-date = { $date }, semana { $week }
overview-sum-now = Sua reunião com { $guest } vai até { $time }.
overview-sum-today = Hoje você encontra { $guest } às { $time }.
overview-sum-tomorrow = Amanhã você encontra { $guest } às { $time }.
overview-sum-later = Sua próxima reunião é com { $guest }, { $day }, às { $time }.
overview-sum-more-today = { $count ->
    [one] Depois, mais uma reunião hoje.
   *[other] Depois, mais { $count } reuniões hoje.
}
overview-sum-none = Nada agendado nos próximos 14 dias.
overview-sum-pending = { $count ->
    [one] Uma solicitação aguarda sua resposta.
   *[other] { $count } solicitações aguardam sua resposta.
}
overview-sum-guests = { $count ->
    [one] { $name } e mais uma pessoa
   *[other] { $name } e mais { $count } pessoas
}
overview-hero-title = A seguir
overview-when-now = Agora, até { $time }
overview-when-minutes = { $count ->
    [one] em 1 minuto
   *[other] em { $count } minutos
}
overview-when-hours = { $count ->
    [one] em 1 hora
   *[other] em { $count } horas
}
overview-when-today-night = mais tarde esta noite
overview-when-today-morning = hoje de manhã
overview-when-today-afternoon = hoje à tarde
overview-when-today-evening = hoje à noite
overview-when-tomorrow-night = amanhã de madrugada
overview-when-tomorrow-morning = amanhã de manhã
overview-when-tomorrow-afternoon = amanhã à tarde
overview-when-tomorrow-evening = amanhã à noite
overview-when-weekday-night = { $day } de madrugada
overview-when-weekday-morning = { $day } de manhã
overview-when-weekday-afternoon = { $day } à tarde
overview-when-weekday-evening = { $day } à noite
overview-when-days = { $count ->
    [one] em 1 dia
   *[other] em { $count } dias
}
overview-pulse-held = { $count ->
    [one] Uma reunião nos últimos 30 dias, { $time } com convidados.
   *[other] { $count } reuniões nos últimos 30 dias, { $time } com convidados.
}
overview-pulse-held-vs = { $count ->
    [one] Uma reunião nos últimos 30 dias, { $time } com convidados, contra { $prev } nos 30 dias anteriores.
   *[other] { $count } reuniões nos últimos 30 dias, { $time } com convidados, contra { $prev } nos 30 dias anteriores.
}
overview-pulse-booked = { $count ->
    [one] No mesmo período chegou um novo agendamento.
   *[other] No mesmo período chegaram { $count } novos agendamentos.
}
overview-pulse-booked-only = { $count ->
    [one] Nos últimos 30 dias chegou um novo agendamento.
   *[other] Nos últimos 30 dias chegaram { $count } novos agendamentos.
}
overview-links-page = Sua página
overview-agenda-nothing-else = Nada mais nos próximos 14 dias.
overview-setup-count = { $count ->
    [one] 1 item para configurar
   *[other] { $count } itens para configurar
}
overview-ruler-booked = Agendado
overview-ruler-pending = Aguardando uma decisão
overview-ruler-unavailable = Indisponível (sua agenda)
overview-key-open = Aberto para agendamentos
overview-ruler-unreadable = Evento recorrente que o calrs não consegue ler
overview-ruler-unreadable-tip = Contado como ocupado por precaução. O diagnóstico mostra qual é o evento.
overview-figures-title = Últimos 30 dias

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Agendamentos
bookings-pending-approval = Aguardando aprovação
bookings-available-to-claim = Disponíveis para assumir
bookings-upcoming = Próximos agendamentos
bookings-guest-booked = Agendado pelo convidado:
bookings-resource = Recurso:
bookings-confirm = Confirmar
bookings-reschedule = Remarcar
bookings-decline = Recusar
bookings-claim = Assumir
bookings-badge-awaiting-reschedule = remarcação pendente
bookings-badge-writeback-failed = fora da sua agenda
bookings-writeback-failed-detail = Falha ao gravar na agenda: { $error }
bookings-cancel = Cancelar
bookings-reason-placeholder = Motivo (opcional)
bookings-confirm-cancel = Confirmar o cancelamento
bookings-back = Voltar
bookings-empty = Ainda não há agendamentos futuros.<br>Compartilhe seus { $link } para que outras pessoas possam agendar com você.
bookings-empty-link-label = links de tipos de evento
bookings-search-placeholder = Buscar convidados, e-mails ou reuniões
bookings-recent = Últimos 30 dias
bookings-cancelled = Cancelados e recusados

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Notas dos anfitriões
host-notes-hint = Visíveis para os anfitriões deste agendamento, para um membro da equipe que o assumiu e para um administrador agindo como um dos anfitriões. Nunca são mostradas ao convidado nem adicionadas ao convite ou ao evento da agenda.
host-notes-placeholder = Por exemplo: o que foi dito numa ligação, o que preparar.
host-notes-save = Salvar notas
host-notes-saved = Notas salvas.
host-notes-too-long = As notas dos anfitriões podem ter no máximo { $max } caracteres.
host-notes-conflict = Estas notas foram alteradas depois que esta página foi aberta. A versão salva aparece abaixo; salvar de novo a substitui pelo texto do campo.
host-notes-current = Versão salva:
host-notes-last-edit = Última edição por { $name }, { $when }
host-notes-last-edit-anon = Última edição: { $when }
host-notes-edit = Editar a nota
host-notes-marker = Nota dos anfitriões
host-notes-cleared = (apagadas)
host-notes-last-edit-as = Última edição por { $name } (administrador, como { $host }), { $when }
dash-not-found-title = Não encontrado
dash-not-found-body = Esta página não existe ou esta conta não tem acesso a ela.
host-notes-from-guest = Do convidado:
bookings-host-notes = Notas dos anfitriões:
email-detail-host-notes = Notas dos anfitriões:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Equipes
teams-heading = Equipes
teams-new = Nova
teams-badge-public = pública
teams-badge-private = privada
teams-settings = Configurações
teams-view = Ver
teams-empty = Ainda não há equipes.
teams-empty-admin = { $link } para colaborar com sua equipe.
teams-empty-admin-link-label = Crie uma
teams-empty-member = As equipes são criadas pelos administradores. Peça a eles que criem uma e adicionem você como membro.
teams-subtitle = Pessoas que compartilham reuniões, agendadas em rodízio ou todas juntas.
teams-search-placeholder = Filtrar por nome ou link

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Links de convite
invite-links-heading = Links de convite
invite-links-new = Novo evento interno
invite-links-help = Gere links de agendamento de uso único para tipos de evento internos. Qualquer colega autenticado pode criar e compartilhar links aqui.
invite-links-hosted-by = Organizado por { $host }
invite-links-get-link = Obter link
invite-links-invites = Convites
invite-links-empty = Ainda não há tipos de evento internos.<br>{ $link } com visibilidade «Interno» para que qualquer colega possa gerar links de agendamento.
invite-links-empty-link-label = Crie um tipo de evento
invite-links-js-generating = Gerando...
invite-links-js-copied = Copiado!
invite-links-js-error = Erro

teams-member-count =
    { $count ->
        [one] { $count } membro
       *[other] { $count } membros
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Fontes de agenda
sources-heading = Fontes de agenda
sources-add = Adicionar
sources-last-sync = Última sincronização:
sources-sync-failing = Sincronização falhando desde { $since } UTC: { $error }
sources-sync-check-password = O servidor de calendário recusou suas credenciais. Selecione “{ $edit }”, confira seu nome de usuário e salve sua senha atual.
sources-sync = Sincronizar
sources-full-resync = Ressincronização completa
sources-full-resync-title = Limpar o cache e baixar novamente todos os eventos do servidor
sources-test = Testar
sources-reconnect = Reconectar
sources-reconnect-title = Refazer o fluxo de consentimento do Google
sources-edit = Editar
sources-remove = Remover
sources-remove-confirm = Remover a fonte «{ $name }»? Isso apagará todos os eventos sincronizados a partir dela.
sources-no-write-calendar = Nenhuma agenda de gravação selecionada. Os agendamentos confirmados ficam no calrs e não são enviados para esta agenda. Escolha uma abaixo para ativar a gravação.
sources-write-calendar-read-only = A agenda em que os agendamentos são gravados agora é somente leitura, então eles não chegam até ela. Escolha abaixo uma em que você possa gravar.
sources-write-calendar-refused = Essa agenda não pode receber agendamentos: não é uma das agendas desta fonte ou a conta não pode gravar nela. Escolha outra.
sources-microsoft-not-ready = O calrs ainda não terminou de ler esta agenda. Até lá, suas páginas de agendamento não mostram horários livres. Isso leva até cerca de um minuto após conectar; se demorar mais, o erro de sincronização acima diz o motivo.
sources-write-bookings-to = Gravar os agendamentos em:
sources-write-none = Nenhuma (não gravar)
sources-empty = Nenhuma fonte de agenda conectada. { $link } para verificar a disponibilidade.
sources-empty-link-label = Adicione uma
sources-subtitle = Agendas que o calrs lê para saber quando você está ocupado, e onde grava os novos agendamentos.
sources-never-synced = Nunca sincronizado
sources-calendars = Agendas
sources-calendars-synced = Agendas sincronizadas: { $synced } de { $total }
source-calendars-page-title = Agendas a sincronizar
source-calendars-heading = Agendas a sincronizar
source-calendars-back = Voltar às fontes de agenda
source-calendars-help = Escolha quais agendas de { $name } o calrs sincroniza. Agendas desmarcadas nunca são baixadas e não bloqueiam a sua disponibilidade.
source-calendars-select-all = Selecionar todas
source-calendars-select-none = Desmarcar todas
source-calendars-write-badge = Reservas gravadas aqui
source-calendars-write-hint = As reservas confirmadas são gravadas nesta agenda, sincronizada ou não.
source-calendars-save = Salvar
source-calendars-saved = Salvo. As agendas recém-marcadas serão baixadas na próxima sincronização; use Sincronizar na página de fontes para baixá-las agora.
source-calendars-empty = Nenhuma agenda encontrada nesta fonte ainda. Sincronize para descobri-las.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Tipos de evento
event-types-heading = Tipos de evento
event-types-new = Novo
event-types-badge-disabled = desativado
event-types-badge-internal = interno
event-types-badge-private = privado
event-types-badge-resources = recursos
event-types-badge-active = ativo
event-types-badge-expired = expirado
event-types-badge-range-from = a partir de { $date }
event-types-badge-range-until = até { $date }
event-types-send-invites = Enviar convites
event-types-mode-collective = coletivo
event-types-mode-round-robin = rodízio
event-types-edit = Editar
event-types-disable = Desativar
event-types-enable = Ativar
event-types-embed = Incorporar
event-types-overrides = Exceções
event-types-team-settings = Configurações da equipe
event-types-invites = Convites
event-types-view-public = Ver a página pública
event-types-view-page = Ver a página
event-types-delete = Excluir
event-types-delete-confirm = Excluir o tipo de evento «{ $title }»? Esta ação não pode ser desfeita.
event-types-duplicate = Duplicar
event-types-duplicate-title = { $title } (cópia)
event-types-empty = Ainda não há tipos de evento. { $link } para começar a aceitar agendamentos.
event-types-empty-link-label = Crie um
event-types-subtitle = As reuniões que podem ser agendadas com você. Copie um link ou incorpore-o no seu site.
event-types-search-placeholder = Filtrar por título ou link
event-types-switch-label = Aceitando agendamentos

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Negrito (Ctrl+B)
editor-italic = Itálico (Ctrl+I)
editor-strikethrough = Tachado
editor-code = Código embutido
editor-link = Inserir link (Ctrl+K)
editor-toggle-preview = Mostrar ou ocultar a pré-visualização
editor-preview = Pré-visualização

# Profile and settings (templates/settings.html)

settings-page-title = Configurações
settings-heading = Perfil e configurações
settings-subtitle = Seu perfil público, idioma, fuso horário e horário de trabalho padrão.
settings-public-page-label = Sua página de agendamento pública
settings-copy = Copiar
settings-copied = Copiado!
settings-open = Abrir
settings-avatar = Avatar
settings-upload = Enviar
settings-remove = Remover
settings-display-name = Nome de exibição
settings-display-name-placeholder = Seu nome
settings-username = Nome de usuário
settings-username-hint = (usado na sua URL de agendamento)
settings-username-pattern-title = Apenas letras minúsculas, números e hifens
settings-username-help = Sua página de agendamento pública:
settings-title = Cargo
settings-title-placeholder = ex.: Engenheira de software, Gerente de produto
settings-title-help = Aparece no seu perfil público e na barra lateral.
settings-bio = Biografia
settings-bio-placeholder = Conte um pouco sobre você...
settings-bio-help = Aparece na sua página de agendamento pública. Aceita **negrito**, *itálico*, ~~tachado~~, `código` e [links](url).
settings-booking-email = E-mail de agendamento
settings-booking-email-help = Este endereço aparecerá nas suas páginas de agendamento públicas e nas notificações por e-mail. Deixe em branco para usar o e-mail de acesso.
settings-booking-email-warning = Verifique se este endereço existe no seu provedor de e-mail. Caso contrário, as notificações não serão entregues.
settings-timezone = Fuso horário
settings-timezone-help = Suas regras de disponibilidade e horários de agendamento são calculados neste fuso horário.
settings-language = Idioma
settings-language-auto = Automático (idioma do navegador)
settings-language-help = Escolha um idioma para a interface, ou deixe em Automático para seguir a configuração do navegador.
settings-public-page-language = Idioma das páginas públicas de agendamento
settings-public-page-language-visitor = O idioma de cada visitante
settings-public-page-language-host = Sempre o meu idioma
settings-public-page-language-help = Idioma do seu perfil público, das suas páginas de agendamento e dos e-mails que seus convidados recebem. "Sempre o meu idioma" usa o idioma escolhido acima.
settings-error-public-page-language = Escolha um idioma válido para as páginas públicas de agendamento.
settings-dynamic-group = Permitir que outras pessoas me incluam em links de grupo dinâmicos
settings-dynamic-group-help = Quando ativado, outros usuários podem criar URLs de reunião coletiva improvisadas que incluem você (ex.: { $example }).
settings-lend-resource = Emprestar meu acesso à agenda para reservas de recursos
settings-lend-resource-help = Quando um agendamento precisar reservar um recurso compartilhado (laboratório de demonstração, sala de reunião) no qual sua conta de agenda pode gravar, permita que o calrs use suas credenciais salvas para essa gravação.
settings-default-availability = Disponibilidade padrão
settings-default-availability-help = Seu horário de trabalho padrão. Usado nos links de grupo dinâmicos quando outras pessoas incluem você em uma reunião.
settings-copy-to-all = Copiar para todos os dias
settings-copy-to-all-title = Copiar as faixas do primeiro dia ativado para todos os outros dias ativados
settings-add-window = Adicionar faixa de horário
settings-remove-window = Remover a faixa
settings-save = Salvar as configurações
settings-appearance = Aparência
settings-card-profile = Perfil
settings-card-languages = Idiomas
settings-theme-system = Sistema
settings-theme-light = Claro
settings-theme-dark = Escuro

# Sign in (templates/auth/login.html)

login-page-title = Entrar
login-heading = Entrar
login-subtitle = Entre na sua conta do calrs
login-sso = Entrar com SSO
login-or = ou
login-email = E-mail
login-password = Senha
login-submit = Entrar com e-mail
login-no-account = Ainda não tem uma conta? { $link }
login-register-link = Cadastre-se

# Registration (templates/auth/register.html)

register-page-title = Cadastro
register-heading = Criar uma conta
register-subtitle = Cadastre uma nova conta do calrs
register-domains-limited = O cadastro está limitado a: { $domains }
register-name = Nome
register-name-placeholder = Seu nome
register-email = E-mail
register-password = Senha
register-password-hint = (mín. 12 caracteres)
register-submit = Criar uma conta
register-have-account = Já tem uma conta? { $link }
register-signin-link = Entre

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Muitas tentativas de login. Por favor, tente novamente mais tarde.
auth-error-invalid-credentials = E-mail ou senha inválidos
auth-error-internal = Erro interno
auth-error-registration-disabled = O cadastro está desativado.
auth-error-name-length = O nome deve ter entre 1 e 255 caracteres
auth-error-email-length = O e-mail deve ter entre 1 e 255 caracteres
auth-error-email-invalid = Por favor, informe um endereço de e-mail válido
auth-error-email-domain = Domínio de e-mail não permitido
auth-error-password-length = A senha deve ter pelo menos 12 caracteres
auth-error-email-taken = Este e-mail já está cadastrado
auth-sso-linked-elsewhere = Já existe uma conta com este e-mail vinculada a outra identidade SSO. Fale com a administração.
auth-sso-local-mfa = Já existe uma conta com este e-mail que usa autenticação de dois fatores, então ela não pode ser vinculada ao SSO automaticamente. Fale com a administração.
auth-sso-no-account = Não há nenhuma conta com este e-mail, e contas novas não são criadas automaticamente. Fale com a administração.
auth-sso-unverified = Seu provedor de identidade não verificou seu e-mail. Peça à administração que o verifique no provedor e tente novamente.
auth-sso-no-email = Seu provedor de identidade não enviou nenhum e-mail. Peça à administração que o compartilhe com o calrs e tente novamente.
auth-error-create-failed = Não foi possível criar a conta

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Fonte de agenda
source-test-sync-heading = Sincronização: { $name }
source-test-heading = Teste de conexão
source-write-page-title = Configurar a gravação na agenda
source-write-back = Voltar ao painel
source-write-heading = Onde os agendamentos devem ser gravados?
source-write-help = Quando alguém agendar uma reunião com você, o calrs pode criar o evento automaticamente na sua agenda. Escolha em qual agenda gravar os agendamentos de { $name }.
source-write-save = Salvar
source-write-skip = Pular por enquanto
source-write-sync-results = Resultados da sincronização

source-write-event-count =
    { $count ->
        [one] { $count } evento
       *[other] { $count } eventos
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Exceções por data
overrides-heading = Exceções por data
overrides-back-teams = Voltar às equipes
overrides-back-event-types = Voltar aos tipos de evento
overrides-intro = Adicione exceções para datas específicas em { $title }
overrides-add-heading = Adicionar uma exceção
overrides-date = Data
overrides-type = Tipo de exceção
overrides-type-blocked = Bloquear o dia inteiro
overrides-type-custom = Horário personalizado
overrides-start-time = Horário de início
overrides-end-time = Horário de término
overrides-add-submit = Adicionar a exceção
overrides-existing = Exceções existentes
overrides-badge-blocked = bloqueada
overrides-badge-custom = horário personalizado
overrides-delete = Excluir
overrides-delete-confirm = Excluir esta exceção?
overrides-empty = Ainda não há exceções por data.<br>Use o formulário acima para bloquear datas específicas (feriados, folgas) ou definir um horário personalizado.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Escolha um tipo de evento para agendar um horário.
team-profile-empty = Ainda não há tipos de evento disponíveis.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Diagnóstico
troubleshoot-empty = Nenhum tipo de evento encontrado. { $link } para começar a diagnosticar a disponibilidade.
troubleshoot-empty-link-label = Crie um
troubleshoot-subtitle = Veja por que os horários de { $title } estão disponíveis ou bloqueados
troubleshoot-buffer-before = { $duration } de intervalo antes
troubleshoot-buffer-after = { $duration } de intervalo depois
troubleshoot-min-notice = { $duration } de antecedência
troubleshoot-blocked-override = Bloqueado por uma exceção de data (folga)
troubleshoot-custom-hours-active = Exceção de horário personalizado ativa (substitui as regras semanais)
troubleshoot-microsoft-not-ready = Sua agenda Microsoft ainda não terminou a primeira sincronização: até lá, todos os horários aparecem ocupados. Veja Fontes de agenda.
troubleshoot-legend-available = Disponível
troubleshoot-legend-calendar-event = Evento da agenda
troubleshoot-legend-booking = Agendamento
troubleshoot-legend-resource = Recurso ocupado
troubleshoot-legend-outside = Fora do horário
troubleshoot-legend-buffer = Intervalo / antecedência mínima
troubleshoot-blocked-slots = Horários bloqueados
troubleshoot-none-date-blocked = Esta data está bloqueada por uma exceção de disponibilidade (folga). Nenhum horário disponível.
troubleshoot-none-custom-hours = Há uma exceção de horário personalizado ativa, mas nenhuma faixa corresponde. Verifique as configurações da exceção.
troubleshoot-none-no-rules = Não há regras de disponibilidade para este dia da semana. Este tipo de evento não pode ser agendado em { $date }.
troubleshoot-none-all-bookable = Nenhum horário bloqueado dentro do período de disponibilidade. Todos os horários podem ser agendados.
troubleshoot-label-outside = Fora da disponibilidade
troubleshoot-label-available = Disponível
troubleshoot-label-min-notice = Antecedência mínima ({ $duration })
troubleshoot-label-beyond-horizon = Além do horizonte de agendamento ({ $days } dias)
troubleshoot-label-outside-date-range = Fora do período agendável
troubleshoot-label-buffer = Intervalo ({ $duration })
troubleshoot-label-resource-busy = Recurso ocupado: { $names }
troubleshoot-detail-around = Em torno de: { $label }
troubleshoot-detail-around-booking = Em torno do agendamento de { $guest }
troubleshoot-reason-calendar-event = Evento da agenda: { $label }
troubleshoot-reason-booking = Agendamento: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Convites
invites-back-teams = Voltar às equipes
invites-back-event-types = Voltar aos tipos de evento
invites-intro = Envie links de convite para { $title }
invites-capped = <strong>A entrada foi limitada a { $max } destinatários por envio.</strong> Envie o restante em outra leva.
invites-failed-hint = Consulte os logs do servidor para mais detalhes.
invites-quick-link = Link rápido
invites-quick-link-help = Gere um link de uso único e copie-o para a área de transferência.
invites-get-link = Obter link
invites-or-email = Ou enviar por e-mail
invites-recipients = Destinatários
invites-recipients-hint = (um e-mail por linha, no máximo { $max })
invites-message = Mensagem pessoal
invites-message-hint = (opcional, enviada a todos os destinatários)
invites-message-placeholder = Estou ansioso para te mostrar uma demonstração...
invites-expires-in = Expira em
invites-expires-days = { $days } dias
invites-expires-never = Nunca
invites-allow-multiple = Permitir vários agendamentos por destinatário
invites-send = Enviar os convites
invites-sent-heading = Convites enviados
invites-badge-expired = expirado
invites-badge-used = usado
invites-badge-active = ativo
invites-sent-by = Enviado por { $name }
invites-uses = { $used }/{ $max } usos
invites-expires-at = Expira em { $date }
invites-copy-link = Copiar o link
invites-delete = Excluir
invites-delete-confirm = Excluir este convite?
invites-empty = Ainda não há convites enviados. Use o formulário acima para mandar a alguém um link de agendamento.
invites-js-generating = Gerando...
invites-js-copied = Copiado!
invites-js-error = Erro

invites-sent-count =
    { $count ->
        [one] { $count } convite enviado.
       *[other] { $count } convites enviados.
    }

invites-skipped-invalid =
    { $count ->
        [one] { $count } linha inválida ignorada:
       *[other] { $count } linhas inválidas ignoradas:
    }

invites-skipped-duplicate =
    { $count ->
        [one] { $count } linha duplicada ignorada:
       *[other] { $count } linhas duplicadas ignoradas:
    }

invites-failed =
    { $count ->
        [one] { $count } convite falhou (BD ou SMTP):
       *[other] { $count } convites falharam (BD ou SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Editar a fonte de agenda
source-form-title-add = Adicionar uma agenda
source-form-heading-edit = Editar a fonte de agenda
source-form-heading-add = Conectar uma agenda
source-form-subtitle-edit = Atualize a conexão. Deixe a senha em branco para manter a atual. Depois de alterar a URL ou o usuário, execute uma sincronização para atualizar a lista de agendas detectadas.
source-form-subtitle-add = Conecte um servidor CalDAV ou o Microsoft Exchange (EWS) para que o calrs possa verificar a disponibilidade quando alguém agendar.
source-form-server-title = Servidor CalDAV ou Exchange
source-form-backend = Backend
source-form-preset = Predefinição
source-form-connect-google = Conectar com o Google
source-form-google-unavailable = O Google Agenda não está disponível. Fale com a administração.
source-form-name = Nome de exibição
source-form-name-placeholder = Minha agenda
source-form-url-caldav = URL do CalDAV
source-form-url-ews = URL do endpoint EWS
source-form-username = Usuário
source-form-password = Senha
source-form-password-keep = Deixe em branco para manter a atual
source-form-password-placeholder = Senha de aplicativo ou senha da conta
source-form-skip-test = Pular o teste de conexão
source-form-skip-test-help = Use isto se o teste travar (acontece em algumas instalações do BlueMind ou do Zimbra). Você pode testar a conexão depois.
source-form-save = Salvar as alterações
source-form-add = Adicionar a fonte de agenda
source-form-help-google-configured = Clique no botão abaixo para autorizar o calrs a acessar seu Google Agenda.
source-form-help-google-unconfigured = A integração com o Google Agenda ainda não foi configurada. Peça à administração que configure as credenciais OAuth2 do Google no painel de administração.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Use o endpoint DAV do seu servidor BlueMind.<br> Normalmente: <code>https://mail.yourcompany.com/dav/</code><br> O usuário é o seu <strong>endereço de e-mail</strong> (ex.: <code>alice@yourcompany.com</code>), não apenas o nome de login.<br> Se o teste de conexão travar, marque «Pular o teste de conexão» e sincronize direto.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Use a raiz WebDAV, não a URL de uma agenda específica.<br> Normalmente: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Use seu endereço completo no caminho da URL.<br> Exemplo: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Use uma senha de aplicativo (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Use <code>https://caldav.icloud.com/</code><br> Você precisa de uma senha de aplicativo de <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Segurança &rarr; Senhas de aplicativo).
source-form-help-zimbra = <strong>Zimbra</strong> — Use o endpoint DAV do seu servidor Zimbra.<br> Normalmente: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Use o endpoint DAV do SOGo.<br> Normalmente: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Use a URL raiz do servidor.<br> Normalmente: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: Use o endpoint DAV do seu servidor Baikal.<br> Normalmente: <code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: Use o endpoint CalDAV do seu servidor Kerio Connect.<br> Normalmente: <code>https://mail.example.com/caldav/</code><br> O Kerio lista todas as agendas que você assina. Depois de adicionar a fonte, escolha quais sincronizar com o botão <em>Agendas</em>.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Use o endpoint SOAP:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> O usuário é o endereço da caixa postal; a senha precisa aceitar HTTP Basic sobre TLS (ative numa caixa de serviço se o seu tenant desativou o Basic).<br> Escolha também <strong>Microsoft Exchange (EWS)</strong> no menu Backend acima.
source-form-help-google = <strong>Google Agenda</strong>: conexão via OAuth2. Não é preciso senha.<br>
source-form-help-other = Informe a <strong>URL raiz DAV</strong> do seu servidor CalDAV, não a de uma agenda específica nem um link público.<br> O calrs descobrirá suas agendas automaticamente via PROPFIND (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Negrito
editor-italic-short = Itálico
editor-link-short = Inserir link

# Team creation (templates/team_form.html)

team-form-heading = Nova equipe
team-form-name = Nome da equipe
team-form-name-placeholder = Engenharia
team-form-slug = Identificador
team-form-slug-hint = (identificador compatível com URL)
team-form-slug-pattern-title = Apenas letras minúsculas, números e hifens
team-form-description = Descrição
team-form-optional = (opcional)
team-form-description-placeholder = Do que esta equipe cuida...
team-form-description-help = Aparece na página da equipe. Aceita **negrito**, *itálico* e [links](url).
team-form-visibility = Visibilidade
team-form-public = Pública
team-form-private = Privada
team-form-visibility-help = Equipes privadas recebem um token de convite para compartilhar. As públicas aparecem na página de perfil da equipe.
team-form-members = Membros
team-form-members-help = Você será adicionado automaticamente como administrador da equipe. Adicione usuários específicos ou vincule grupos OIDC.
team-form-search-placeholder = Buscar usuários ou grupos...
team-form-search-users = Usuários
team-form-search-groups = Grupos OIDC
team-form-you = (você)
team-form-submit = Criar a equipe

# Team settings (templates/team_settings.html)

team-settings-page-title = Configurações
team-settings-subtitle = Configurações da equipe: os administradores da equipe podem editá-las.
team-settings-public-url = URL pública
team-settings-public-url-help = Qualquer pessoa pode agendar por este link.
team-settings-invite-link = Link de convite
team-settings-invite-link-help = Compartilhe este link para dar acesso à página de agendamento desta equipe privada.
team-settings-avatar = Avatar da equipe
team-settings-profile = Perfil
team-settings-description-placeholder = Fale sobre esta equipe...
team-settings-description-help = Aparece na página de agendamento pública da equipe. Aceita **negrito**, *itálico* e [links](url).
team-settings-visibility-help = Equipes públicas aparecem na página de perfil da equipe. As privadas exigem um link de convite.
team-settings-members-help = Gerencie quem faz parte desta equipe. Adicione usuários específicos ou vincule grupos OIDC para sincronização automática.
team-settings-time-off-help = Ausências previstas dos membros, no seu fuso horário, { $timezone }. As notas deles continuam privadas.
team-settings-role-member = Membro
team-settings-role-admin = Administrador
team-settings-oidc-group = Grupo OIDC
team-settings-remove = Remover
team-settings-save = Salvar as alterações
team-settings-danger-zone = Zona de perigo
team-settings-danger-help = Excluir esta equipe permanentemente. Os tipos de evento serão desvinculados, não excluídos. Esta ação não pode ser desfeita.
team-settings-delete = Excluir esta equipe
team-settings-delete-confirm = Excluir a equipe «{ $name }»? Esta ação não pode ser desfeita.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Editar o tipo de evento
etf-heading-new = Novo tipo de evento
etf-disabled-banner = Este tipo de evento está desativado, por isso ninguém pode reservá-lo ainda.
etf-team = Equipe
etf-team-hint = (opcional: deixe em branco para um tipo de evento pessoal)
etf-team-personal = Pessoal
etf-scheduling-mode = Modo de atribuição
etf-mode-round-robin = Rodízio: atribuir a um membro disponível
etf-mode-collective = Coletivo: todos os membros precisam estar disponíveis
etf-scheduling-mode-help = «Rodízio» atribui o agendamento a um membro disponível (primeiro o menos ocupado). «Coletivo» exige que todos os membros estejam livres ao mesmo tempo.
etf-title = Título
etf-title-placeholder = Conversa inicial de 30 min
etf-slug = Identificador
etf-slug-placeholder = gerado a partir do título
etf-description-placeholder = Uma conversa rápida de apresentação para falar sobre...
etf-description-help = Aparece na página de agendamento. Aceita **negrito**, *itálico* e [links](url).
etf-location = Local
etf-location-link = Videochamada (URL fixa)
etf-location-jitsi = Jitsi (sala gerada automaticamente)
etf-location-webhook = Webhook (provedor próprio)
etf-location-phone = Telefone
etf-location-in-person = Presencial
etf-location-custom = Personalizado
etf-location-details = Detalhes
etf-location-details-placeholder = https://meet.example.com/minha-sala
etf-pattern-placeholder = Deixe em branco para usar o padrão da organização
etf-duration = Duração (minutos)
etf-slot-interval = Intervalo entre horários (minutos)
etf-slot-interval-placeholder = Igual à duração
etf-slot-interval-help = De quanto em quanto tempo os horários começam. Deixe em branco para acompanhar a duração.
etf-required-members = Membros necessários
etf-required-members-help = Todos os membros marcados precisam estar livres para que um horário seja oferecido. Desmarque quem quiser excluir (a disponibilidade dessa pessoa será ignorada).
etf-member-priority = Prioridade dos membros
etf-member-priority-help = Membros com prioridade mais alta recebem os agendamentos primeiro, quando disponíveis. Com a mesma prioridade, o equilíbrio segue os agendamentos recentes.
etf-member-timezone-title = Fuso horário do membro. O horário de trabalho pessoal dele é interpretado neste fuso.
etf-priority-high = Alta
etf-priority-medium = Média
etf-priority-low = Baixa
etf-section-availability = Disponibilidade
etf-timezone-help = Os horários abaixo são interpretados neste fuso. Em tipos de evento de equipe, escolha o fuso de trabalho da equipe (não necessariamente o de quem criou).
etf-reset-default = Restaurar meus padrões
etf-reset-default-title = Substituir estes horários pela disponibilidade padrão do seu perfil
etf-availability-prefilled = Preenchido a partir da sua { $link }. Você pode alterá-lo aqui para este tipo de evento.
etf-availability-prefilled-link = disponibilidade padrão
etf-section-buffers = Intervalos e antecedência
etf-buffer-before = Intervalo antes (min)
etf-buffer-after = Intervalo depois (min)
etf-min-notice = Antecedência mínima
etf-min-notice-help = Com quanta antecedência é preciso agendar.
etf-section-limits = Limites de agendamento
etf-first-slot-only = Um horário por dia
etf-first-slot-only-help = Mostrar apenas o primeiro horário disponível de cada dia.
etf-freq-limit = Limitar a frequência de agendamentos
etf-freq-limit-help = Limitar quantas vezes este evento pode ser agendado por período.
etf-add-limit = Adicionar um limite
etf-section-options = Opções de agendamento
etf-requires-confirmation = Exige confirmação
etf-requires-confirmation-help = Os agendamentos ficarão pendentes até você aprová-los pelo painel.
etf-sms = Notificações por SMS
etf-sms-off = Desativadas, sem pedir telefone
etf-sms-optional = Opcional, os convidados podem deixar um número
etf-sms-required = Obrigatório, os convidados precisam deixar um número
etf-sms-help = Envia um SMS ao convidado, além do e-mail, quando o agendamento é confirmado, remarcado, cancelado ou está prestes a começar. Quem deixar o campo em branco simplesmente não recebe SMS. Requer um gateway de SMS no { $link }.
etf-admin-panel-link = painel de administração
etf-additional-guests = Convidados adicionais
etf-guests-none = Os convidados não podem adicionar outras pessoas
etf-additional-guests-help = Permitir que quem agenda convide outros participantes, que receberão o convite da agenda.
etf-default-view = Visualização padrão da agenda
etf-view-month = Mês: grade de calendário com lista de horários
etf-view-week = Semana: colunas de 7 dias com os horários
etf-view-column = Coluna: dias em lista com os horários
etf-view-week-short = semanal
etf-view-column-short = de coluna
etf-default-view-help = A visualização que os convidados veem primeiro. Eles podem trocar quando quiserem.
etf-conflict-calendars = Agendas para conflitos
etf-conflict-calendars-help = Escolha quais agendas verificar em busca de conflitos. Se nenhuma for escolhida, são verificadas as suas agendas ocupadas, mas não as que colegas compartilharam com você: escolha todas as agendas que devem bloquear, incluindo as compartilhadas.
etf-no-resources = Ainda não há recursos compartilhados configurados. Adicione um (laboratório de demonstração, sala de reunião) no { $link } para exigi-lo aqui.
etf-section-access = Acesso e notificações
etf-visibility-public = Público: visível no seu perfil
etf-visibility-internal = Interno: qualquer colega pode gerar links de convite
etf-visibility-private = Privado: apenas por link de convite
etf-visibility-help = Define quem pode ver e agendar este tipo de evento.
etf-vis-internal = Interno
etf-reminder = Lembrete do agendamento
etf-reminder-none = Sem lembrete
etf-reminder-help = Enviar um e-mail de lembrete para você e para o convidado antes da reunião.
etf-guest-footer = Rodapé do e-mail
etf-guest-footer-placeholder = ex.: Dúvidas? Telefone: +55 11 91234-5678
etf-guest-footer-help = Adicionado ao final de cada e-mail que o convidado recebe sobre este agendamento, em todos os idiomas. Substitui o rodapé padrão definido pelo administrador. Apenas negrito, itálico e links.
etf-dynamic-group = Link de grupo dinâmico
etf-dynamic-group-help = Crie um link de reunião improvisado que verifica a disponibilidade sua e de outros usuários.
etf-dynamic-group-search = Busque um usuário para adicionar...
etf-dynamic-group-note = Só aparecem os usuários que permitem links de grupo dinâmicos.
etf-dynamic-group-url = URL do link de grupo
etf-watcher-teams = Equipes observadoras
etf-watcher-teams-help = As equipes selecionadas serão avisadas a cada agendamento. Seus membros podem assumir um agendamento para participar dele.
etf-watcher-team-locked = Não é uma das suas equipes, ela continua vinculada
etf-watcher-team-private = Uma equipe privada
etf-save = Salvar as alterações
etf-create = Criar o tipo de evento
etf-js-loading = Carregando...
etf-js-no-default = Nenhum padrão definido
etf-js-reset-done = Restaurado!
etf-js-error = Erro
etf-js-remove-limit = Remover o limite
etf-period-day = Por dia
etf-period-week = Por semana
etf-period-month = Por mês
etf-period-year = Por ano

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = Nenhum dia definido
etf-hint-every-day = Todos os dias
etf-fmt-day-one = %1 dia
etf-fmt-day-other = %1 dias
etf-fmt-hours = %1 h
etf-fmt-minutes = %1 min
etf-hint-buffer-both = %1 min antes, %2 min depois
etf-hint-buffer-before = %1 min de intervalo antes
etf-hint-buffer-after = %1 min de intervalo depois
etf-hint-notice = %1 de antecedência
etf-hint-no-buffers = Sem intervalos, pode agendar a qualquer hora
etf-hint-max = Máx. %1
etf-hint-period-day = /dia
etf-hint-period-week = /semana
etf-hint-period-month = /mês
etf-hint-period-year = /ano
etf-hint-no-limits = Sem limites
etf-hint-confirmation-required = Exige confirmação
etf-hint-auto-confirmed = Confirmação automática
etf-hint-extra-guests-one = até %1 convidado a mais
etf-hint-extra-guests-other = até %1 convidados a mais
etf-hint-view = visualização %1
etf-hint-reminder = lembrete %1 antes
etf-hint-no-reminder = sem lembrete

etf-guests-up-to =
    { $count ->
        [one] Até { $count } convidado adicional
       *[other] Até { $count } convidados adicionais
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } hora antes
       *[other] { $count } horas antes
    }

etf-reminder-days =
    { $count ->
        [one] { $count } dia antes
       *[other] { $count } dias antes
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Você está criando um tipo de evento <strong>público</strong> &mdash; qualquer pessoa com o link pode agendar.
etf-preset-private = Você está criando um tipo de evento <strong>privado</strong> &mdash; só quem você convidar pode agendar.
etf-preset-internal = Você está criando um tipo de evento <strong>interno</strong> &mdash; qualquer colega pode compartilhar o link de agendamento.
etf-preset-team = Você está criando um tipo de evento <strong>de equipe</strong> &mdash; os agendamentos são distribuídos entre os membros da equipe.
etf-pattern-hint = Padrão próprio opcional. Marcadores: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Deixe em branco para usar o padrão da organização definido pela administração.
etf-pattern-random-warning = Este padrão não tem o marcador <code>{"{"}random{"}"}</code>. Dois agendamentos deste tipo de evento no mesmo dia vão compartilhar a mesma sala, e o segundo convidado pode entrar na reunião do primeiro. Use salas fixas só se for exatamente isso que você quer.
etf-webhook-hint = A URL de reunião de cada agendamento vem do webhook que a administração configurou em Administração &rarr; Webhook de reunião. Aqui não é preciso nenhuma URL.

# Admin panel (templates/admin.html)

admin-page-title = Administração
admin-action-refused = Ação recusada:
admin-error-last-admin = Este é o último administrador ativo. Promova ou reative outro administrador primeiro.
admin-logo = Logotipo da empresa
admin-logo-help = Aparece nas páginas de agendamento públicas. PNG, JPEG, GIF ou WebP, no máximo 2 MB.
admin-logo-light = Tema claro
admin-logo-dark = Tema escuro
admin-logo-dark-help = Opcional. Aparece quando o visitante usa o tema escuro; sem ele, o logotipo claro é usado nos dois temas.
admin-logo-refused = O logotipo não foi salvo. Envie uma imagem PNG, JPEG, GIF ou WebP de no máximo 2 MB.
admin-favicon = Favicon
admin-favicon-help = Aparece nas abas do navegador e nos favoritos. Recomendado: um PNG quadrado de pelo menos 32×32 pixels, no máximo 512 KB. Sem um, aparece o caranguejo do calrs.
admin-favicon-saved = Favicon salvo.
admin-favicon-refused = O favicon não foi salvo. Envie uma imagem PNG, JPEG, GIF ou WebP de no máximo 512 KB.
admin-upload-save-failed = Não foi possível gravar o arquivo no diretório de dados do servidor. O log do servidor tem os detalhes.

# User and team avatar uploads (#307)
avatar-upload-refused = A imagem não foi salva. Envie uma imagem PNG, JPEG, GIF ou WebP de no máximo 2 MB.
avatar-upload-save-failed = Não foi possível salvar a imagem no servidor. Tente novamente mais tarde ou peça ao seu administrador para verificar o log do servidor.
admin-company-link = Link da empresa
admin-company-link-help = Nas páginas de agendamento públicas, o logotipo aponta para esta URL. Deixe em branco para não criar link.
admin-theme = Tema
admin-theme-help = Escolha um tema de cores para todas as páginas. A alternância entre claro e escuro é independente: os temas se adaptam aos dois modos.
admin-theme-default = Padrão
admin-theme-default-desc = Azul limpo
admin-theme-nord-desc = Geada ártica
admin-theme-dracula-desc = Roxo escuro
admin-theme-gruvbox-desc = Retrô quente
admin-theme-solarized-desc = O clássico do Ethan
admin-theme-tokyo-desc = Cidade em neon
admin-theme-custom = Personalizado
admin-theme-custom-desc = Suas cores
admin-custom-colors = Cores personalizadas
admin-color-accent = Cor de destaque
admin-color-accent-hover = Destaque ao passar o cursor
admin-color-bg = Fundo
admin-color-surface = Superfície
admin-color-text = Texto
admin-save-theme = Salvar o tema
admin-users = Usuários
admin-user-filter = Filtrar por nome ou e-mail…
admin-badge-admin = administrador
admin-badge-disabled = desativado
admin-impersonate = Personificar
admin-demote = Rebaixar
admin-promote = Promover
admin-disable = Desativar
admin-enable = Ativar
admin-delete = Excluir
admin-no-users-match = Nenhum usuário corresponde ao filtro.
admin-no-users = Ainda não há usuários.
admin-groups = Grupos
admin-group-filter = Filtrar por nome do grupo…
admin-group-name = Nome do grupo
admin-weight = peso:
admin-no-groups-match = Nenhum grupo corresponde ao filtro.
admin-no-groups = Ainda não há grupos sincronizados. Os grupos são sincronizados automaticamente a partir do seu provedor OIDC.
admin-auth-settings = Configurações de acesso
admin-registration-enabled = Cadastro ativado
admin-allowed-domains = Domínios de e-mail permitidos
admin-allowed-domains-hint = (separados por vírgulas, em branco para permitir todos)
admin-save-auth = Salvar as configurações de acesso
admin-system-settings = Configurações do sistema
admin-base-url = URL base
admin-base-url-help = URL pública desta instância. Usada nos redirecionamentos OIDC e nos links dos e-mails (aprovar/recusar, cancelar, lembretes).
admin-private-hosts = Lista de hosts privados permitidos
admin-private-hosts-help = Nomes de host, separados por vírgulas, que podem resolver para IPs privados ou reservados nas fontes CalDAV/EWS (exceção à proteção contra SSRF). Adicione apenas hosts que você controla (por exemplo, um servidor de agenda na mesma rede Docker). Deixe em branco para manter a proteção ativa em todos os hosts.
admin-trusted-proxies = Proxies confiáveis
admin-trusted-proxies-help = Endereços ou faixas CIDR dos proxies reversos cujo cabeçalho X-Forwarded-For é aceito para distinguir clientes nos limites de taxa. Deixe vazio para o padrão (faixas de loopback, privadas, locais únicas e link-local: um proxy no mesmo host ou na mesma rede Docker). Digite none se o calrs for acessado diretamente, para que um cliente não possa se passar por outro endereço.
admin-trusted-proxies-everyone = Proxies confiáveis: “{ $entry }” confiaria em todos os endereços, e qualquer cliente poderia se passar por outro. Informe o endereço ou a faixa do seu proxy.
admin-trusted-proxies-invalid = Proxies confiáveis: “{ $entry }” não é um endereço IP nem uma faixa CIDR.
admin-german-formal = Tratamento em alemão
admin-german-formal-du = Informal (du)
admin-german-formal-sie = Formal (Sie)
admin-german-formal-help = Como as páginas e os e-mails se dirigem aos visitantes cujo navegador pede alemão. Quem escolheu um idioma em Perfil e configurações mantém o seu.
admin-unset-env = Remova a variável de ambiente para poder editar isto aqui.
admin-save-system = Salvar as configurações do sistema
admin-status = Status:
admin-status-enabled = ativado
admin-status-disabled = desativado
admin-status-disabled-paren = (desativado)
admin-status-configured = configurado
admin-status-not-configured = não configurado
admin-via-environment = (pelo ambiente)
admin-issuer = Emissor:
admin-client-id = ID do cliente:
admin-instance = Instância:
admin-oidc-settings = Configurações de OIDC
admin-oidc-enabled = OIDC ativado
admin-issuer-url = URL do emissor
admin-client-id-label = ID do cliente
admin-client-secret = Segredo do cliente
admin-keep-current-hint = (deixe em branco para manter o atual)
admin-keep-current-set-hint = (deixe em branco para manter o atual: já há um definido)
admin-keep-unchanged = Deixe em branco para não alterar
admin-oidc-auto-register = Cadastrar automaticamente os novos usuários vindos do OIDC
admin-save-oidc = Salvar as configurações de OIDC
admin-google = Google Agenda (OAuth2)
admin-save-google = Salvar as configurações OAuth2 do Google
admin-captcha = Captcha
admin-instance-url = URL da instância
admin-site-key = Chave do site
admin-secret = Segredo
admin-widget-url = URL do script do widget
admin-widget-url-help = Altere se o CDN estiver bloqueado. As mudanças valem logo após salvar.
admin-wasm-url = URL do WASM do widget
admin-wasm-url-help = De onde o widget carrega o seu solucionador. Indique o arquivo WASM servido pelo seu servidor Cap para que as páginas de reserva não acessem mais cdn.jsdelivr.net. Deixe vazio para o valor padrão.
admin-captcha-wasm-url-invalid = A URL do WASM do widget deve ser uma URL http(s) absoluta.
admin-captcha-disable-help = Deixe em branco a URL da instância, a chave do site e o segredo para desativar o captcha nas páginas de agendamento.
admin-save-captcha = Salvar as configurações do captcha
admin-resources = Recursos
admin-resources-help = Recursos compartilhados agendáveis (laboratório de demonstração, salas de reunião) baseados num feed de agenda. Vinculados a tipos de evento, um recurso ocupado bloqueia os agendamentos.
admin-resource-stats = Eventos em cache: { $events } &middot; Vinculado a { $attached } tipo(s) de evento
admin-never = nunca
admin-resource-sync-failed = (a última tentativa falhou: { $error })
admin-writeback-enabled = Gravação: ativada ({ $via })
admin-writeback-readonly = Gravação: somente leitura
admin-teams-allowed = Equipes permitidas:
admin-teams-allowed-none = nenhuma (apenas administradores globais)
admin-sync-now = Sincronizar agora
admin-test-write = Testar a gravação
admin-delete-resource-confirm = Excluir este recurso? Os tipos de evento que o usam deixarão de verificá-lo.
admin-name = Nome
admin-name-help = Deixe em branco para pegar o nome do feed.
admin-feed-url = URL do feed ICS (endereço de publicação)
admin-feed-url-help = BlueMind: o endereço de agenda público ou privado da agenda do recurso.
admin-caldav-url = URL da coleção CalDAV (para gravação)
admin-caldav-url-help = Opcional. No BlueMind é deduzida automaticamente da URL do feed.
admin-caldav-username = Usuário do CalDAV
admin-caldav-password = Senha do CalDAV
admin-resource-teams = Equipes autorizadas a usar este recurso
admin-resource-teams-help = Os administradores dessas equipes podem vincular o recurso aos tipos de evento da equipe. Em branco: apenas administradores globais.
admin-no-teams = Ainda não há equipes.
admin-save-resource = Salvar o recurso
admin-add-resource = Adicionar um recurso
admin-jitsi = Jitsi (links de reunião gerados automaticamente)
admin-jitsi-help = Quando o local de um tipo de evento é «Jitsi (sala gerada automaticamente)», o calrs monta uma URL de sala nova para cada agendamento acrescentando o padrão abaixo à sua URL base do Jitsi. Nenhuma chamada a API externa é necessária.
admin-display-name = Nome de exibição
admin-jitsi-display-name-placeholder = ex.: Meet DYB
admin-jitsi-display-name-help = Aparece para os convidados no seletor de horários e no formulário de agendamento. Se ficar em branco, usa-se «Videochamada».
admin-room-pattern = Padrão do nome da sala
admin-jitsi-disable-help = Deixe a URL base em branco para desativar a geração automática do Jitsi.
admin-save-jitsi = Salvar as configurações do Jitsi
admin-meeting-webhook = Webhook de reunião (provedor próprio)
admin-webhook-url = URL do webhook
admin-webhook-display-name-placeholder = ex.: Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Aparece para os convidados no lugar do rótulo genérico «Videochamada».
admin-authentication = Autenticação
admin-auth-none = Nenhuma
admin-auth-hmac = HMAC-SHA256 (cabeçalho X-Calrs-Signature)
admin-shared-secret = Segredo compartilhado
admin-webhook-disable-help = Deixe a URL em branco para desativar o webhook de reunião.
admin-save-webhook = Salvar as configurações do webhook
admin-smtp = Configurações de SMTP
admin-smtp-test-sent = E-mail de teste enviado.
admin-smtp-test-failed = Não foi possível enviar o e-mail de teste. Verifique os logs do servidor e suas configurações de SMTP.
admin-smtp-env-error = Erro na configuração de SMTP vinda do ambiente:
admin-smtp-host = Host:
admin-smtp-from = Remetente:
admin-smtp-enabled = SMTP ativado
admin-host = Host
admin-port = Porta
admin-tls-mode = Modo TLS
admin-tls-starttls = STARTTLS (porta 587)
admin-tls-implicit = TLS implícito (porta 465)
admin-tls-none = Nenhum, sem criptografia (apenas MTA local)
admin-smtp-username-hint = (deixe em branco para um relay sem autenticação)
admin-from-email = E-mail do remetente
admin-from-name = Nome do remetente
admin-save-smtp = Salvar as configurações de SMTP
admin-send-test-email = Enviar um e-mail de teste para
admin-send-test-email-hint = (por padrão, o e-mail da sua conta)
admin-send-test-email-btn = Enviar o e-mail de teste
admin-smtp-clear-confirm = Excluir a configuração de SMTP salva no banco de dados?
admin-clear-db-config = Limpar a configuração do banco de dados
admin-sms = Configurações de SMS
admin-sms-help = Opcional. Os SMS só são enviados em agendamentos de tipos de evento com as «Notificações por SMS» ativadas, e apenas quando o convidado deixou um número de telefone.
admin-sms-test-sent = Mensagem de teste enviada.
admin-sms-test-checked = Credenciais aceitas.
admin-sms-test-error = O gateway de SMS recusou a requisição.
admin-sms-captcha-warning = O formulário de agendamento é público e o número do destinatário vem do convidado, então SMS sem captcha é um relay aberto que outra pessoa pode cobrar de você. Configure o captcha acima e restrinja os países de destino nas configurações do seu gateway.
admin-sms-sent-today = Enviados hoje:
admin-sms-segments-today = Segmentos cobrados hoje:
admin-sms-unknown-today = Sem resposta do gateway, contados no limite:
admin-sms-of-cap = de { $cap }
admin-sms-config-error = Erro na configuração de SMS:
admin-sms-gateway = Gateway:
admin-sms-account = Conta:
admin-sms-sender = Remetente:
admin-sms-enabled = SMS ativados
admin-sms-gateway-label = Gateway
admin-required-on-switch = Obrigatório ao trocar de gateway
admin-sms-docs = Documentação da API do { $provider }
admin-sms-country = Código de país padrão
admin-sms-country-hint = (usado quando os convidados informam um número local)
admin-sms-daily-cap = Limite diário
admin-sms-daily-cap-hint = (segmentos de SMS cobrados por dia UTC para toda a instância, 0 para não limitar)
admin-sms-daily-cap-help = Uma mensagem de até 160 caracteres é um segmento, ou de até 70 se tiver um caractere fora do alfabeto GSM; uma mais longa é cobrada como um segmento a cada 153 caracteres (67), e as mensagens de teste também contam. Passado o limite, o calrs para de enviar SMS e continua enviando e-mails, para que nenhum agendamento falhe porque o orçamento de SMS acabou.
admin-save-sms = Salvar as configurações de SMS
admin-send-test-sms = Enviar uma mensagem de teste para
admin-send-test-sms-hint-check = (deixe em branco para apenas verificar as credenciais)
admin-send-test-sms-hint-e164 = (formato E.164)
admin-test-gateway = Testar o gateway
admin-sms-clear-confirm = Excluir a configuração de SMS salva no banco de dados?
admin-sms-allow-all = Permitir que qualquer usuário ative os SMS nos seus tipos de evento
admin-sms-allow-all-help = Desativado por padrão: os SMS gastam crédito da conta configurada aqui, então apenas administradores podem colocar um tipo de evento em modo SMS.
admin-save-policy = Salvar a política
admin-guest-footer = Rodapé dos e-mails para convidados
admin-guest-footer-help = Um texto curto adicionado ao final de cada e-mail enviado a convidados e participantes: confirmações, lembretes, cancelamentos etc. Os e-mails do anfitrião e do membro da equipe que assumiu o agendamento não mudam.
admin-guest-footer-default = Rodapé padrão
admin-guest-footer-default-help = Usado quando um tipo de evento não tem rodapé próprio. O mesmo texto é enviado em todos os idiomas. Apenas negrito, itálico e links.
admin-guest-footer-allow-all = Permitir que qualquer usuário defina um rodapé nos seus tipos de evento
admin-guest-footer-allow-all-help = Desativado por padrão: o rodapé sai em nome desta instância, então só administradores podem escrevê-lo. Um rodapé definido em um tipo de evento substitui o padrão acima.
admin-save-guest-footer = Salvar o rodapé

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Copiar
admin-copied = Copiado
admin-sections = Seções da administração
admin-tab-overview = Visão geral
admin-tab-users = Usuários
admin-tab-access = Login e segurança
admin-tab-notifications = E-mail e SMS
admin-tab-meetings = Links de reunião
admin-tab-resources = Recursos
admin-tab-branding = Identidade visual
admin-tab-system = Sistema
admin-att-title = Requer atenção
admin-mast-users = { $count ->
    [one] { $count } usuário
   *[other] { $count } usuários
}
admin-mast-bookings = { $count ->
    [one] { $count } agendamento
   *[other] { $count } agendamentos
}
admin-mast-attention = { $count ->
    [one] { $count } item requer atenção.
   *[other] { $count } itens requerem atenção.
}
admin-mast-clear = Nada requer atenção.
admin-sev-failing = Falhando
admin-sev-missing = Ausente
admin-sev-off = Desligado
admin-sev-exposed = Exposto
admin-sev-expiring = Expirando
admin-sev-stale = Atrasado
admin-fig-title = Números principais
admin-chart-week-short = Sem. { $week }
admin-chart-now = agora
admin-chart-ended-key = Cancelados ou recusados, contados abaixo de cada semana
admin-pct = { $value }%
admin-att-review = Revisar
admin-att-smtp-error = A configuração SMTP do ambiente é inválida: nenhum e-mail é enviado.
admin-att-smtp-missing = O e-mail não está configurado: convidados e anfitriões não recebem confirmações, lembretes nem cancelamentos.
admin-att-smtp-disabled = O envio de e-mails está desativado.
admin-att-sources-failing = Fontes de calendário com falha na sincronização
admin-att-writeback = Agendamentos futuros ausentes do calendário do anfitrião
admin-att-sms-captcha = O SMS está configurado sem captcha: o formulário público de agendamento pode ser usado para enviar mensagens pagas.
admin-att-resources-failing = Feeds de recursos com falha na sincronização
admin-att-pending-expiring = Solicitações pendentes que expiram em até 24 horas
admin-att-sources-stale = Fontes de calendário sem sincronização há mais de 24 horas
admin-att-base-url = A URL base pública não está definida: os links nos e-mails e os redirecionamentos do login único podem não funcionar.
admin-kpi-bookings = Agendamentos, últimos 30 dias
admin-kpi-prev = 30 dias anteriores: { $count }
admin-kpi-upcoming = Próximas reuniões
admin-kpi-upcoming-week = Próximos 7 dias: { $count }
admin-kpi-pending = Solicitações pendentes
admin-kpi-pending-expiring = Expiram em até 24 horas: { $count }
admin-kpi-pending-none = Nada aguardando aprovação
admin-kpi-pending-ok = Nenhuma expira em até 24 horas
admin-kpi-active = Usuários ativos
admin-kpi-active-sub = Fizeram login nos últimos 30 dias, do total de contas ativas
admin-chart-weekly = Agendamentos por semana
admin-chart-weekly-help = Agendamentos feitos a cada semana nas últimas 12 semanas, por status atual.
admin-series-confirmed = Confirmados
admin-series-pending = Pendentes
admin-series-ended = Cancelados ou recusados
admin-chart-bar-label = Semana de { $week }: { $confirmed } confirmados, { $pending } pendentes, { $ended } cancelados ou recusados
admin-chart-table = Mostrar como tabela
admin-chart-week = Semana de
admin-chart-total = Total
admin-chart-empty = Nenhum agendamento nas últimas 12 semanas.
admin-status-title = Agendamentos por status
admin-status-empty = Nenhum agendamento ainda.
admin-st-cancelled = Cancelados
admin-st-declined = Recusados
admin-svc-title = Serviços
admin-svc-email = E-mail (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Login único (OIDC)
admin-svc-google = Google Agenda
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Cadastro aberto
admin-svc-jitsi = Links de reunião Jitsi
admin-svc-webhook = Webhook de reunião
admin-svc-base-url = URL base pública
admin-state-error = erro
admin-top-event-types = Tipos de evento mais agendados
admin-top-hosts = Anfitriões mais requisitados
admin-top-help = Agendamentos confirmados feitos nos últimos 90 dias.
admin-top-empty = Nenhum agendamento confirmado nos últimos 90 dias.
admin-top-team = equipe
admin-health-title = Saúde dos calendários
admin-health-help = Estado de sincronização de cada fonte de calendário e agendamentos que não puderam ser gravados no calendário de um anfitrião.
admin-health-healthy = Saudáveis
admin-health-failing = Com falha
admin-health-stale = Sem sincronizar há 24 h
admin-health-disabled = Desativadas
admin-health-writeback-count = Falhas de gravação
admin-health-no-sources = Nenhuma fonte de calendário conectada ainda.
admin-health-failing-title = Fontes com falha na sincronização
admin-health-col-source = Fonte
admin-health-col-owner = Proprietário
admin-health-col-error = Último erro
admin-health-col-since = Com falha desde
admin-health-attempts = Tentativas com falha: { $count }
admin-health-owner-hint = A disponibilidade continua sendo calculada a partir da última sincronização bem-sucedida. O proprietário vê o erro na página de fontes de calendário e recebe um e-mail se ele persistir.
admin-health-writeback-title = Agendamentos ausentes do calendário do anfitrião
admin-health-col-booking = Agendamento
admin-health-col-host = Anfitrião
admin-health-col-retry = Nova tentativa
admin-health-retrying = nova tentativa agendada
admin-health-retry-exhausted = tentativas esgotadas
admin-health-resources-title = Feeds de recursos com falha na sincronização
admin-inv-title = Inventário
admin-inv-users = Contas de usuário
admin-inv-users-sub = Administradores: { $admins }, desativadas: { $disabled }
admin-inv-signin-sub = Senha: { $local }, SSO: { $sso }
admin-inv-new-users = Novas contas, 30 dias
admin-inv-mfa-sub = Contas locais com dois fatores ativado
admin-inv-teams = Equipes
admin-inv-groups-sub = Grupos OIDC: { $count }
admin-inv-event-types = Tipos de evento
admin-inv-event-types-sub = Ativos: { $enabled }, de equipe: { $team }
admin-inv-bookings = Agendamentos
admin-inv-bookings-sub = Confirmados: { $count }
admin-inv-sources = Fontes de calendário
admin-inv-sources-sub = Ativas: { $count }
admin-inv-resources-failing = Feeds com falha: { $count }
admin-inv-sms = SMS, últimos 30 dias
admin-inv-sms-today = hoje: { $count }
admin-users-filter-label = Filtrar usuários
admin-filter-all = Todos
admin-filter-admins = Administradores
admin-filter-disabled = Desativados
admin-filter-never = Nunca fizeram login
admin-provider-local = Senha
admin-provider-oidc = SSO
admin-col-user = Usuário
admin-col-role = Função
admin-col-signin = Login
admin-col-last = Último login
admin-col-created = Entrou
admin-col-actions = Ações
admin-user-actions = Ações para { $name }
admin-role-user = membro
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Excluir permanentemente
admin-users-shown = %1 de %2 usuários

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = Excluir permanentemente o usuário { $email }?{"\u000A"}{"\u000A"}Isso remove a conta dele, o perfil de agendamento, as fontes de agenda, os tipos de evento e todos os dados que pertencem exclusivamente a ele. Agendamentos passados serão excluídos junto com os tipos de evento.{"\u000A"}{"\u000A"}Para usuários de OIDC/SSO: se o cadastro automático estiver ativado, esta pessoa será recriada no próximo login.{"\u000A"}{"\u000A"}Esta ação não pode ser desfeita.
admin-system-settings-help = URL pública e configurações de segurança de rede. Também podem ser definidas pelas variáveis de ambiente <code>CALRS_BASE_URL</code> e <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. Quando uma variável de ambiente está definida, ela <strong>tem prioridade</strong> sobre o valor abaixo.
admin-set-by-env = definido pelo ambiente ({ $var }), tem prioridade sobre o valor salvo
admin-google-help = Para ativar a integração com o Google Agenda, crie credenciais OAuth2 no <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. Ative a <strong>CalDAV API</strong> (leitura dos horários ocupados e gravação das reservas) e a <strong>Google Calendar API</strong> (links do Google Meet) e depois adicione { $redirect_uri } como URI de redirecionamento autorizado.
admin-room-pattern-help = Marcadores disponíveis: <code>{"{"}username{"}"}</code> (organizador), <code>{"{"}event{"}"}</code> (identificador do tipo de evento), <code>{"{"}date{"}"}</code> (AAAAMMDD), <code>{"{"}random{"}"}</code> (8 caracteres). Padrão: { $default }.
admin-room-pattern-warning = Sem <code>{"{"}random{"}"}</code> o nome da sala é previsível: dois convidados que agendem o mesmo tipo de evento no mesmo dia acabam na mesma sala e podem ver a reunião um do outro. Salas fixas são permitidas (por exemplo, uma sala pessoal por organizador), mas ative isso só se entender a contrapartida.
admin-meeting-webhook-help = Quando o local de um tipo de evento é «Webhook (provedor próprio)», o calrs envia os dados do agendamento por POST para esta URL na confirmação e espera de volta um corpo JSON <code>{"{"}"url": "https://..."{"}"}</code>.
admin-auth-hmac-help = Com HMAC, o calrs envia <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> calculado sobre o corpo bruto da requisição.
admin-tls-none-warning = Escolha <strong>Nenhum</strong> apenas para um relay nesta máquina que não ofereça STARTTLS, ou cujo certificado seja autoassinado. As mensagens, e quaisquer credenciais, trafegam sem criptografia.
admin-smtp-env-error-help = Corrija as variáveis de ambiente <code>CALRS_SMTP_*</code>, ou remova-as para gerenciar o SMTP pelo banco de dados aqui.
admin-smtp-env-managed = Gerenciado por <strong>variáveis de ambiente</strong> (têm prioridade sobre o banco de dados). Altere as variáveis <code>CALRS_SMTP_*</code>, ou remova-as para gerenciar o SMTP daqui.
admin-smtp-env-help = Como alternativa, configure por variáveis de ambiente (que têm prioridade sobre isto): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> ou <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Só <code>CALRS_SMTP_HOST</code> e <code>CALRS_SMTP_FROM_EMAIL</code> são obrigatórias; omita usuário e senha para retransmitir por um MTA local sem autenticação.
admin-sms-env-error-help = Corrija as variáveis de ambiente <code>CALRS_SMS_*</code>, ou remova-as para gerenciar os SMS pelo banco de dados aqui.
admin-sms-env-managed = Gerenciado por <strong>variáveis de ambiente</strong> (têm prioridade sobre o banco de dados). Altere as variáveis <code>CALRS_SMS_*</code>, ou remova-as para gerenciar os SMS daqui.
admin-sms-env-help = Como alternativa, configure por variáveis de ambiente (que têm prioridade sobre isto): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>O modo de teste da Twilio está ativado</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Os convidados recebem o modelo predefinido da Twilio <code>sms_appointment_reminders</code> em vez da mensagem real, e apenas números verificados no seu console da Twilio são alcançados. É um recurso de teste para contas de avaliação. Remova a variável antes de aceitar agendamentos.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Escolha o protocolo que o seu servidor fala. O EWS é voltado a instalações locais do Exchange 2019/2016/2013.

admin-sms-going-live = <strong>Antes de entrar em produção:</strong> restrinja os países de destino no seu gateway (na Twilio isso se chama Geo Permissions), mantenha a conta pré-paga sem recarga automática, e deixe o captcha ativado. Juntas, essas três medidas limitam quanto uma tentativa de SMS pumping pode custar a você.

troubleshoot-heading = Diagnóstico de disponibilidade

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = O nome e o identificador são obrigatórios.
form-error-team-name-length = O nome não pode passar de 255 caracteres.
form-error-team-description-length = A descrição não pode passar de 5000 caracteres.
form-error-slug-charset = O identificador só pode conter letras minúsculas, números e hifens.
form-error-slug-reserved = Este identificador é reservado. Por favor, escolha outro.
form-error-team-slug-taken = Já existe uma equipe com este identificador.
form-error-title-required = É preciso um título para gerar o identificador.
form-error-event-type-slug-taken = Já existe um tipo de evento com este identificador.
form-error-event-type-slug-taken-team = Já existe um tipo de evento com este identificador nesta equipe.
form-error-event-type-title-required = O título é obrigatório.
form-error-event-type-title-length = O título pode ter no máximo 255 caracteres.
form-error-event-type-duration = A duração deve ser um número inteiro de minutos, de 1 a 1440 (24 horas).
form-error-event-type-number = Intervalos, antecedência mínima, lembrete e convidados adicionais devem ser números inteiros, 0 ou mais.
form-error-event-type-horizon = O horizonte de agendamento deve ser um número inteiro de dias, 0 ou mais. Deixe em branco para não ter limite.
form-error-location-required = Os detalhes do local são obrigatórios (por exemplo, um link de videochamada, um telefone ou um endereço).
form-error-bookable-range-order = A data final deve ser igual ou posterior à data inicial.
form-error-bookable-range-invalid = Informe as datas no formato AAAA-MM-DD.
form-error-not-team-admin = Você não é administrador desta equipe.
form-error-no-account = Nenhum perfil de agendamento encontrado. Por favor, fale com a administração.
form-error-all-fields-required = Todos os campos são obrigatórios.
form-error-encryption = Erro de criptografia.
form-error-connection-failed = A conexão falhou: { $error }. Verifique a URL e as credenciais, ou marque «Pular o teste de conexão» para salvar mesmo assim.

# Settings page flash (src/web/mod.rs)

settings-saved = Configurações salvas.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = O nome deve ter entre 1 e 255 caracteres.
settings-error-username-length = O nome de usuário deve ter pelo menos 2 caracteres.
settings-error-username-taken = Este nome de usuário já está em uso.
settings-error-booking-email = Por favor, informe um endereço de e-mail de agendamento válido.
settings-error-save-failed = Não foi possível salvar as configurações.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = Equipe não encontrada, ou você não é administrador dela.
error-team-not-found = Equipe não encontrada.
error-event-type-not-found = Tipo de evento não encontrado.
error-decrypt-failed = Não foi possível descriptografar as credenciais salvas.
error-source-not-found = Fonte não encontrada.
error-source-no-password = Esta fonte não tem senha salva.
error-oauth-invalid-state = Parâmetro de estado inválido. Por favor, tente novamente.
error-oauth-no-code = Nenhum código de autorização recebido.
error-oauth-not-configured = O Google OAuth2 não está configurado.
error-no-scheduling-account = Nenhum perfil de agendamento encontrado.
error-private-event-type-not-found = Tipo de evento privado não encontrado.
error-access-denied = Acesso negado.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = Este horário não está mais disponível.
error-slot-too-soon = Este horário não está mais disponível (muito em cima da hora).
error-slot-beyond-horizon = Este horário está além da janela de agendamento.
error-slot-not-yet-bookable = Este horário ainda não está aberto para reservas.
error-invite-required = Este tipo de evento exige um link de convite.
error-invite-invalid = Link de convite inválido.
error-invite-expired = Este link de convite expirou.
error-invite-used = Este link de convite já foi usado.
error-invalid-date = Data inválida.
error-invalid-time = Horário inválido.
error-invalid-date-format = Formato de data inválido.
error-invalid-time-format = Formato de horário inválido.
error-too-many-bookings = Muitas tentativas de agendamento. Por favor, tente novamente em alguns minutos.
error-too-many-requests = Muitas requisições. Por favor, tente novamente mais tarde.
error-no-members-available = Nenhum membro da equipe está disponível para este horário.
error-dynamic-group-public-only = Links de grupo dinâmicos só estão disponíveis para tipos de evento públicos.
error-user-not-found = Usuário não encontrado.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Falha na verificação do captcha
bae-title-invalid-booking = Dados do agendamento inválidos
bae-title-unavailable = Indisponível no momento
bae-title-cannot-approve = Não é possível aprovar este agendamento
bae-title-invalid-link = Link inválido
bae-title-invalid-or-expired = Link inválido ou expirado
bae-title-booking-not-found = Agendamento não encontrado
bae-title-already-approved = Já aprovado
bae-title-already-declined = Já recusado
bae-title-already-cancelled = Já cancelado
bae-title-booking-cancelled = Agendamento cancelado
bae-title-booking-declined = Agendamento recusado

# Booking action error page: bodies

bae-body-go-back = Por favor, volte e tente novamente.
bae-body-unavailable = O organizador não está aceitando mais agendamentos para esta data. Por favor, escolha outra data ou volte mais tarde.
bae-body-resource-gone = Um recurso necessário não está mais disponível neste horário. Peça ao convidado para escolher outro horário.
bae-body-no-claim-token = Nenhum token informado.
bae-body-claim-invalid = Este link não é mais válido.
bae-body-booking-gone = Este agendamento não existe mais.
bae-body-decline-link-invalid = Este link de recusa é inválido, expirou, ou o agendamento já foi processado.
bae-body-cancel-link-invalid = Este link de cancelamento é inválido, expirou, ou o agendamento já foi cancelado.
bae-body-cancel-link-invalid-short = Este link de cancelamento é inválido ou expirou.
bae-body-reschedule-link-invalid = Este link de remarcação é inválido, expirou, ou o agendamento já foi processado.
bae-body-approval-link-invalid = Este link de aprovação é inválido ou expirou.
bae-body-already-approved = Este agendamento já foi aprovado.
bae-body-already-declined = Este agendamento já foi recusado.
bae-body-already-cancelled = Este agendamento já foi cancelado.
bae-body-was-cancelled = Este agendamento foi cancelado.
bae-body-declined-by-host = Este agendamento foi recusado pelo organizador.

# Booking form validation (src/web/mod.rs)

validate-name-length = O nome deve ter entre 1 e 255 caracteres.
validate-email-length = O e-mail deve ter entre 1 e 255 caracteres.
validate-email-invalid = Por favor, informe um endereço de e-mail válido.
validate-notes-length = As observações não podem passar de 5000 caracteres.
validate-date-too-far = Não é possível agendar com mais de um ano de antecedência.
validate-guest-footer-too-long = O rodapé do e-mail não pode passar de 500 caracteres.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = Este tipo de evento não aceita convidados adicionais.
guests-too-many =
    { $max ->
        [one] Você pode adicionar no máximo um convidado adicional.
       *[other] Você pode adicionar no máximo { $max } convidados adicionais.
    }
guests-invalid-email = E-mail de convidado adicional inválido: { $email }
dynamic-group-min-usernames = Os links de grupo dinâmico exigem pelo menos dois nomes de usuário.
dynamic-group-user-not-found = Usuário “{ $username }” não encontrado.
dynamic-group-user-opted-out = O usuário “{ $username }” não ativou os links de grupo dinâmico.

error-slot-unavailable-member = Este horário não está mais disponível ({ $username } tem um conflito).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Pedido expirado: { $event }, { $date } às { $time } ({ $tz }). Sem resposta, escolha outro horário.
email-pending-expired-status = Pedido expirado
email-pending-expired-headline = Seu pedido de agendamento expirou: o organizador não respondeu a tempo. Escolha outro horário, por favor.
email-pending-expired-action = Escolher outro horário
bae-body-host-busy = O organizador (ou um membro necessário da equipe) não está mais livre neste horário. Peça ao convidado para escolher outro horário.
bae-body-host-not-synced = A agenda Microsoft de um organizador ainda não terminou a primeira sincronização, então o calrs não sabe se este horário está livre. Tente de novo em um minuto ou veja o erro de sincronização da fonte em Fontes de agenda.
bookings-error-generic = Algo deu errado.
bookings-error-no-bookable-dates = Este tipo de evento não tem mais datas disponíveis, então o convidado não poderia escolher um novo horário. Amplie primeiro o período de reserva.
bookings-error-reschedule-pending = O convidado já foi solicitado a escolher um novo horário e ainda não respondeu.
bookings-error-reschedule-resend-too-soon = A solicitação foi enviada ao convidado há menos de uma hora. Tente novamente mais tarde.
bookings-resend-reschedule = Reenviar solicitação
bookings-resend-reschedule-hint = Enviar de novo o mesmo link ao convidado (no máximo uma vez por hora)
troubleshoot-detail-pending-request = { $title } (pedido pendente)
troubleshoot-detail-claimed-booking = { $title } (agendamento assumido)
troubleshoot-detail-unsupported-recurrence = { $calendar } (regra de repetição que o calrs não consegue ler, contada como ocupada desde o início)
etf-pending-blocks-slot = Pedidos pendentes bloqueiam o horário
etf-pending-blocks-slot-help = Enquanto um pedido aguarda sua resposta, ninguém mais pode agendar esse horário, nem neste nem nos seus outros tipos de evento.
etf-pending-expiry = Expiração dos pedidos
etf-pending-expiry-help = Um pedido que você não responder até lá é recusado automaticamente e pedimos ao convidado que escolha outro horário. Ele termina antes se a reunião estiver próxima demais para outra pessoa ainda agendar o horário. Você recebe um lembrete na metade do prazo.
etf-pending-expiry-never = Nunca

etf-pending-expiry-hours =
    { $hours ->
        [one] Após { $hours } hora
       *[other] Após { $hours } horas
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Enviado por
email-sender-via = { $host } via { $instance }
email-date-at-time = { $date } às { $time }
email-detail-phone = Telefone:
email-detail-expires = Expira:
email-detail-new-date = Nova data:
email-detail-new-time = Novo horário:
email-detail-previous = Anterior:
email-detail-requested = Solicitado:
email-detail-originally = Originalmente:
email-detail-organizer = Organizador:
email-detail-booked-by = Agendado por:
email-detail-invited-by = Convidado por:
email-detail-message = Mensagem:
email-action-approve = Aprovar
email-action-decline = Recusar
email-action-pick-new-time = Escolher um novo horário
email-host-approve-line = Aprovar: { $url }
email-host-decline-line = Recusar: { $url }
email-host-approval-dashboard = Acesse o seu painel para confirmar ou recusar este agendamento.
email-host-new-subject = Novo agendamento: { $event }, { $guest } ({ $date })
email-host-new-heading = Novo agendamento!
email-host-new-message = { $guest } agendou um horário com você.
email-host-confirmed-subject = Confirmado: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Agendamento confirmado
email-host-confirmed-message = Você aprovou o agendamento com { $guest }.
email-host-confirmed-footer = O evento foi adicionado à sua agenda.
email-host-sync-failure-subject = Ação necessária: agenda não atualizada para { $event } ({ $date })
email-host-sync-failure-heading = Sua agenda não foi atualizada
email-host-sync-failure-intro = Este agendamento mudou de horário, mas o calrs não conseguiu atualizar o evento no seu Google Agenda. O convidado tem o novo horário; sua agenda ainda mostra o antigo.
email-host-sync-failure-action = Abra o evento no Google Agenda e mova-o para o horário acima. Mova o evento existente em vez de recriá-lo, senão o link do Google Meet que o convidado já tem deixará de funcionar.
email-writeback-failure-subject = Ação necessária: { $event } ({ $date }) não está na sua agenda
email-writeback-failure-heading = Falta uma reserva na sua agenda
email-writeback-failure-intro = O calrs não conseguiu adicionar esta reserva à sua agenda, mesmo após várias tentativas. A reserva está confirmada e o convidado recebeu o convite.
email-writeback-failure-action = Adicione você mesmo o evento à sua agenda para não perdê-lo e verifique a fonte de agenda no calrs. O calrs continua tentando por mais algumas horas; você não receberá este e-mail novamente para esta reserva.
email-detail-error = Erro:
email-source-failure-subject = Ação necessária: a fonte de agenda "{ $source }" não está sincronizando
email-source-failure-heading = Uma fonte de agenda parou de sincronizar
email-source-failure-intro = O calrs não consegue sincronizar esta fonte de agenda há mais de uma hora. Suas páginas de reserva continuam oferecendo horários, mas eles se baseiam na última sincronização bem-sucedida, então eventos adicionados ou movidos desde então não são considerados.
email-source-failure-action = Verifique a fonte na página Fontes de agenda: a causa costuma ser uma senha expirada ou um acesso revogado. Você só terá notícias desta fonte de novo se ela se recuperar e falhar outra vez.
email-detail-source = Fonte de agenda:
email-detail-failing-since = Falhando desde:
email-host-reminder-subject = Lembrete: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Próximo agendamento
email-host-reminder-message = Lembrete: você tem em breve um agendamento com { $guest }.
email-host-cancel-subject = Cancelado: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = Você cancelou este agendamento.
email-host-cancel-message-by-guest = { $guest } cancelou o agendamento.
email-host-approval-subject = Ação necessária: { $event }, { $guest } ({ $date })
email-host-approval-heading = Ação necessária
email-host-approval-message = { $guest } quer agendar um horário com você.
email-host-approval-reminder-subject = Lembrete: { $guest } está aguardando sua resposta ({ $event }, { $date })
email-host-approval-reminder-heading = Lembrete: ação necessária
email-host-approval-reminder-message = { $guest } ainda está aguardando sua resposta. Se você não responder, o pedido será recusado automaticamente em { $deadline }.
email-host-approval-footer = Você também pode gerenciar isso pelo seu painel.
email-host-expired-subject = Expirado: { $event } com { $guest } ({ $date })
email-host-expired-heading = Pedido de agendamento expirado
email-host-expired-message = Ninguém respondeu ao pedido de { $guest } dentro do prazo, então ele foi recusado automaticamente e o convidado foi orientado a escolher outro horário.
email-host-expired-footer = Você pode mudar quanto tempo os pedidos aguardam nas configurações do tipo de evento.
email-host-reschedule-request-subject = Pedido de reagendamento: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } quer reagendar o agendamento.
email-watcher-claim-subject = Disponível para assumir: { $event }, { $guest } ({ $date })
email-watcher-claim-message = Há um novo agendamento disponível para assumir. Clique abaixo para participar como convidado.
email-watcher-claim-link = Assumir este agendamento: { $url }
email-watcher-claim-footer = Você também pode assumi-lo pelo seu painel.
email-claim-confirmed-subject = Agendamento assumido: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = Você será adicionado como participante desta reunião.
email-attendee-greeting = Olá,
email-attendee-message = Você foi adicionado como participante de um agendamento.
email-attendee-rescheduled-message = Um agendamento do qual você participa foi remarcado para um novo horário.
email-attendee-cancelled-message = Um agendamento do qual você participa foi cancelado.
email-attendee-cancelled-subject = Cancelado: { $event }
email-original-booking-cancelled = Seu agendamento original também foi cancelado.
email-pick-new-time-subject = Reagendamento: { $event }, escolha um novo horário
email-pick-new-time-message = { $host } precisa reagendar o seu agendamento. Escolha um novo horário, por favor.
email-pick-new-time-link = Escolher um novo horário: { $url }
email-rescheduled-message = Seu agendamento foi reagendado por { $host }.
email-reschedule-approved-message = { $host } confirmou o novo horário do seu agendamento.
email-rescheduled-ics-attached-plain = Um convite de calendário atualizado está anexado.
email-rescheduled-ics-attached-html = Um convite de calendário atualizado está anexado a este e-mail.
email-need-to-reschedule = Precisa reagendar? { $url }
email-invite-subject = { $host } convidou você para agendar: { $event }
email-invite-message = { $host } convidou você para agendar: { $event }
email-invite-link = Clique no link abaixo para escolher um horário:
email-invite-action = Escolher um horário
email-cancel-reason-calendar-deleted = O organizador excluiu o evento da agenda.

# Embed snippet generator (templates/embed.html)
embed-page-title = Incorporar — { $title }
embed-heading = Incorporar: { $title }
embed-subtitle = Gere um trecho de código para incorporar este tipo de evento no seu próprio site.
embed-warn-internal = Atenção: este tipo de evento é <strong>interno</strong>. Os visitantes do site incorporado precisarão de um link de convite válido para agendar — o trecho gerado não inclui um. Considere mudar a visibilidade para pública para incorporar diretamente.
embed-warn-private = Atenção: este tipo de evento é <strong>privado</strong>. Os visitantes do site incorporado precisarão de um link de convite válido para agendar — o trecho gerado não inclui um. Considere mudar a visibilidade para pública para incorporar diretamente.
embed-warn-private-team = Atenção: esta equipe é <strong>privada</strong>. Os visitantes do site incorporado não conseguem agendar sem o link de convite da equipe — o trecho gerado não inclui um. Considere tornar a equipe pública para incorporar diretamente.
embed-need-username = Você precisa definir um <strong>nome de usuário</strong> antes de incorporar este tipo de evento — o link de incorporação é { $path }. { $link } e depois volte aqui.
embed-need-username-link = Defina um nome de usuário nas configurações
embed-username-placeholder = usuario
embed-tab-inline = Em linha
embed-tab-floating = Botão flutuante
embed-tab-element = Clique em elemento
embed-layout = Layout
embed-theme = Tema
embed-theme-auto = Automático (segue o visitante)
embed-brand-color = Cor da marca
embed-use-org-color = Usar a cor da organização
embed-fix-time-format = Formato de hora fixo (oculta o seletor 12h/24h)
embed-fixed-tz = Mostrar as horas no fuso horário do evento (oculta o seletor de fuso horário)
embed-fixed-tz-hint = Ideal para compromissos presenciais. Os visitantes veem a hora local do evento, com o fuso horário indicado.
embed-button-text = Texto do botão
embed-button-default = Agendar uma reunião
embed-button-position = Posição do botão
embed-pos-bottom-right = Inferior direito
embed-pos-bottom-left = Inferior esquerdo
embed-pos-top-right = Superior direito
embed-pos-top-left = Superior esquerdo
embed-button-colors = Cores do botão
embed-button-fg-placeholder = texto
embed-button-colors-hint = Fundo / texto
embed-show-icon = Mostrar ícone de calendário
embed-element-help = Insira o trecho uma única vez no seu site e depois adicione os atributos data indicados a qualquer elemento clicável (botão, link, div) que deve abrir a janela de agendamento.
embed-snippet = Trecho de código
embed-loading = Carregando…
embed-preview = Pré-visualização ao vivo
embed-preview-back = voltar à pré-visualização
embed-preview-floating-hint = Clique no botão para simular a janela de agendamento
embed-preview-element-hint = Gatilhos de demonstração — no seu site, adicione os atributos data do trecho a qualquer elemento. Clique em um deles para testar a janela:
embed-preview-text-link = ou clique neste link de texto
embed-snippet-attr-comment = Adicione estes atributos a qualquer elemento clicável da sua página:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date } às { $start } – { $end }
base-impersonating = Você está personificando { $name }
slots-rescheduling-banner = Reagendando: { $title } (atualmente { $date } às { $time })
slots-invite-required-title = O agendamento exige um link de convite
team-settings-slug-url = Usado na URL da equipe: { $url }
team-event-type-no-teams = Ainda não há equipes.
team-event-type-not-team-admin = Você não é administrador de nenhuma equipe.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = A integração com o Google Agenda não está configurada. Peça ao seu administrador para configurar as credenciais OAuth2 do Google no painel de administração.
google-error-no-base-url = A URL base pública não está configurada. Defina-a pela variável de ambiente CALRS_BASE_URL ou no painel de administração, em Configurações do sistema, antes de usar os fluxos OAuth2.
google-error-authorization = A autorização do Google falhou: { $error }
google-error-token-exchange = A troca de token falhou: { $error }
google-error-account-email = Não foi possível obter o e-mail da conta Google: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = URL do feed inválida: { $error }
admin-resource-feed-check-failed = A verificação do feed falhou: { $error }
admin-resource-caldav-invalid = URL CalDAV inválida: { $error }
admin-resource-credentials-failed = Não foi possível salvar as credenciais: { $error }
admin-resource-added = Recurso "{ $name }" adicionado. Eventos em cache: { $count }.
admin-resource-updated = Recurso atualizado. Eventos em cache: { $count }.
admin-resource-deleted = Recurso excluído.
admin-resource-not-found = Recurso não encontrado.
admin-resource-synced = Feed sincronizado. Eventos em cache: { $count }.
admin-resource-sync-error = A sincronização falhou: { $error }
admin-resource-no-caldav-url = Nenhuma URL CalDAV configurada, e não foi possível deduzir uma a partir da URL do feed.
admin-resource-no-write-credentials = Nenhuma credencial de escrita disponível (sem conta de serviço, e nenhum membro que autorizou tem uma fonte de calendário correspondente).
admin-resource-write-passed = Teste de escrita bem-sucedido com { $user } (criado: { $created }, limpo: { $cleaned }).
admin-resource-write-verified = verificado
admin-resource-write-unverified = não verificado
admin-resource-write-check-calendar = verifique o calendário do recurso
admin-resource-write-failed = O teste de escrita falhou. Último erro: { $error }
admin-base-url-invalid = A URL base deve ser uma URL http(s) absoluta, por ex. https://cal.example.com
admin-company-link-invalid = O link da empresa deve começar com http:// ou https://
admin-smtp-host-required = O host SMTP é obrigatório.
admin-smtp-from-invalid = Informe um endereço de e-mail de remetente válido.
admin-smtp-port-invalid = A porta SMTP deve ser um número entre 1 e 65535.
admin-smtp-tls-invalid = O modo TLS deve ser "starttls", "tls" ou "none".
admin-smtp-password-required = É necessária uma senha ao configurar o SMTP pela primeira vez.
admin-sms-switch-needs-secret = Para trocar de gateway SMS, é preciso informar a credencial desse gateway.
admin-sms-settings-invalid = Configurações de SMS: { $error }.
admin-sms-sender-format = Um remetente SMS numérico deve estar no formato internacional, por ex. +5511912345678.
admin-sms-not-configured = O SMS não está configurado.
admin-sms-load-failed = Não foi possível carregar a configuração de SMS.
admin-sms-check-accepted = Credenciais aceitas pelo gateway.
admin-sms-bad-number = Esse número de telefone não é utilizável.
admin-sms-test-body = Mensagem de teste do calrs. Seu gateway SMS funciona.
admin-sms-test-accepted = Mensagem de teste aceita pelo gateway.
admin-sms-test-over-cap = O limite diário de SMS foi atingido, então a mensagem de teste não foi enviada. Mensagens de teste contam para o limite diário como qualquer outra.
admin-sms-test-ledger-failed = Não foi possível registrar o uso de SMS, então a mensagem de teste não foi enviada.

## Local multi-factor authentication

mfa-title = Autenticação de dois fatores
mfa-invalid = A verificação falhou. Confira sua senha ou código. Cada código só pode ser usado uma vez; espere um novo se necessário. Após muitas tentativas, espere 15 minutos. Se a configuração expirou, comece novamente.
mfa-restart = Voltar ao login
mfa-manage = Gerenciar autenticação de dois fatores
mfa-recovery-help = Guarde estes códigos de recuperação em um lugar seguro. Eles são exibidos apenas uma vez. Cada código substitui um código do aplicativo para um único uso. Os novos códigos substituem todos os anteriores.
mfa-continue = Continuar para o painel
mfa-continue-consent = Continuar para a página de aprovação
mfa-enabled = A autenticação de dois fatores está ativada.
mfa-disabled = A autenticação de dois fatores está desativada.
mfa-required-help = Seu administrador exige autenticação de dois fatores para contas locais. Você não pode desativá-la.
mfa-code = Código do aplicativo ou código de recuperação
mfa-regenerate = Gerar novos códigos de recuperação
mfa-disable = Desativar autenticação de dois fatores
mfa-enable = Configurar autenticação de dois fatores
mfa-changes-help = As alterações exigem sua senha. Desativar a autenticação ou substituir os códigos também exige um código e encerra suas outras sessões.
mfa-back = Voltar às configurações
mfa-setup-help = Escaneie este QR code com seu aplicativo de autenticação ou digite a chave abaixo. Digite um código de seis dígitos para concluir. A configuração expira após 10 minutos.
mfa-qr-alt = QR code de configuração do aplicativo
mfa-login-help = Digite um código do seu aplicativo de autenticação ou um dos seus códigos de recuperação. Este login expira após 10 minutos.
mfa-totp-code = Código de seis dígitos do aplicativo
mfa-verify = Verificar
mfa-policy-help = Esta política se aplica a contas locais. O SSO usa a MFA do provedor de identidade. Administradores locais precisam configurar MFA antes de alterar esta política. Exigir MFA encerra as sessões locais sem verificação MFA e exige a configuração no próximo login.
mfa-policy = Política de MFA para contas locais
mfa-optional = Opcional
mfa-required = Obrigatória
mfa-save-policy = Salvar política de MFA

# First day of the week (#330)
week-start-label = Primeiro dia da semana
week-start-inherit-site = Usar padrão do site
week-start-inherit-owner = Usar padrão do proprietário

## Booking directory and personal favorites

directory-title = Diretório de reuniões
directory-help = Encontre o link de reunião de um colega ou equipe. Adicione aos favoritos as reuniões que você compartilha com frequência para vê-las no seu painel.
directory-search = Buscar por pessoa, equipe ou título da reunião
directory-find = Buscar
directory-favorites-only = Somente favoritos
directory-favorites = Reuniões favoritas
directory-browse = Explorar diretório
directory-generate = Gerar link de convite
directory-invite-help = Convite de uso único, válido por 7 dias.
directory-add = Adicionar { $title } aos favoritos
directory-remove = Remover { $title } dos favoritos
directory-added = Adicionado aos favoritos.
directory-removed = Removido dos favoritos.
directory-error = Não foi possível concluir esta ação. Atualize a página e tente novamente.
directory-manual-copy = Copie este link manualmente:
directory-empty = Nenhuma reunião encontrada. Tente outra busca.
directory-favorites-empty = Nenhum favorito encontrado. Adicione reuniões aos favoritos no diretório para vê-las aqui.
directory-with-hosts = Com { $names }

microsoft-calendar-title = Calendário Microsoft 365 / Outlook.com
microsoft-calendar-help = Conecte seu calendário Microsoft com consentimento delegado. Sua conta Microsoft pode ser diferente da conta de acesso ao calrs. Para Exchange local, use EWS abaixo.
microsoft-calendar-connect = Conectar calendário Microsoft
microsoft-calendar-unconfigured = Um administrador precisa configurar primeiro o aplicativo Microsoft.
microsoft-admin-help = Registre um aplicativo Web com este URI de redirecionamento exato. Solicite permissões delegadas Calendars.ReadWrite, User.Read e offline_access, não permissões de aplicativo. Cada usuário conecta sua própria conta. Não são necessários fluxos implícitos ou de cliente público.
microsoft-tenant-label = Locatário Microsoft
microsoft-tenant-help = common permite deliberadamente contas corporativas, escolares e pessoais se o registro do aplicativo aceitar ambas as categorias. Use organizations para contas corporativas/escolares, consumers para pessoais, ou um UUID de locatário / domínio verificado para restringir o acesso.
microsoft-admin-save = Salvar configurações Microsoft
microsoft-error-impersonation = Você não pode conectar o calendário Microsoft enquanto estiver usando a identidade de outro usuário.
microsoft-error-start = Não foi possível iniciar a autorização Microsoft. Confira a configuração do aplicativo, a URL pública HTTPS e se esta fonte pertence à sua conta.
microsoft-error-state = O estado de autorização Microsoft é inválido, expirou, já foi usado ou sua sessão mudou. Inicie a conexão novamente.
microsoft-error-consent = A autorização Microsoft não foi concluída. Comece novamente e permita leitura e gravação do calendário, acesso ao perfil e acesso offline.
microsoft-error-connect = Não foi possível conectar o calendário Microsoft. Confira as configurações e permissões. Para reconectar, escolha a conta Microsoft original; para usar outra conta, adicione uma nova fonte.
microsoft-error-sync = A conta Microsoft está conectada, mas a sincronização falhou. Confira se a conta tem um calendário Exchange Online ou Outlook.com. Volte às fontes de calendário para tentar sincronizar ou conectar novamente.
microsoft-error-selection = A conta Microsoft está conectada, mas não foi possível carregar a seleção do calendário. Volte às fontes de calendário.
microsoft-error-settings = As configurações Microsoft não foram salvas. Confira o UUID do cliente, o locatário e o acesso ao banco de dados. Um segredo em branco mantém o segredo existente.
microsoft-error-heading = Calendário Microsoft não conectado
microsoft-error-settings-heading = Configurações Microsoft não salvas
microsoft-error-back-admin = Voltar ao painel de administração
source-test-microsoft-ok = Conexão com o calendário Microsoft OK.
source-test-microsoft-failed = Falha na conexão com o calendário Microsoft. Verifique o acesso ao calendário ou reconecte.
source-test-microsoft-credentials = Não foi possível carregar as credenciais do calendário Microsoft. Reconecte sua conta.
microsoft-callback-needs-https = Defina como URL base pública uma origem HTTPS, sem caminho, para ver a URL de retorno a registrar.
source-form-backend-ews = Microsoft Exchange local (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Gerenciada pelo admin
sources-admin-managed-title = Provisionada pelo administrador
sources-locked-notice = Seu administrador gerencia o Exchange de forma centralizada. Adicionar outras fontes de calendário está desativado.
sources-locked-by-admin = O administrador desativou a adição de fontes de calendário pessoais. Seu calendário do Exchange é gerenciado de forma centralizada.
sources-managed-no-edit = Esta fonte de calendário foi provisionada pelo administrador e não pode ser editada.
sources-managed-no-remove = Esta fonte de calendário foi provisionada pelo administrador e não pode ser removida.
sources-managed-global-disabled = Esta fonte é gerenciada pelo administrador, mas o Exchange global está desativado.
admin-ews-title = Exchange (EWS): personificação global
admin-ews-help = Configure um único endpoint do Exchange Web Services e uma conta de serviço com a função RBAC <code>ApplicationImpersonation</code>. O calendário de cada usuário é então lido por personificação, sem que ele informe credenciais. PowerShell no Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@seudominio</code>.
admin-ews-endpoint = Endpoint
admin-ews-managed-count = Fontes gerenciadas:
admin-ews-enable = Ativar o Exchange global por personificação
admin-ews-url = URL do endpoint EWS
admin-ews-username = Usuário da conta de serviço
admin-ews-password = Senha da conta de serviço
admin-ews-password-keep = (deixe vazio para manter a atual)
admin-ews-password-unchanged = (inalterada)
admin-ews-password-placeholder = senha da conta de serviço
admin-ews-domain = Domínio das caixas
admin-ews-optional = (opcional)
admin-ews-domain-help = Preencha os dois quando os endereços que o calrs conhece (UPN do AD, e-mail do OIDC) estiverem em outro domínio que as caixas do Exchange. Só é reescrito um endereço exatamente no domínio dos usuários, mantendo a parte local: <code>alice@example.local</code> → <code>alice@example.com</code>. Endereços de qualquer outro domínio são usados como estão. Deixe os dois vazios para personificar o endereço do calrs de cada usuário como está.
admin-ews-auto = Provisionar para todos os usuários (existentes + futuros)
admin-ews-auto-help = Quando marcada, cada usuário ativo com endereço confiável recebe uma fonte do Exchange gerenciada: contas criadas com calrs user create, contas SSO cujo e-mail o provedor de identidade verificou e endereços confirmados abaixo. Salvar executa o processo imediatamente.
admin-ews-lock = Impedir que usuários comuns adicionem suas próprias fontes de calendário
admin-ews-lock-help = Administradores não são afetados. As fontes já adicionadas pelos usuários permanecem até você excluí-las.
admin-ews-disable-note = Enquanto o recurso está desativado, as fontes gerenciadas são mantidas, mas não são sincronizadas, e nenhuma reserva é gravada nelas. Reativá-lo as retoma.
admin-ews-remove = Remover as fontes gerenciadas e apagar a senha da conta de serviço
admin-ews-remove-confirm = Excluir todas as fontes Exchange gerenciadas, com os calendários e horários ocupados que o calrs guardou delas, e a senha salva da conta de serviço? O Exchange global é desativado. As reservas já gravadas nas caixas de correio permanecem lá.
admin-ews-notice-removed = Fontes gerenciadas removidas: { $count }. A senha da conta de serviço foi apagada e o Exchange global está desativado. As reservas já gravadas nas caixas de correio permanecem lá.
admin-ews-notice-https-required = O endpoint EWS deve usar https://: a senha da conta de serviço é enviada em cada solicitação. Nada foi salvo.
admin-ews-notice-password-cleared = Configurações salvas. O endpoint ou a conta de serviço mudou, então a senha salva foi apagada: ela precisa ser informada novamente para o Exchange global funcionar.
admin-ews-notice-source-removed = Fonte gerenciada removida, com seus calendários e horários ocupados em cache.
admin-ews-row-remove = Remover
admin-ews-row-remove-confirm = Remover a fonte Exchange gerenciada de { $email }, com seus calendários e horários ocupados em cache? O provisionamento automático a recria no próximo salvamento, confirmação ou login SSO; suspender a conta impede isso.
admin-ews-trust-no-mailbox = nenhuma (o endereço não corresponde a nenhuma caixa de correio)
admin-ews-notice-selections-reset = A caixa de correio lida por algumas fontes gerenciadas mudou, então seus calendários são redescobertos. Tipos de evento cuja seleção de calendários foi redefinida: { $count } (listados no log do servidor).
admin-ews-notice-reconfirm = A substituição de domínio agora associa alguns endereços confirmados a outra caixa de correio. Endereços a confirmar novamente: { $count } (veja a lista abaixo).
admin-ews-row-taken-over = Assumida de { $user } em { $when }
admin-ews-notice-trust-changed = Nada foi confirmado: o endereço desta conta, ou a caixa de correio que ele abre, mudou desde que a página foi exibida. Revise a lista novamente.
sources-managed-user-untrusted = Esta fonte é gerenciada pelo administrador, mas o endereço da conta ainda não foi confirmado, então ela não é sincronizada.
sources-managed-user-suspended = Esta fonte é gerenciada pelo administrador, mas a conta está desativada, então ela não é sincronizada.
admin-ews-save = Salvar configurações do EWS
admin-ews-save-provision = Salvar e provisionar agora todos os usuários
admin-ews-status-title = Status de sincronização por usuário
admin-ews-status-summary = { $ok } de { $total } caixas gerenciadas estão sincronizando. Um usuário sem caixa do Exchange (por ex. uma conta de admin local) sempre mostrará um erro. Isso é esperado.
admin-ews-col-user = Usuário
admin-ews-col-mailbox = Caixa de correio
admin-ews-col-last-sync = Última sincronização
admin-ews-col-status = Status
admin-ews-row-disabled = desativada
admin-ews-row-synced = Sincronizada
admin-ews-row-never = Nunca sincronizada
admin-ews-row-no-mailbox = Sem caixa do Exchange
admin-ews-notice-saved = Configurações do Exchange salvas.
admin-ews-notice-provisioned = Configurações do Exchange salvas. Fontes gerenciadas criadas: { $count }.
admin-ews-notice-invalid-url = A URL do endpoint EWS não é válida (somente http(s), sem endereço privado fora da lista permitida). Nada foi salvo.
admin-ews-notice-incomplete = Para ativar o Exchange global, preencha a URL do endpoint, a conta de serviço e a senha. Nada foi salvo.
admin-ews-notice-provision-failed = Configurações salvas, mas o provisionamento das fontes gerenciadas falhou. Veja o log do servidor.
admin-ews-registration-warning = O cadastro aberto está ativado. Contas criadas assim nunca recebem uma fonte do Exchange gerenciada, nem com "provisionar agora todos os usuários": nada prova que o endereço é delas. Para dar uma caixa a uma delas, confirme o endereço abaixo, ou execute calrs user trust-email, quando souber que pertence a essa pessoa.
admin-ews-from-domain = Domínio dos usuários
admin-ews-notice-override-domains = A substituição de domínio precisa dos dois domínios, cada um um domínio simples como example.com: aquele com que seus usuários entram e o das caixas deles. Nada foi salvo.
admin-ews-notice-trusted = Endereço confirmado. Enquanto o Exchange global estiver ativo, a fonte gerenciada do usuário é criada agora: veja a tabela de status.
admin-ews-row-suspended = Conta desativada: não sincroniza
admin-ews-row-untrusted = Endereço não confirmado: não sincroniza
admin-ews-row-conflict = Não provisionada: a fonte de outro usuário já lê esta caixa
admin-ews-trust-title = Endereços a confirmar
admin-ews-trust-help = Estas contas ativas nos domínios permitidos têm um endereço que ninguém garantiu (cadastro aberto, ou criadas antes desta verificação), então não recebem nenhuma fonte do Exchange gerenciada. Confirme um endereço só quando souber que pertence a essa pessoa: ao confirmar, o calrs lê para ela o calendário dessa caixa.
admin-ews-trust-confirm = Confirmar
admin-ews-search = Buscar por usuário ou caixa de correio
admin-ews-no-match = Nenhuma caixa gerenciada ou endereço a confirmar corresponde a esta busca.
admin-ews-conflicts-more = Caixa de correio já usada por outro usuário: mostrando { $shown } de { $total }.
admin-ews-http-warning = O endpoint usa http://: a palavra-passe da conta de serviço é enviada sem cifragem. Prefira https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Ausências
time-off-page-title = Ausências
time-off-heading = Ausências
time-off-subtitle = Períodos em que você não aceita agendamentos. Todos os tipos de evento que você oferece seguem esses períodos, pessoais e de equipe. Os convidados só veem que esses horários não estão disponíveis.
time-off-upcoming = Programadas
time-off-empty = Nenhuma ausência programada.
time-off-kept-notice = Os agendamentos já feitos dentro de um período são mantidos: adicionar uma ausência não cancela nada. Cancele ou reagende esses agendamentos em Agendamentos, se precisar.
time-off-pending-notice = Solicitações aguardando sua aprovação dentro de um período não podem mais ser aprovadas: recuse-as ou exclua a ausência antes.
time-off-in-progress = Em andamento
time-off-entered-in = Informada em { $timezone }
time-off-delete = Excluir
time-off-delete-confirm = Excluir esta ausência? Os horários dela voltam a poder ser agendados.
time-off-add-heading = Adicionar ausência
time-off-from = De
time-off-to = Até
time-off-time-optional = Hora (opcional)
time-off-times-help = Deixe os horários em branco para bloquear dias inteiros, incluindo as duas datas. Os horários estão no seu fuso horário, { $timezone }.
time-off-label = Nota (opcional)
time-off-label-help = Só você a vê, aqui e em Diagnóstico. Convidados e colegas de equipe nunca a veem.
time-off-team-admins-notice = Os administradores das suas equipes e os da instância veem as datas e horários das suas ausências, nunca a nota.
time-off-add-submit = Adicionar ausência
time-off-added = Ausência adicionada.
time-off-deleted = Ausência excluída.
time-off-range = De { $start } a { $end }
time-off-at = { $date } às { $time }
time-off-same-day = { $date }, das { $start } às { $end }
time-off-from-time = { $date }, a partir das { $time }
time-off-until-time = { $date }, até as { $time }
time-off-impersonating = Você está vendo esta página como { $name }. Aqui as ausências são somente leitura para você e as notas ficam ocultas.
time-off-error-date = Informe as datas como AAAA-MM-DD e os horários como HH:MM.
time-off-error-order = O fim precisa ser depois do início.
time-off-error-too-long = Um período pode durar no máximo um ano.
time-off-error-past = Este período já terminou.
time-off-error-label = A nota pode ter no máximo 200 caracteres.
time-off-error-too-many = Você já tem 100 períodos programados. Exclua alguns antes de adicionar outros.
time-off-hint = Para bloquear datas em todos os tipos de evento de uma vez, use { $link }.
troubleshoot-label-time-off = Ausência
troubleshoot-legend-time-off = Ausência

directory-all-favorites = Todos os favoritos
pager-label = Páginas
pager-range = { $from } a { $to } de { $total }
pager-previous = Anterior
pager-next = Próxima
admin-users-search = Buscar
admin-figures-cached = Números de agendamentos calculados há { $seconds } s.

# OAuth connection consent (templates/auth/consent.html)
oauth-title = Conectar um aplicativo
oauth-intro = Permitir que este aplicativo acesse o calrs como { $email }? O nome é fornecido pelo desenvolvedor. Confira o endereço de retorno antes de aprovar.
oauth-events = Consultar os tipos de evento aos quais você tem acesso
oauth-blocks = Consultar seus horários ocupados
oauth-invites = Criar links de convite com suas permissões
oauth-allow = Permitir acesso
oauth-deny = Negar

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = Aplicativos conectados
apps-heading = Aplicativos conectados
apps-subtitle = Aplicativos que você autorizou a agir em seu nome, como assistentes de IA conectados por MCP. Revogar um corta o acesso dele na hora.
apps-approved = Aprovado em { $date }
apps-last-used = Último uso em { $date }
apps-never-used = Ainda não usado
apps-revoke = Revogar
apps-revoke-confirm = Revogar o acesso de { $name }? O aplicativo precisará ser aprovado de novo para se reconectar.
apps-revoked = Acesso revogado.
apps-empty = Nenhum aplicativo conectado. Um cliente MCP pede sua aprovação na primeira vez que se conecta.
oauth-slots = Ler os horários reserváveis dos tipos de evento que você gerencia
oauth-bookings-read = Ler as reservas que você recebe como anfitrião, com os dados dos convidados
oauth-bookings-write = Reservar, cancelar e reagendar nos tipos de evento que você gerencia, enviando e-mails aos convidados
oauth-api-closed = Este aplicativo pede para usar a API REST, que nesta instância só administradores podem usar. Ele não pode ser aprovado.
api-tokens-page-title = Tokens de API
api-tokens-heading = Tokens de API
api-tokens-subtitle = Tokens que seus próprios scripts usam para chamar a API REST do calrs em seu nome. Um token funciona até expirar ou até você revogá-lo.
api-tokens-not-allowed = Nesta instância, apenas administradores podem criar tokens de API.
api-tokens-new = Novo token
api-tokens-name = Nome
api-tokens-name-hint = Para que serve, por exemplo Sincronização CRM
api-tokens-scopes = Permissões
api-tokens-expiry = Expira
api-tokens-expiry-7 = Em 7 dias
api-tokens-expiry-30 = Em 30 dias
api-tokens-expiry-90 = Em 90 dias
api-tokens-expiry-365 = Em um ano
api-tokens-expiry-never = Nunca
api-tokens-create = Criar token
api-tokens-created = Copie este token agora: ele é mostrado apenas uma vez.
api-tokens-created-on = Criado em { $date }
api-tokens-expires-on = Expira em { $date }
api-tokens-never-expires = Nunca expira
api-tokens-revoke-confirm = Revogar { $name }? Os scripts que o usam param de funcionar na hora.
api-tokens-revoked = Token revogado.
api-tokens-empty = Nenhum token de API ainda.
api-tokens-error-name = Dê ao token um nome com no máximo 100 caracteres.
api-tokens-error-scope = Escolha pelo menos uma permissão.
api-tokens-error-limit = Você já tem 20 tokens. Revogue um primeiro.
api-tokens-docs = Como usar um token está descrito no capítulo API REST da documentação do calrs.
api-docs-title = Referência da API
api-docs-subtitle = Todos os endpoints da API REST do calrs, descritos pela própria instância.
api-docs-closed = Nesta instância, apenas administradores podem usar a API REST.
api-docs-try = Para testar uma requisição, escolha Authorize e cole um token de acesso pessoal. Esta página nunca envia sua sessão para a API.
api-docs-tokens = Tokens de API
api-docs-spec = Documento OpenAPI (JSON)
api-docs-guide = Guia da API REST
api-docs-noscript = A referência interativa precisa de JavaScript. O documento OpenAPI descreve a mesma API.
admin-api-tokens = Tokens de API
admin-api-tokens-allow-all = Permitir que todos os usuários usem a API REST
admin-api-tokens-allow-all-help = Desativado por padrão: apenas administradores podem criar tokens de acesso pessoal ou conectar aplicativos à API REST por OAuth, já que ambos leem dados dos convidados. Desativar suspende os tokens e os aplicativos de API de outros usuários até ser reativado. Clientes MCP não são afetados.
admin-revoke-apps = Revogar aplicativos conectados ({ $count })

# Write destination per event type (#47)
etf-write-destination = Gravar os agendamentos confirmados em
etf-write-destination-default = Padrão (configuração da fonte)
etf-write-destination-help = Somente para este tipo de evento. Por padrão, eles são gravados na agenda de gravação de cada uma das suas fontes. Em um tipo de evento de equipe, vale apenas para os agendamentos que você conduz.
etf-write-destination-team = Cada membro escolhe onde são gravados os agendamentos que conduz, em { $link }.
sources-destinations-heading = Agendamentos por tipo de evento
sources-destinations-help = Escolha a agenda em que os agendamentos confirmados de cada tipo de evento são gravados. Em um tipo de evento de equipe, vale para os agendamentos que você conduz; os outros membros escolhem a deles. Os agendamentos já gravados mudam na próxima gravação: uma remarcação, uma aprovação, uma nova tentativa ou uma reivindicação.
sources-destinations-saved = Salvo. Os novos agendamentos vão para as agendas escolhidas aqui.
write-destination-not-yours = Nada foi salvo: escolha uma das suas próprias agendas, para um tipo de evento que você conduz.
write-destination-unavailable = { $name } (indisponível)
write-destination-refused = Esta agenda recusou o último agendamento ({ $error }), que foi gravado conforme a configuração da fonte. O próximo agendamento tentará de novo.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Webhooks
webhooks-back = Voltar aos tipos de evento
webhooks-subtitle = O calrs envia uma mensagem JSON assinada para estes endereços quando uma reserva é feita, solicitada, aprovada, recusada, expira, é cancelada ou remarcada.
webhooks-not-allowed = Nesta instância, os webhooks são restritos aos administradores.
webhooks-endpoints = Destinos
webhooks-empty = Nenhum webhook ainda. Adicione um abaixo para o calrs avisar outro sistema sobre suas reservas.
webhooks-scope = Enviar eventos de
webhooks-scope-personal = Todos os meus tipos de evento pessoais
webhooks-scope-event-type = Tipo de evento: { $title }
webhooks-scope-team-event-type = Tipo de evento: { $title } ({ $team })
webhooks-added-by = Adicionado por { $name }
webhooks-state-off = Desativado
webhooks-never-sent = Nada enviado ainda
webhooks-state-ok = Último envio bem-sucedido
webhooks-state-failing = Último envio com falha
webhooks-queued =
    { $count ->
        [one] 1 envio aguardando nova tentativa
       *[other] { $count } envios aguardando nova tentativa
    }
webhooks-gave-up =
    { $count ->
        [one] 1 envio abandonado após todas as tentativas
       *[other] { $count } envios abandonados após todas as tentativas
    }
webhooks-send-test = Enviar teste
webhooks-enable = Ativar
webhooks-disable = Desativar
webhooks-delete = Remover
webhooks-delete-confirm = Remover este webhook? Os envios ainda pendentes são descartados.
webhooks-edit = Editar
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Segredo de assinatura
webhooks-secret-hint = (pelo menos { $min } caracteres, assina cada requisição, nunca é mostrado de novo)
webhooks-save = Salvar
webhooks-add = Adicionar um webhook
webhooks-add-submit = Adicionar webhook
webhooks-privacy-note = Cada mensagem contém o nome, o e-mail, o telefone e as observações do convidado. Envie apenas para um sistema ao qual você confia esses dados.
webhooks-notice-created = Webhook adicionado. Use "Enviar teste" para verificar se ele chega.
webhooks-notice-updated = Webhook salvo.
webhooks-notice-deleted = Webhook removido.
webhooks-notice-enabled = Webhook ativado.
webhooks-notice-disabled = Webhook desativado. Os envios ainda pendentes foram descartados.
webhooks-notice-test-ok = Teste entregue: o destino respondeu com um status 2xx.
webhooks-error-url = Informe uma URL completa, como https://hooks.example.com/calrs.
webhooks-error-https = A URL deve começar com https://. O http simples só funciona para um host da lista de hosts privados permitidos.
webhooks-error-credentials = Retire o usuário e a senha da URL: o segredo de assinatura autentica o calrs.
webhooks-error-secret = O segredo de assinatura deve ter de 16 a 256 caracteres.
webhooks-error-scope = Você não pode adicionar um webhook a esse tipo de evento.
webhooks-error-limit = Este escopo já tem o máximo de 10 webhooks.
webhooks-error-test = O teste não foi entregue. O motivo aparece junto ao webhook.
admin-webhooks = Webhooks de reservas
admin-webhooks-help =
    { $count ->
        [one] 1 webhook está configurado nesta instância.
       *[other] { $count } webhooks estão configurados nesta instância.
    }
admin-webhooks-allow-all = Permitir que qualquer usuário adicione webhooks
admin-webhooks-allow-all-help = Desativado por padrão: um webhook envia nomes, e-mails e telefones de convidados para um endereço escolhido pelo usuário, então só administradores podem adicionar um. Desativar isto interrompe os webhooks adicionados por outros usuários.
admin-webhooks-manage = Gerenciar seus webhooks
webhooks-events = Eventos
webhooks-events-all = Todos os eventos
webhooks-event-created = Reservada (confirmada)
webhooks-event-requested = Solicitada (aguardando aprovação)
webhooks-event-confirmed = Aprovada
webhooks-event-declined = Recusada
webhooks-event-expired = Expirada sem resposta
webhooks-event-cancelled = Cancelada
webhooks-event-rescheduled = Remarcada
webhooks-error-events = Escolha pelo menos um evento.
webhooks-error-test-limit = Testes demais em pouco tempo. Aguarde alguns minutos e tente de novo.
webhooks-added-by-former = Adicionado por um ex-membro
webhooks-signature-help = Cada requisição é assinada: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> é um HMAC-SHA256 do corpo bruto, com o segredo de assinatura como chave. O conteúdo e as verificações do receptor estão descritos na página Webhooks da documentação do calrs.
webhooks-state-suspended = Suspenso: quem o adicionou não pode mais gerenciar este tipo de evento. Assuma-o para retomá-lo.
webhooks-adopt = Assumir
webhooks-notice-adopted = Webhook assumido e retomado.
webhooks-event-claimed = Assumida por um observador
webhooks-error-address = Este endereço não pode ser usado: o calrs só envia para endereços públicos da Internet, a menos que o host esteja na lista de hosts privados permitidos.
webhooks-adopt-help = Assumi-lo o torna seu e o retoma. Confirme o endereço para o qual ele envia e defina um novo segredo de assinatura: quem o adicionou pode conhecer o anterior. Os envios ainda pendentes são descartados.
webhooks-error-not-suspended = Só é possível assumir um webhook suspenso.
webhooks-error-new-secret = A URL agora aponta para outro host: informe também um novo segredo de assinatura.
webhooks-url-masked-hint = (só quem o adicionou vê a URL completa: informe-a de novo para salvar)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Escolha uma opção
book-question-pick-one = Marque pelo menos uma caixa.
book-question-read-policy = Ler a política
book-question-new-tab = (abre em uma nova aba)
answer-yes = Sim
answer-no = Não
answer-agreed = Aceito
answer-not-agreed = Não aceito
answer-you-agreed = Você aceitou
answer-you-did-not-agree = Você não aceitou
answer-agreed-recorded-by = Aceito, registrado por { $name }
answer-recorded-for-you-by = Registrado em seu nome por { $name }
bookings-answers = Respostas
validate-notes-required = Por favor, adicione uma nota para o anfitrião.
validate-question-required = Por favor, responda a "{ $question }".
validate-question-too-long = A resposta a "{ $question }" é longa demais.
validate-question-unknown-option = A resposta a "{ $question }" não é uma das opções oferecidas.
validate-questions-invalid = Não foi possível ler as perguntas de agendamento. Recarregue a página e tente de novo.
validate-questions-too-many = Um tipo de evento pode fazer no máximo { $max } perguntas de agendamento.
validate-question-kind = Pergunta { $position }: esse tipo de pergunta não está disponível.
validate-question-kind-change = Pergunta { $position }: uma pergunta salva mantém o seu tipo. Remova-a e adicione uma nova.
validate-question-label-empty = Pergunta { $position }: a pergunta está vazia.
validate-question-label-too-long = Pergunta { $position }: a pergunta é longa demais (200 caracteres, 1000 para uma caixa de seleção).
validate-question-help-too-long = Pergunta { $position }: o texto de ajuda é longo demais (no máximo 500 caracteres).
validate-question-options-few = Pergunta { $position }: informe pelo menos duas opções.
validate-question-options-many = Pergunta { $position }: no máximo 30 opções.
validate-question-option-empty = Pergunta { $position }: uma opção está vazia.
validate-question-option-too-long = Pergunta { $position }: uma opção é longa demais (no máximo 200 caracteres).
validate-question-option-duplicate = Pergunta { $position }: duas opções têm o mesmo texto.
validate-question-link = Pergunta { $position }: o link da política precisa ser um endereço completo começando com https:// ou http://.
etf-section-booking-form = Formulário de agendamento
etf-booking-form-help = Os convidados sempre informam nome e e-mail. Adicione as perguntas de que este tipo de evento precisa: os convidados respondem ao agendar e as respostas chegam até você com o agendamento.
etf-notes-mode = Campo de notas
etf-notes-mode-off = Oculto
etf-notes-mode-optional = Opcional
etf-notes-mode-required = Obrigatório
etf-q-empty = Nenhuma pergunta ainda.
etf-q-add = Adicionar uma pergunta
etf-q-kind = Tipo
etf-q-kind-short-text = Texto curto
etf-q-kind-long-text = Texto longo
etf-q-kind-single-choice = Uma opção
etf-q-kind-multiple-choice = Várias opções
etf-q-kind-checkbox = Caixa de seleção
etf-q-label = Pergunta
etf-q-help = Texto de ajuda
etf-q-required = Obrigatória
etf-q-options = Opções
etf-q-option = Opção %1
etf-q-add-option = Adicionar uma opção
etf-q-remove-option = Remover esta opção
etf-q-consent = Esta caixa registra um consentimento (política de privacidade, gravação)
etf-q-link = Link da política
etf-q-link-help = Opcional. Aparece abaixo da caixa e abre em uma nova aba.
etf-q-in-calendar = Escrever a resposta no evento da agenda
etf-q-in-calendar-help = Desative para respostas sensíveis: quem pode ler a sua agenda as veria.
etf-q-not-in-calendar = Fora do evento da agenda
etf-q-consent-word = Consentimento
etf-q-edit = Editar
etf-q-done = Pronto
etf-q-move-up = Mover para cima
etf-q-move-down = Mover para baixo
etf-q-remove = Remover
etf-q-untitled = Pergunta sem título
etf-q-kind-locked = Uma pergunta salva mantém o seu tipo.
etf-q-limit = No máximo %1 perguntas.
etf-q-preview = Ver a página de agendamento
etf-q-key = Chave para webhooks: %1
etf-hint-questions-one = 1 pergunta
etf-hint-questions-other = %1 perguntas
etf-hint-no-questions = Nenhuma pergunta

# Language names, for the languages a host speaks (landing.rs).
language-name-en = inglês
language-name-fr = francês
language-name-de = alemão
language-name-es = espanhol
language-name-it = italiano
language-name-pt = português
language-name-nl = holandês
language-name-pl = polonês
language-name-et = estoniano
language-name-ar = árabe
language-name-zh = chinês
language-name-ja = japonês
language-name-ko = coreano
language-name-ru = russo
language-name-uk = ucraniano
language-name-sv = sueco
language-name-da = dinamarquês
language-name-nb = norueguês
language-name-fi = finlandês
language-name-cs = tcheco
language-name-ro = romeno
language-name-el = grego
language-name-tr = turco
language-name-hi = hindi
language-name-he = hebraico
language-name-hu = húngaro

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Seção
etf-section-placeholder = Para começar
etf-section-help = Reuniões com a mesma seção ficam agrupadas sob ela na página pública, como foi escrita.
etf-section-order-link = Alterar a ordem
settings-based-in = Localização
settings-based-in-placeholder = Paris, França
settings-based-in-help = Uma cidade ou região, exibida abaixo do seu nome na sua página pública.
settings-speaks = Idiomas que você fala
settings-speaks-help = Exibidos abaixo do seu nome na sua página pública, no idioma de cada visitante.
page-order-heading = Ordem da sua página
page-order-team-heading = Ordem da página de { $team }
page-order-subtitle = Seções e reuniões aparecem nesta ordem na página pública. A seção de uma reunião é definida nas configurações dela.
page-order-back = Voltar
page-order-empty = Ainda não há reuniões.
page-order-up = Mover para cima
page-order-down = Mover para baixo
page-order-section-up = Mover { $section } para cima
page-order-section-down = Mover { $section } para baixo
page-order-type-up = Mover { $title } para cima
page-order-type-down = Mover { $title } para baixo
page-order-not-listed = Fora da página pública (desativada, interna ou privada)
# Lead capture: host dashboard (templates/dashboard_leads.html)

nav-leads = Leads
leads-title = Leads
leads-heading = Leads
leads-purge-note = Excluídos automaticamente após { $days } dias
leads-intro = Convidados que começaram a preencher um formulário de agendamento mas não concluíram. A captura precisa estar ativada globalmente e em cada tipo de evento para que novas linhas apareçam.
leads-disabled = A captura de leads está desativada no momento pelo administrador.
leads-disabled-admin = Ative no <a href="/dashboard/admin" style="color: var(--accent);">painel de administração</a>.
leads-stat-started = Iniciados
leads-stat-completed = Concluídos
leads-stat-open = Leads em aberto
leads-stat-conversion = Conversão
leads-col-when = Quando
leads-col-event = Tipo de evento
leads-col-name = Nome
leads-col-email = E-mail
leads-col-phone = Telefone
leads-col-slot = Horário
leads-col-source = Origem
leads-contacted = Contatado
leads-uncontact = Desfazer contatado
leads-mark-contacted = Marcar como contatado
leads-mark-not-contacted = Marcar como não contatado
leads-archive = Arquivar
leads-empty = Nenhum agendamento abandonado registrado.

# Lead capture: slot picker gate (templates/slots.html)

slots-lead-gate-title = Antes de escolher um horário
slots-lead-gate-subtitle = Informe a { $host } como entrar em contato com você. Seus dados são salvos para que possa retornar mesmo que você não conclua o agendamento.
slots-lead-gate-button = Continuar para os horários

# Lead capture: event type form (templates/event_type_form.html)

event-type-form-lead-capture-heading = Captura de leads
event-type-form-lead-capture-intro = Registra o que os convidados digitam no formulário de agendamento antes de enviá-lo, para que você possa fazer o acompanhamento se não concluírem.
event-type-form-lead-capture-admin-disabled = A captura de leads está desativada globalmente pelo administrador.
event-type-form-lead-capture-toggle = Capturar agendamentos parciais deste tipo de evento
event-type-form-lead-capture-help = Os dados capturados são mantidos por { $days } dias e depois excluídos automaticamente.
event-type-form-lead-capture-ack-label = Confirmo que informo quem agenda que os dados são registrados antes do envio
event-type-form-lead-capture-acknowledged = Você confirmou em { $date } que os convidados são informados.
event-type-form-lead-capture-ack-required = Confirme que quem agenda é informado antes de ativar a captura de leads.
event-type-form-lead-capture-save-failed = Não foi possível salvar a configuração de captura de leads. Nada foi alterado.

# Lead capture: admin card and legal notice (templates/admin.html)

admin-legal-heading = Aviso legal
admin-legal-intro = Link para o seu aviso legal ou política de privacidade. É exibido aos convidados onde seus dados pessoais são coletados.
admin-legal-url-label = URL do aviso legal
admin-legal-url-help = URL pública da página do aviso legal ou política de privacidade.
admin-legal-save = Salvar aviso legal
admin-legal-mentions-invalid = A URL do aviso legal deve começar com http:// ou https://.
admin-lead-heading = Captura de leads
admin-lead-intro = Ativa globalmente a captura do que os convidados digitam nos formulários de agendamento antes de enviá-los. Cada tipo de evento também precisa aderir.
admin-lead-enable = Ativar a captura de leads globalmente
admin-lead-retention-label = Retenção
admin-lead-retention-hint = (dias antes de os leads capturados serem excluídos)
admin-lead-rgpd-strong = LGPD/GDPR:
admin-lead-rgpd-body = Você é responsável por informar quem agenda que os dados são registrados e por fornecer um aviso legal. Os dados capturados são excluídos automaticamente após o período de retenção.
admin-lead-save = Salvar configurações de captura de leads
admin-lead-save-failed = Não foi possível salvar as configurações de captura de leads.

# Lead capture: public booking pages footer (templates/base.html)

lead-footer-legal = Seus dados podem ser registrados — aviso de privacidade
lead-notice-summary = Seus dados podem ser registrados
book-lead-capture-notice = O que você digitar nesta página pode ser salvo pelo anfitrião para entrar em contato com você, mesmo que você não conclua o agendamento. Os dados são mantidos por { $days } dias e depois excluídos.
lead-notice-more = Saiba mais

# Lead capture: abandoned booking email (src/email/leads.rs)

email-lead-abandoned-subject = Agendamento abandonado: { $event }
email-lead-abandoned-heading = Agendamento abandonado
email-lead-abandoned-message = Um convidado começou a preencher um dos seus formulários de agendamento mas não o concluiu. Os dados dele estão abaixo para que você possa fazer o acompanhamento.
email-lead-detail-name = Nome:
email-lead-detail-email = E-mail:
email-lead-action-view = Ver leads

# Lead capture: views, search and deletion (templates/dashboard_leads.html)

leads-tab-open = Em aberto
leads-tab-completed = Agendados
leads-tab-archived = Arquivados
leads-search-placeholder = Nome, e-mail ou telefone
leads-search-button = Buscar
leads-unarchive = Restaurar
leads-delete = Excluir
leads-delete-confirm = Excluir este lead definitivamente? Os dados capturados não podem ser recuperados.
leads-empty-search = Nenhum lead corresponde a essa busca.
leads-empty-archived = Nenhum lead arquivado.
leads-empty-completed = Nenhum lead virou agendamento ainda.
leads-delete-all = Excluir todos estes
leads-delete-all-confirm = Excluir definitivamente todos os leads desta lista, inclusive os fora da primeira tela? Os dados capturados não podem ser recuperados.

# Lead capture: export, paging, digest and anonymise settings

admin-lead-anonymize = Quando um convidado agenda, apagar nome, e-mail, telefone, notas e IP do lead (a contagem permanece para as estatísticas)
admin-lead-alert-after-label = Avisar o anfitrião após
admin-lead-alert-after-hint = (minutos sem digitar, de 5 a 1440)
admin-lead-digest-label = Agrupar os avisos
admin-lead-digest-hint = (minutos entre dois e-mails por pessoa, de 0 a 1440; com 0 vai um e-mail por lead)
leads-export = Exportar CSV
leads-page = Página { $page } de { $pages }
leads-prev = Anterior
leads-next = Próxima
leads-anonymised = anonimizado
leads-badge-title = Leads para acompanhar
email-lead-digest-subject = Agendamentos abandonados: { $count }
email-lead-digest-message = Convidados que começaram um agendamento e não concluíram desde o seu último e-mail: { $count }. Os dados deles estão abaixo para que você possa fazer o acompanhamento.
email-lead-digest-more = Outros na página de leads:
