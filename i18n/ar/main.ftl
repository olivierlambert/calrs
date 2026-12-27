# OAuth connection consent
oauth-title = ربط تطبيق
oauth-intro = هل تسمح لهذه التطبيق بالوصول إلى calrs كـ { $email }؟ يتم توفير اسم التطبيق من قبل مطوره. تحقق من عنوان الرد قبل الموافقة.
oauth-profile-read = اقرأ معرّف حسابك وعنوان بريدك الإلكتروني وحالة التحقق منه ومنطقتك الزمنية
oauth-events = اقرأ أنواع الأحداث التي يمكنك الوصول إليها
oauth-blocks = اقرأ أوقات انشغال تقويمك
oauth-invites = إنشاء روابط دعوة الحجز باستخدام صلاحياتك
oauth-allow = السماح بالوصول
oauth-deny = رفض

# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = الحجز معلق
confirmed-page-title-booked = تم تأكيد الحجز

confirmed-heading-reschedule-requested = تم طلب إعادة جدولة الموعد
confirmed-heading-rescheduled = تم إعادة جدولة!
confirmed-heading-pending = تأكيد معلق
confirmed-heading-booked = لقد تم حجزك!

confirmed-subtitle-reschedule-requested = تم إرسال طلب إعادة جدولة موعدك إلى { $host }. ستتلقى بريدًا إلكترونيًا على { $email } بمجرد الموافقة عليه.
confirmed-subtitle-rescheduled = تم إعادة جدولة حجزك. تم إرسال بريد إلكتروني لتأكيد الحجز إلى { $email }.
confirmed-subtitle-pending = تم إرسال طلب الحجز الخاص بك إلى { $host }. ستتلقى بريدًا إلكترونيًا إلى { $email } بمجرد تأكيد الطلب.
confirmed-subtitle-booked = تم إرسال بريد إلكتروني تأكيد إلى { $email }.

confirmed-detail-event = الحدث:
confirmed-detail-date = التاريخ:
confirmed-detail-time = الوقت:
confirmed-detail-with = مع:
confirmed-detail-location = الموقع:
confirmed-detail-notes = ملاحظات:
confirmed-detail-additional-guests = الضيوف الإضافيون:

confirmed-book-another = احجز موعدًا آخر

confirmed-add-to-calendar = إضافة إلى التقويم

# Slot picker (templates/slots.html)

slots-location-video = مكالمة فيديو
slots-location-phone = مكالمة هاتفية
slots-location-google-meet = Google Meet

slots-tz-label = منطقة التوقيت الخاصة بك
slots-tz-fixed = تُعرض الأوقات في { $tz }.
slots-time-format-label = تنسيق الوقت
tz-group-common = مناطق التوقيت الشائعة
tz-region-africa = إفريقيا
tz-region-america = أمريكا
tz-region-antarctica = أنتاركتيكا
tz-region-arctic = قطبي
tz-region-asia = آسيا
tz-region-atlantic = المحيط الأطلسي
tz-region-australia = أستراليا
tz-region-europe = أوروبا
tz-region-indian = المحيط الهندي
tz-region-pacific = المحيط الهادئ
slots-offset-note-day = الساعات على %1 هي %2 (تتغير الساعات في %3).
slots-offset-note-range = تتغير الساعات في %1: من ذلك الحين فصاعدًا، تكون الأوقات %2.

slots-view-month = عرض شهري
slots-view-week = عرض أسبوعي
slots-view-column = عرض عمودي

slots-weekday-mon = الاثنين
slots-weekday-tue = الثلاثاء
slots-weekday-wed = الأربعاء
slots-weekday-thu = الخميس
slots-weekday-fri = الجمعة
slots-weekday-sat = السبت
slots-weekday-sun = الأحد

slots-weekday-mon-short = ن
slots-weekday-tue-short = ث
slots-weekday-wed-short = ر
slots-weekday-thu-short = خ
slots-weekday-fri-short = ج
slots-weekday-sat-short = س
slots-weekday-sun-short = ح

slots-select-date = اختر تاريخًا
slots-loading-availability = توفر التحميل...
slots-click-highlighted = انقر على تاريخ مميز لعرض الأوقات المتاحة
slots-bookable-range-both = متاح للحجز من { $from } إلى { $until }.
slots-bookable-range-from = متاح للحجز من { $from }.
slots-bookable-range-until = متاح للحجز حتى { $until }.
slots-no-longer-bookable = لم يعد هذا الحدث قابلًا للحجز.
slots-no-times-month = لا توجد أوقات متاحة هذا الشهر
slots-no-times-day = لا توجد أوقات متاحة هذا اليوم
slots-no-availability-participants = لم يتم العثور على أي توفر لجميع المشاركين هذا الشهر.
slots-week-more = المزيد

# Booking form (templates/book.html)

book-page-title = حجز { $title }
book-back-to-times = العودة إلى الأوقات
book-name-label = اسمك
book-name-placeholder = جين دو
book-email-label = البريد الإلكتروني
book-email-placeholder = jane@example.com
book-email-invalid = يرجى إدخال عنوان بريد إلكتروني كامل، بما في ذلك النطاق (على سبيل المثال jane@example.com).
book-notes-label = ملاحظات
book-notes-optional = (اختياري)
book-notes-placeholder = هل هناك أي شيء ترغب في مناقشته؟
book-additional-guests-label = الضيوف الإضافيون
book-additional-guests-hint = (اختياري، حتى { $max })
book-add-guest-btn = + إضافة بريد إلكتروني للضيف
book-guest-email-placeholder = colleague@example.com
book-phone-label = رقم الهاتف
book-phone-placeholder = 06 12 34 56 78
book-phone-help = الأرقام المحلية على ما يرام؛ يُفترض أن يكون { $country } ما لم تبدأ بـ +.
book-phone-optional-consequence = اتركه فارغًا إذا كنت تفضل عدم تلقي رسائل نصية حول هذا الحجز.
book-phone-required = يُطلب رقم هاتف لهذا الحجز.
book-phone-invalid-title = رقم هاتف غير صالح
book-phone-invalid = يرجى إدخال رقم هاتف يمكننا إرسال رسالة نصية إليه، أو ترك الحقل فارغًا.
book-phone-country-search = البحث
book-phone-country-label = اختر البلد
book-phone-country-none = لا يوجد بلد محدد
book-phone-country-no-results = لا توجد دول تطابق هذا البحث
captcha-label = التحقق من الأمان
captcha-initial-state = تحقق من أنك إنسان
captcha-verifying = التحقق...
captcha-solved = أنت إنسان
captcha-error = خطأ
captcha-troubleshooting = حل المشكلات
captcha-wasm-disabled = قم بتفعيل WASM للحصول على حل أسرع بكثير
captcha-verify-aria = انقر للتحقق من أنك إنسان
captcha-verifying-aria = التحقق، يرجى الانتظار
captcha-verified-aria = تم التحقق منه
captcha-required = يرجى التحقق من أنك إنسان
captcha-error-aria = حدث خطأ، يرجى المحاولة مرة أخرى.
book-confirm-button = تأكيد الحجز

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = تم تأكيد الحجز: { $event }، { $date } في { $time } ({ $tz }).
sms-cancelled = تم إلغاء الحجز: { $event }، { $date } في { $time } ({ $tz }).
sms-rescheduled = تم نقل الحجز: { $event } أصبح الآن { $date } عند { $time } ({ $tz }).
sms-reminder = تذكير: { $event } يبدأ { $date } عند { $time } ({ $tz }).

# Host SMS alerts. The dashboard link is appended when available.
sms-host-request = طلب حجز جديد.
sms-host-confirmed = تم تأكيد حجز جديد.
sms-host-reminder = طلب حجز بانتظار قرارك.
sms-host-cancelled = تم إلغاء حجز.
sms-host-rescheduled = تم تغيير موعد الحجز.

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = ضيف:
common-detail-reason = السبب:
common-reason-optional = (اختياري)
common-close-page = يمكنك إغلاق هذه الصفحة.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = إلغاء الحجز
cancel-heading = إلغاء الحجز
cancel-subtitle = أنت على وشك إلغاء حجزك.
cancel-reason-label = سبب
cancel-reason-placeholder-host = أخبر المضيف لماذا...
cancel-button = إلغاء الحجز
cancelled-heading = تم إلغاء الحجز
cancelled-subtitle = تم إلغاء حجزك وقد تم إبلاغ المضيف.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = رفض الحجز
decline-heading = رفض الحجز
decline-subtitle = أنت على وشك رفض طلب الحجز هذا.
decline-reason-placeholder-guest = أخبر الضيف لماذا...
decline-button = رفض الحجز
declined-heading = تم رفض الحجز
declined-subtitle = تم رفض الحجز وتم إبلاغ الضيف.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = موافقة الحجز
approve-heading = موافقة الحجز
approve-subtitle = أنت على وشك الموافقة على طلب الحجز هذا.
approve-button = موافقة الحجز
approved-heading = تم الموافقة على الحجز
approved-subtitle = تم تأكيد الحجز وتم إرسال بريد إلكتروني لتأكيد إلى { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = حجز المطالبة
claim-heading = حجز المطالبة
claim-subtitle = أنت على وشك المطالبة بهذا الحجز. سيتم إضافتك كحضور.
claim-assigned-to = مخصص لـ:
claim-button = استرد هذا الحجز
claimed-page-title = تم المطالبة بالحجز
claimed-heading = تم المطالبة بالحجز
claimed-subtitle = لقد قمت بتأكيد هذا الحجز. تم إرسال دعوة إلى التقويم إلى بريدك الإلكتروني.
already-claimed-page-title = تم المطالبة به بالفعل
already-claimed-heading = تم المطالبة به بالفعل
already-claimed-subtitle = تم بالفعل المطالبة بهذا الحجز بواسطة { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = خطأ في إجراء الحجز

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = إعادة جدولة الحجز — calrs
host-resched-heading = إعادة جدولة الحجز
host-resched-subtitle = سيتم إرسال بريد إلكتروني يحتوي على { $guest } يطلب منهم اختيار وقت جديد.
host-resched-currently = حاليًا:
host-resched-button = إرسال طلب إعادة جدولة الموعد
host-resched-cancel-link = إلغاء

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = تأكيد إعادة جدولة الموعد
resched-confirm-heading = تأكيد إعادة جدولة الموعد
resched-confirm-subtitle = أنت على وشك نقل حجزك إلى وقت جديد.
resched-was = كان:
resched-new = جديد:
resched-button = تأكيد إعادة جدولة الموعد
resched-back-to-picker = العودة إلى محدد الوقت

# Base layout chrome (templates/base.html)

base-loader-checking = التحقق من التوافر
base-loader-please-wait = يرجى الانتظار، نقوم بتحميل أحدث بيانات التقويم...
base-stop-impersonating = توقف عن التظاهر
base-theme-toggle = تغيير النمط
base-powered-by = مدعوم بواسطة

# Profile (templates/profile.html)

profile-pick-event-type-invite = اختر نوع حدث لحجز موعد.
profile-no-event-type = لا توجد أنواع أحداث متاحة بعد.

# Lengths of time (i18n::format_duration and format_duration_long, the
# templates' duration_label() and duration_words()): the short form labels a
# meeting ("45 min", "1 h 30"), the long one is read in sentences and by
# screen readers, with the language's plurals.
duration-short-m = { $minutes } د
duration-short-h = { $hours } س
duration-short-hm = { $hours } س { $minutes } د
duration-long-m =
    { $minutes ->
        [zero] { $minutes } دقيقة
        [one] دقيقة واحدة
        [two] دقيقتان
        [few] { $minutes } دقائق
        [many] { $minutes } دقيقة
       *[other] { $minutes } دقيقة
    }
duration-long-h =
    { $hours ->
        [zero] { $hours } ساعة
        [one] ساعة واحدة
        [two] ساعتان
        [few] { $hours } ساعات
        [many] { $hours } ساعة
       *[other] { $hours } ساعة
    }
duration-long-hm =
    { $hours ->
        [zero] { $hours } ساعة
        [one] ساعة واحدة
        [two] ساعتان
        [few] { $hours } ساعات
        [many] { $hours } ساعة
       *[other] { $hours } ساعة
    } { $minutes ->
        [zero] { $minutes } دقيقة
        [one] دقيقة واحدة
        [two] دقيقتان
        [few] { $minutes } دقائق
        [many] { $minutes } دقيقة
       *[other] { $minutes } دقيقة
    }
duration-long-d =
    { $days ->
        [zero] { $days } يوم
        [one] يوم واحد
        [two] يومان
        [few] { $days } أيام
        [many] { $days } يومًا
       *[other] { $days } يوم
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = مع أحد
faces-and-more = و { $count } المزيد
landing-with-everyone = مع الجميع
# The usual hours beside the host's name: landing-hours-heading over a
# timetable, one row per schedule: the days with the short weekday names
# (landing-days-span for a run, landing-days-every-short for the whole week,
# else a list joined with list-and; the row starts capitalised), the hours
# with landing-time-range (%1 and %2 the times). The "My time" button
# (landing-hours-toggle) rewrites the rows in the visitor's timezone, with
# landing-time-range-next when they end the next day, and the heading as
# landing-hours-heading-yours. With too many schedules, landing-hours-vary
# alone; its $days is landing-days-range, landing-days-every or a list.
# landing-host-confirms labels a meeting whose requests the host confirms by
# hand (landing-on-request-hint explains it).
landing-days-range = { $first } إلى { $last }
landing-days-every = كل يوم
landing-on-request-hint = يتم تأكيد كل طلب يدويًا قبل حجزه.
landing-how-it-works = اختر موضوعًا، واختر وقتًا يناسبك، وستتلقى تأكيدًا عبر البريد الإلكتروني.
landing-based-in = مقرها في { $place }
landing-speaks = يتحدث { $languages }
landing-meetings = اجتماعات
landing-hours-vary = متاح عادةً لمدة { $days } ({ $zone } ساعة)، وتختلف الساعات حسب اليوم.
landing-time-range = %1 إلى %2
landing-time-range-next = %1 إلى %2 في اليوم التالي
landing-other-meetings = المقابلات الأخرى
landing-hours-heading = متاح عادةً، { $zone } وقت
landing-hours-heading-yours = متاح عادةً، وقتك
landing-hours-toggle = وقتي
landing-hours-toggle-hint = اعرض هذه الساعات بتوقيتك المحلي
landing-days-every-short = كل يوم
landing-days-span = { $first } إلى { $last }
landing-host-confirms = المضيف يؤكد
list-and = { $first } و { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = يناير
common-month-2 = فبراير
common-month-3 = مارس
common-month-4 = أبريل
common-month-5 = مايو
common-month-6 = يونيو
common-month-7 = يوليو
common-month-8 = أغسطس
common-month-9 = سبتمبر
common-month-10 = أكتوبر
common-month-11 = نوفمبر
common-month-12 = ديسمبر
common-month-short-1 = يناير
common-month-short-2 = فبراير
common-month-short-3 = مارس
common-month-short-4 = أبريل
common-month-short-5 = مايو
common-month-short-6 = يونيو
common-month-short-7 = يوليو
common-month-short-8 = أغسطس
common-month-short-9 = سبتمبر
common-month-short-10 = أكتوبر
common-month-short-11 = نوفمبر
common-month-short-12 = ديسمبر

common-weekday-long-mon = الاثنين
common-weekday-long-tue = الثلاثاء
common-weekday-long-wed = الأربعاء
common-weekday-long-thu = الخميس
common-weekday-long-fri = الجمعة
common-weekday-long-sat = السبت
common-weekday-long-sun = الأحد

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday }، { $day } { $month } { $year }
common-format-date = { $day } { $month } { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — calrs
email-action-reschedule = إعادة جدولة
email-action-cancel-booking = إلغاء الحجز

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = مرحبًا { $name }،
email-confirm-headline = تم تأكيد حجزك!
email-confirm-ics-attached-plain = تم إرفاق دعوة تقويم.
email-confirm-ics-attached-html = تم إرفاق دعوة تقويم مع هذا البريد الإلكتروني.
email-confirm-need-to-cancel = هل تحتاج إلى الإلغاء؟ { $url }

# Email: guest reminder

email-reminder-subject = تذكير: { $event } في { $time }.
email-reminder-headline = اجتماعك قادم.

# Email: guest cancellation

email-cancel-subject = ملغى: { $event } — { $date }
email-cancel-headline-by-host = تم إلغاء حجزك بواسطة { $host }.
email-cancel-headline-by-guest = تم إلغاء حجزك.
email-cancel-ics-attached-plain = تم إرفاق إلغاء التقويم.
email-cancel-ics-attached-html = تم إرفاق إلغاء التقويم مع هذا البريد الإلكتروني.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = ملاحظة: يتطلب الإلغاء إشعارًا لا يقل عن { $duration }.
email-confirm-reschedule-notice = ملاحظة: يتطلب إعادة جدولة الموعد إشعارًا لا يقل عن { $duration }.

# Event type form: Google Meet location + cancel/reschedule minimum notice
# (templates/event_type_form.html, src/google_meet.rs)

event-type-form-location-google-meet = Google Meet (رابط يُنشأ تلقائيًا)
event-type-form-location-google-meet-hint = يتم إنشاء رابط فريد لـ Google Meet عند التأكيد، ويملكه المضيف المعين. يجب على كل مضيف (أنت، أو كل عضو في الفريق المؤهل) أن يكون لديه تقويم Google Calendar متصل مع تقويم كتابة مرئي محدد.

google-meet-prereq-no-host = يتطلب Google Meet مضيفًا متصلًا بتقويم Google.
google-meet-prereq-no-eligible = يتطلب Google Meet وجود عضو واحد على الأقل من الفريق المؤهل متصلًا بتقويم Google.
google-meet-prereq-missing = يتطلب Google Meet من كل مضيف أن يكون لديه تقويم Google متصلًا مع تقويم كتابة مرئي محدد. لا يزال مفقودًا: { $names }. قم بتوصيله في لوحة التحكم → مصادر التقويم.
google-meet-unavailable-title = مكالمة Google Meet غير متاحة
google-meet-dynamic-group-unavailable = يحتاج المضيف إلى ربط تقويم Google مع تقويم كتابة مرئي محدد.

event-type-form-cancel-notice-label = إشعار أدنى للإلغاء
event-type-form-reschedule-notice-label = إشعار أدنى لإعادة جدولة الموعد
event-type-form-notice-help = اترك فارغًا دون أي قيود.
event-type-form-resources-label = الموارد المطلوبة
event-type-form-resources-hint = تُعرض الأماكن المتاحة فقط عندما تكون الموارد المحددة متاحة، وفقًا للوضع أدناه.
event-type-form-resources-mode-all = يجب أن تكون جميع الموارد المحددة متاحة
event-type-form-resources-mode-round-robin = أي مورد واحد متاح يكفي (سيتم تعيينه للحجز)
event-type-form-notice-unit-minutes = دقائق
event-type-form-notice-unit-hours = ساعات
event-type-form-notice-unit-days = الأيام
event-type-form-booking-horizon-label = أفق الحجز
event-type-form-booking-horizon-help = كم عدد الأيام التي يمكن للضيوف الحجز فيها؟ اتركها فارغة بدون حدود، 0 ليوم واحد فقط.
event-type-form-bookable-range-label = نطاق التواريخ القابلة للحجز
event-type-form-bookable-from = من
event-type-form-bookable-until = حتى
event-type-form-bookable-range-help = يمكن الحجز فقط في هذه الأيام. اترك فارغًا بدون حدود. استخدم التجاوزات للساعات المختلفة في الأيام الفردية.
event-type-form-bookable-range-past-warning = لقد انتهى هذا النطاق الزمني للتاريخ بالفعل. لم يعد نوع الحدث مدرجًا علنًا.
event-type-form-bookable-range-too-far-warning = يبدأ هذا النطاق الزمني قبل أكثر من عام. يمكن للضيوف الحجز قبل عام واحد كحد أقصى، لذا يتم فتح الحجز في { $date }.
event-type-form-bookable-range-horizon-warning = ينتهي أفق الحجز قبل بدء نطاق هذا التاريخ. يمكن للضيوف الحجز من { $date }.
event-type-form-bookable-range-bookings-outside =
        { $count ->
        [zero] { $count } الحجوزات الموجودة تقع خارج نطاق تاريخ الحجز المتاح.
        [one] 1 حجز موجود يقع خارج نطاق تاريخ الحجز القابل للحجز.
        [two] { $count } الحجوزات الموجودة تقع خارج نطاق تاريخ الحجز المتاح.
        [few] { $count } الحجوزات الموجودة تقع خارج نطاق تاريخ الحجز المتاح.
        [many] { $count } الحجوزات الموجودة تقع خارج نطاق تاريخ الحجز المتاح.
        *[other] { $count } الحجوزات الموجودة تقع خارج نطاق تاريخ الحجز المتاح.
    }
event-type-form-bookable-range-bookings-link = عرض الحجوزات
event-type-form-saved = محفوظ.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = يتطلب الإلغاء إشعارًا لا يقل عن { $duration } قبل الاجتماع.
confirmed-reschedule-notice-info = يتطلب إعادة جدولة الاجتماع إشعارًا لا يقل عن { $duration } قبل الاجتماع.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = لا يمكن إلغاء هذا الحجز عبر الإنترنت بعد الآن
booking-blocked-title-reschedule = لا يمكن إعادة جدولة هذا الحجز عبر الإنترنت بعد الآن
booking-blocked-body = يطلب المضيف إشعارًا لا يقل عن { $duration }. إذا لم تتمكن من الحضور، يرجى إرسال بريد إلكتروني إلى <a href="mailto:{ $host_email }">{ $host_email }</a> مباشرة.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = نسخ
dashboard-event-types-copied = مُنسخ!
dashboard-event-types-copy-title = رابط حجز النسخ
dashboard-event-types-copy-failed = فشل النسخ

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = جدولة
nav-overview = نظرة عامة
nav-event-types = أنواع الأحداث
nav-bookings = الحجوزات
nav-teams = فرق
nav-section-shared-links = الروابط المشتركة
nav-invite-links = روابط الدعوة
nav-section-calendars = التقويمات
nav-sources = المصادر
nav-section-personal = شخصي
nav-settings = الملف الشخصي والإعدادات
nav-troubleshoot = حل المشاكل
nav-section-admin = إدارة
nav-admin-panel = لوحة الإدارة
nav-sign-out = تسجيل الخروج
nav-release-notes = عرض ملاحظات الإصدار
dash-skip-to-content = تخطي إلى المحتوى
dash-open-menu = فتح القائمة
dash-shortcuts-title = اختصارات لوحة المفاتيح
dash-shortcut-search = ابحث عن هذه الصفحة
dash-shortcut-new = إنشاء جديد
dash-shortcut-save = احفظ النموذج
dash-shortcut-close = إغلاق القوائم والحوارات
dash-shortcut-help = أظهر هذه المساعدة
dash-shortcut-go = اذهب إلى { $page }
dash-shortcut-then = ثم
dash-close = إغلاق
dash-copied = تم نسخ الرابط إلى الحافظة
dash-copy-manual = انسخ هذا الرابط:
dash-confirm-again = انقر مرة أخرى للتأكيد
dash-unsaved = التغييرات غير المحفوظة
dash-no-matches = لا شيء يتطابق مع بحثك.
dash-more-actions = مزيد من الإجراءات

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = وقت منطقة المتصفح الخاص بك هو { $detected } ولكن وقت منطقة الحجز الخاص بك مضبوط على { $current }.
tz-banner-update = تحديث
tz-banner-dismiss = إلغاء

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = أدخل الرابط:
editor-link-default-label = نص الرابط
editor-placeholder-text = نص
editor-nothing-to-preview = لا شيء لعرض تقديمي

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = نظرة عامة
overview-avail-banner-body = تم تعيين ساعات العمل الافتراضية الخاصة بك من الاثنين إلى الجمعة، من الساعة 9:00 صباحًا حتى 5:00 مساءً. تُستخدم هذه الساعات عندما يضمك الآخرون في الاجتماعات الجماعية الديناميكية.
overview-avail-banner-cta = راجع توفرك
overview-dismiss = إلغاء
overview-step-connect-calendar = ربط تقويم
overview-step-first-event-type = أنشئ نوع الحدث الأول الخاص بك
overview-pending-approval = في انتظار قرارك
overview-confirm = الموافقة
overview-decline = رفض
overview-copy-link = رابط حجز النسخ
overview-chart-title = اجتماعات أسبوعية
overview-chart-this-week = هذا الأسبوع
overview-chart-week-of = أسبوع { $date }
overview-series-confirmed = مؤكد
overview-series-pending = معلق
overview-series-cancelled = مُلغى أو مرفوض
overview-view-data = عرض كجدول
overview-table-week = أسبوع
overview-types-title = بناءً على نوع الاجتماع
overview-types-other = أنواع أخرى
overview-agenda-title = قادم
overview-agenda-today = اليوم
overview-agenda-tomorrow = غدًا
overview-agenda-join = انضم
overview-agenda-empty = لا توجد اجتماعات خلال الأيام الـ 14 القادمة. شارك رابط حجزك للحصول على بعضها.
overview-agenda-all = جميع الحجوزات
nav-main-label = رئيسي
dash-shortcuts-short = الاختصارات
dash-hint-to-decide = { $count } للقرار
dash-hint-failing = { $count } الفشل
common-format-day-date = { $weekday }، { $day } { $month }
common-format-short-date = { $day } { $month }
bookings-summary = قادم: { $upcoming }. في انتظار قرارك: { $pending }. الأوقات في { $tz }.
sources-state-failing = فشل
troubleshoot-previous-day = اليوم السابق
troubleshoot-next-day = اليوم التالي
overview-new-meeting-type = نوع الحدث الجديد
overview-step-connect = ربط
overview-step-create = إنشاء
overview-links-title = روابط الحجز الخاصة بك
overview-open-calendar = افتح تقويمك
overview-week-title = هذا الأسبوع
overview-week-closed = مغلق
overview-week-total = { $booked } محجوز
overview-week-short = W{ $week }
overview-time-range = { $from } إلى { $to }
overview-until = إلى { $time }
overview-expires = تنتهي المهلة في { $when }
overview-received = وصل الطلب في { $when }
overview-until-start = الوقت المتبقي حتى بدء الاجتماع
overview-decision-time = الوقت المتبقي للرد
overview-urgent = عاجل
overview-guest-and-more = { $name }، { $count } المزيد
overview-greeting-night = مرحبًا، { $name }
overview-greeting-morning = صباح الخير، { $name }
overview-greeting-afternoon = مساء الخير، { $name }
overview-greeting-evening = مساء الخير، { $name }
overview-mast-date = { $date }، الأسبوع { $week }
overview-sum-now = أنت تلتقي بـ { $guest } حتى { $time }.
overview-sum-today = اليوم ستلتقي بـ { $guest } في { $time }.
overview-sum-tomorrow = غدًا ستلتقي بـ { $guest } في { $time }.
overview-sum-later = اجتماعك التالي مع { $guest } في { $day } في { $time }.
overview-sum-more-today = { $count ->
    [zero] ستُعقد { $count } اجتماعات أخرى لاحقًا اليوم.
    [one] سيُعقد اجتماع آخر لاحقًا اليوم.
    [two] ستُعقد { $count } اجتماعات أخرى لاحقًا اليوم.
    [few] ستُعقد { $count } اجتماعات أخرى لاحقًا اليوم.
    [many] ستُعقد { $count } اجتماعات أخرى لاحقًا اليوم.
    *[other] ستُعقد { $count } اجتماعات أخرى لاحقًا اليوم.
}
overview-sum-none = لا يتم حجز أي شيء خلال الأيام الـ 14 القادمة.
overview-sum-pending = { $count ->
    [zero] { $count } طلبات في انتظار إجابتك.
    [one] طلب واحد في انتظار إجابتك.
    [two] { $count } طلبات في انتظار إجابتك.
    [few] { $count } طلبات في انتظار إجابتك.
    [many] { $count } طلبات في انتظار إجابتك.
    *[other] { $count } طلبات في انتظار إجابتك.
}
overview-sum-guests = { $count ->
    [zero] { $name } و { $count } وغيرها
    [one] { $name } وآخر واحد
    [two] { $name } و { $count } وغيرها
    [few] { $name } و { $count } وغيرها
    [many] { $name } و { $count } وغيرها
    *[other] { $name } و { $count } وغيرها
}
overview-hero-title = التالي
overview-when-now = الآن، حتى { $time }
overview-when-minutes = { $count ->
    [zero] في { $count } دقائق
    [one] في دقيقة واحدة
    [two] في { $count } دقائق
    [few] في { $count } دقائق
    [many] في { $count } دقائق
    *[other] في { $count } دقائق
}
overview-when-hours = { $count ->
    [zero] في { $count } ساعة
    [one] في ساعة واحدة
    [two] في { $count } ساعة
    [few] في { $count } ساعة
    [many] في { $count } ساعة
    *[other] في { $count } ساعة
}
overview-when-today-night = لاحقًا الليلة
overview-when-today-morning = هذا الصباح
overview-when-today-afternoon = هذا بعد الظهر
overview-when-today-evening = هذا المساء
overview-when-tomorrow-night = مبكرًا غدًا
overview-when-tomorrow-morning = غدًا صباحًا
overview-when-tomorrow-afternoon = بعد الظهر غدًا
overview-when-tomorrow-evening = غدًا مساءً
overview-when-weekday-night = في الصباح الباكر { $day }.
overview-when-weekday-morning = { $day } صباحًا
overview-when-weekday-afternoon = { $day } بعد الظهر
overview-when-weekday-evening = { $day } مساءً
overview-when-days = { $count ->
    [zero] في { $count } أيام
    [one] في يوم واحد
    [two] في { $count } أيام
    [few] في { $count } أيام
    [many] في { $count } أيام
    *[other] في { $count } أيام
}
overview-pulse-held = { $count ->
    [zero] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف.
    [one] اجتماع واحد خلال الـ 30 يومًا الماضية، { $time } مع الضيوف.
    [two] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف.
    [few] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف.
    [many] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف.
    *[other] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف.
}
overview-pulse-held-vs = { $count ->
    [zero] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف، مقابل { $prev } قبل 30 يوماً.
    [one] اجتماع واحد خلال الـ 30 يومًا الماضية، { $time } مع الضيوف، مقابل { $prev } قبل 30 يومًا.
    [two] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف، مقابل { $prev } قبل 30 يوماً.
    [few] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف، مقابل { $prev } قبل 30 يوماً.
    [many] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف، مقابل { $prev } قبل 30 يوماً.
    *[other] { $count } اجتماعات في الأيام الثلاثين الماضية، { $time } مع الضيوف، مقابل { $prev } قبل 30 يوماً.
}
overview-pulse-booked = { $count ->
    [zero] تم استلام { $count } حجوزات جديدة خلال الفترة نفسها.
    [one] تم استلام حجز جديد واحد خلال الفترة نفسها.
    [two] تم استلام { $count } حجوزات جديدة خلال الفترة نفسها.
    [few] تم استلام { $count } حجوزات جديدة خلال الفترة نفسها.
    [many] تم استلام { $count } حجوزات جديدة خلال الفترة نفسها.
    *[other] تم استلام { $count } حجوزات جديدة خلال الفترة نفسها.
}
overview-pulse-booked-only = { $count ->
    [zero] تم استلام { $count } حجوزات جديدة خلال آخر 30 يومًا.
    [one] تم استلام حجز جديد واحد خلال آخر 30 يومًا.
    [two] تم استلام { $count } حجوزات جديدة خلال آخر 30 يومًا.
    [few] تم استلام { $count } حجوزات جديدة خلال آخر 30 يومًا.
    [many] تم استلام { $count } حجوزات جديدة خلال آخر 30 يومًا.
    *[other] تم استلام { $count } حجوزات جديدة خلال آخر 30 يومًا.
}
overview-links-page = صفحتك
overview-agenda-nothing-else = لا شيء آخر خلال الأيام الأربعة عشرة القادمة.
overview-setup-count = { $count ->
    [zero] { $count } عناصر للإعداد
    [one] عنصر واحد للإعداد
    [two] { $count } عناصر للإعداد
    [few] { $count } عناصر للإعداد
    [many] { $count } عناصر للإعداد
    *[other] { $count } عناصر للإعداد
}
overview-ruler-booked = محجوز
overview-ruler-pending = الانتظار للحصول على قرار
overview-ruler-unavailable = غير متاح (تقويمك)
overview-key-open = مفتوح للحجوزات
overview-ruler-unreadable = لا يمكن قراءة الحدث المتكرر calrs.
overview-ruler-unreadable-tip = تم اعتباره مشغولاً لضمان السلامة. يعرض عرض حل المشكلات الحدث الذي يحدث.
overview-figures-title = الأيام الثلاثين الماضية

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = الحجوزات
bookings-pending-approval = في انتظار قرارك
bookings-available-to-claim = متاح للاستلام
bookings-upcoming = الحجوزات القادمة
bookings-guest-booked = تم حجز الضيف:
bookings-resource = الموارد:
bookings-confirm = الموافقة
bookings-reschedule = إعادة جدولة
bookings-decline = رفض
bookings-claim = ادعاء
bookings-badge-awaiting-reschedule = في انتظار إعادة جدولة الموعد
bookings-badge-writeback-failed = ليس في تقويمك
bookings-writeback-failed-detail = فشل الكتابة الراجعة في التقويم: { $error }
bookings-cancel = إلغاء
bookings-reason-placeholder = السبب (اختياري)
bookings-confirm-cancel = تأكيد الإلغاء
bookings-back = رجوع
bookings-empty = لا توجد حجوزات قادمة بعد.<br>شارك رقمك { $link } حتى يتمكن الناس من حجز الوقت معك.
bookings-empty-link-label = روابط نوع الحدث
bookings-search-placeholder = البحث عن الضيوف أو البريد الإلكتروني أو الاجتماعات
bookings-recent = الأيام الثلاثين الماضية
bookings-cancelled = المواعيد الملغاة والمرفوضة والمنتهية الصلاحية

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = ملاحظات المضيف
host-notes-hint = تم رؤيته من قبل مضيفي هذا الحجز، وعضو في الفريق ادعى ذلك، وإداري أثناء تصرفه كأحد مضيفي الحجز. لم يُعرض على الضيف أبداً، ولم يُضاف أبداً إلى الدعوة أو حدث التقويم.
host-notes-placeholder = على سبيل المثال: ما الذي قيل في المكالمة، وما الذي يجب تحضيره.
host-notes-save = حفظ الملاحظات
host-notes-saved = تم حفظ الملاحظات.
host-notes-too-long = يمكن أن تكون ملاحظات المضيف بطول لا يتجاوز { $max } حرفًا.
host-notes-conflict = تم تغيير هذه الملاحظات بعد فتح هذه الصفحة. النسخة المحفوظة موضحة أدناه؛ إعادة الحفظ تستبدلها بالنص الموجود في الحقل.
host-notes-current = النسخة المحفوظة:
host-notes-last-edit = آخر تعديل بواسطة { $name }، { $when }.
host-notes-last-edit-anon = تم التعديل الأخير { $when }
host-notes-edit = ملاحظة التعديل
host-notes-marker = ملاحظة المضيف
host-notes-cleared = (موضح)
host-notes-last-edit-as = آخر تعديل بواسطة { $name } (إدارة، كـ { $host })، { $when }.
dash-not-found-title = لم يتم العثور عليه
dash-not-found-body = هذه الصفحة غير موجودة، أو لا يمكن لهذا الحساب رؤيتها.
host-notes-from-guest = من الضيف:
bookings-host-notes = ملاحظات المضيف:
email-detail-host-notes = ملاحظات المضيف:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = فرق
teams-heading = فرق
teams-new = جديد
teams-badge-public = عام
teams-badge-private = خاص
teams-settings = الإعدادات
teams-view = عرض
teams-empty = لا توجد فرق بعد.
teams-empty-admin = { $link } للتعاون مع فريقك.
teams-empty-admin-link-label = أنشئ واحدًا
teams-empty-member = يتم إنشاء الفرق من قبل المسؤولين. اطلب من مسؤولك إنشاء واحدة وإضافتك كعضو.
teams-subtitle = الأشخاص الذين يشاركون في الاجتماعات، أو الجولات المجدولة بشكل دوري أو معًا.
teams-search-placeholder = تصفية حسب الاسم أو الرابط

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = روابط الدعوة
invite-links-heading = روابط الدعوة
invite-links-new = حدث داخلي جديد
invite-links-help = إنشاء روابط حجز للاستخدام الواحد لأنواع الفعاليات الداخلية. يمكن لأي زميل مصدق إنشاء ومشاركة الروابط هنا.
invite-links-hosted-by = تم استضافته بواسطة { $host }
invite-links-get-link = احصل على الرابط
invite-links-invites = يدعو
invite-links-empty = لا توجد أنواع أحداث داخلية بعد.<br>{ $link } مع إمكانية رؤية "الداخلية" لتمكين أي زميل من إنشاء روابط الحجز.
invite-links-empty-link-label = إنشاء نوع حدث
invite-links-js-generating = توليد...
invite-links-js-copied = مُنسخ!
invite-links-js-error = خطأ

teams-member-count =
    { $count ->
        [zero] { $count } أعضاء
        [one] { $count } عضو
        [two] { $count } أعضاء
        [few] { $count } أعضاء
        [many] { $count } أعضاء
        *[other] { $count } أعضاء
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = مصادر التقويم
sources-heading = مصادر التقويم
sources-add = إضافة
sources-last-sync = آخر عملية تزامن:
sources-sync-failing = فشل التزامن منذ { $since } UTC: { $error }.
sources-sync-check-password = رفض خادم التقويم بيانات تسجيل الدخول. اختر { $edit } وتحقّق من اسم المستخدم واحفظ كلمة المرور الحالية.
sources-sync = تزامن
sources-full-resync = إعادة التزامن الكاملة
sources-full-resync-title = امسح ذاكرة التخزين المؤقت واسترد جميع الأحداث من الخادم
sources-test = اختبار
sources-reconnect = إعادة الاتصال
sources-reconnect-title = أعد تشغيل تدفق موافقة جوجل
sources-edit = تحرير
sources-remove = إزالة
sources-remove-confirm = حذف المصدر '{ $name }'؟ سيؤدي ذلك إلى حذف جميع الأحداث المتزامنة من هذا المصدر.
sources-no-write-calendar = لم يتم اختيار تقويم كتابة. تبقى الحجوزات المؤكدة في calrs ولا يتم نقلها إلى هذا التقويم. اختر واحدًا أدناه لتفعيل الإرجاع الكتابي.
sources-write-calendar-read-only = تم كتابة حجوزات التقويم الآن للاستخدام فقط، لذلك لا يمكنهم الوصول إليها. اختر واحدة يمكنك الكتابة إليها أدناه.
sources-write-calendar-refused = لا يمكن لهذا التقويم استقبال الحجوزات: فهو ليس أحد تقاويم هذا المصدر، أو لا يمكن للحساب الكتابة إليه. اختر تقويمًا آخر.
sources-microsoft-not-ready = calrs لم ينهِ قراءة هذا التقويم بعد. حتى يفعل ذلك، لا تظهر أي وقت فراغ على صفحات الحجز الخاصة بك. يستغرق هذا ما يصل إلى دقيقة تقريبًا بعد الاتصال؛ إذا استمر لفترة أطول، فإن خطأ التزامن أعلاه يوضح السبب.
sources-write-bookings-to = قم بكتابة الحجوزات إلى:
sources-write-none = لا شيء (لا تكتب)
sources-empty = لا توجد مصادر تقويم متصلة. { $link } للتحقق من التوافر.
sources-empty-link-label = أضف واحدًا
sources-subtitle = تقرأ التقويمات calrs لمعرفة متى تكون مشغولًا، وأين تكتب الحجوزات الجديدة.
sources-never-synced = لم يتم التزامن أبدًا
sources-calendars = التقويمات
sources-calendars-synced = تم مزامنة التقويمات: { $synced } من { $total }.
sources-no-calendar-synced = لا تتم مزامنة أي تقويم من هذا المصدر، لذا لا يؤثر في أوقات توفّرك. اختر التقاويم التي تريد مزامنتها من «التقاويم».
source-calendars-setup-help = تم الاتصال بـ { $name }. اختر التقاويم التي تريد مزامنتها مع calrs. لن تُجلب الأحداث قبل الحفظ ولن تؤثر التقاويم غير المحددة في أوقات توفّرك.
source-calendars-setup-save = حفظ ومزامنة
source-calendars-sync-new = مزامنة التقاويم التي تظهر لاحقًا في هذا المصدر أيضًا
source-calendars-page-title = التقويمات للمزامنة
source-calendars-heading = التقويمات للمزامنة
source-calendars-back = العودة إلى مصادر التقويم
source-calendars-help = اختر التقاويم من { $name } التي تتزامن مع calrs. لا يتم استرجاع التقاويم غير المحددة أبدًا ولا تحجب توافرك.
source-calendars-select-all = اختر جميعًا
source-calendars-select-none = اختر لا شيء
source-calendars-write-badge = الحجوزات مكتوبة هنا
source-calendars-write-hint = يتم كتابة الحجوزات المؤكدة إلى هذا التقويم سواء كان متزامنًا أم لا.
source-calendars-save = حفظ
source-calendars-saved = تم الحفظ. يتم استرجاع التقويمات الجديدة التي تم التحقق منها في عملية التزامن التالية؛ استخدم زر التزامن في صفحة المصادر لاسترجاعها الآن.
source-calendars-empty = لم يتم العثور على تقويمات لهذا المصدر بعد. قم بتشغيل عملية التزامن لاكتشافها.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = أنواع الأحداث
event-types-heading = أنواع الأحداث
event-types-new = جديد
event-types-badge-disabled = معطّل
event-types-badge-internal = داخلي
event-types-badge-private = خاص
event-types-badge-resources = الموارد
event-types-badge-active = نشط
event-types-badge-expired = منتهي الصلاحية
event-types-badge-range-from = من { $date }
event-types-badge-range-until = حتى { $date }
event-types-send-invites = إرسال الدعوات
event-types-mode-collective = جمعي
event-types-mode-round-robin = دورة روبن
event-types-edit = تحرير
event-types-disable = تعطيل
event-types-enable = تمكين
event-types-embed = تضمين
event-types-overrides = تجاوزات
event-types-team-settings = إعدادات الفريق
event-types-invites = يدعو
event-types-view-public = عرض الصفحة العامة
event-types-view-page = عرض الصفحة
event-types-delete = حذف
event-types-delete-confirm = حذف نوع الحدث '{ $title }'؟ لا يمكن عكس ذلك.
event-types-duplicate = مكرر
event-types-duplicate-title = { $title } (نسخ)
event-types-empty = لا توجد أنواع أحداث بعد. { $link } لبدء قبول الحجوزات.
event-types-empty-link-label = أنشئ واحدًا
event-types-subtitle = يمكن للناس حجز الاجتماعات معك. انسخ رابطًا، أو قم بتضمينه على موقعك الإلكتروني.
event-types-search-placeholder = تصفية حسب العنوان أو الرابط
event-types-switch-label = قبول الحجوزات

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = جريء (Ctrl+B)
editor-italic = مائل (Ctrl+I)
editor-strikethrough = مسح
editor-code = الرمز المباشر
editor-link = إدراج الرابط (Ctrl+K)
editor-toggle-preview = تفعيل المعاينة
editor-preview = معاينة

# Host notification settings and phone verification
host-settings-heading = إشعارات الحجز
host-settings-help = اختر كيف تريد تلقي أخبار حجوزاتك. تسري هذه الإعدادات على إشعاراتك فقط.
host-settings-event = نشاط الحجز
host-settings-email = البريد الإلكتروني
host-settings-sms = SMS
host-settings-request = طلب يحتاج إلى موافقة
host-settings-confirmed = تأكيد الحجز تلقائيًا
host-settings-reminder = تذكيرات بالطلبات المعلّقة
host-settings-cancelled = إلغاء الحجز
host-settings-rescheduled = تغيير موعد الحجز
host-settings-quiet = لن تتلقى تذكيرات عبر الرسائل القصيرة بين الساعة 21:00 والساعة 08:00 حسب المنطقة الزمنية في ملفك الشخصي. قد تصلك تنبيهات أخرى عبر الرسائل القصيرة في أي وقت.
host-settings-unavailable = الرسائل القصيرة غير متاحة لحسابك.
host-settings-phone = رقم الهاتف المحمول
host-settings-send = إرسال رمز التحقق
host-settings-code = رمز من ستة أرقام
host-settings-verify = التحقق من الرقم
host-settings-verified-number = الرقم الذي تم التحقق منه ينتهي بـ { $digits }
host-settings-remove = إزالة الرقم وإيقاف الرسائل القصيرة
host-settings-reset = إلغاء التحقق
host-settings-save = حفظ إعدادات الإشعارات
host-settings-saved = تم حفظ إعدادات الإشعارات.
host-settings-sent = تم إرسال الرمز. تنتهي صلاحيته بعد 10 دقائق.
host-settings-verified = تم التحقق من الرقم. اختر التنبيهات التي تريد تلقيها عبر الرسائل القصيرة واحفظ الإعدادات.
host-settings-removed = تمت إزالة الرقم وإيقاف التنبيهات عبر الرسائل القصيرة.
host-settings-invalid = أدخل رقم هاتف محمول صالحًا مع رمز البلد.
host-settings-expired = الرمز غير صحيح أو انتهت صلاحيته. تحقق منه أو اطلب رمزًا جديدًا.
host-settings-limited = انتظر دقيقة على الأقل قبل طلب رمز جديد. يمكنك طلب خمسة رموز على الأكثر في الساعة.
host-settings-stale = تغيّر رقم هاتفك المحمول. تحقّق من إعداداتك وحاول مرة أخرى.
host-settings-failed = تعذّر إرسال الرمز. حاول مرة أخرى لاحقًا.
host-settings-text = رمز calrs هو { $code }. صالح لمدة 10 دقائق. لا تشاركه مع أحد.

# Profile and settings (templates/settings.html)

settings-page-title = الإعدادات
settings-heading = الملف الشخصي والإعدادات
settings-subtitle = ملفك الشخصي العام، ولغتك، ومنطقة التوقيت، وساعات العمل الافتراضية.
settings-public-page-label = صفحة الحجز العامة الخاصة بك
settings-copy = نسخ
settings-copied = مُنسخ!
settings-open = مفتوح
settings-avatar = أفاتار
settings-upload = تحميل
settings-remove = إزالة
settings-display-name = اسم العرض
settings-display-name-placeholder = اسمك
settings-username = اسم المستخدم
settings-username-hint = (مستخدم في رابط الحجز الخاص بك)
settings-username-pattern-title = الحروف والأرقام والشرطات بالأحرف الصغيرة فقط
settings-username-help = صفحة الحجز العامة الخاصة بك:
settings-title = العنوان
settings-title-placeholder = على سبيل المثال، مهندس برمجيات، مدير منتج
settings-title-help = مظهر على ملفك الشخصي العام وفي الشريط الجانبي.
settings-bio = بيو
settings-bio-placeholder = أخبر الناس قليلاً عن نفسك...
settings-bio-help = مظهر على صفحة الحجز العامة الخاصة بك. يدعم **الخط العريض**، *الخط المائل*، ~~الخط المتقطع~~، `الرمز`، و[الروابط](url).
settings-booking-email = بريد إلكتروني للحجز
settings-booking-email-help = سيظهر هذا البريد الإلكتروني على صفحات الحجز العامة الخاصة بك وفي إشعارات البريد الإلكتروني. اتركه فارغًا لاستخدام بريد تسجيل الدخول الخاص بك.
settings-booking-email-warning = تأكد من وجود هذا البريد الإلكتروني على مزود البريد الإلكتروني الخاص بك. إذا لم يكن موجودًا، فلن يتم تسليم الإشعارات.
settings-timezone = منطقة التوقيت
settings-timezone-help = يتم حساب قواعد توفرك وأوقات الحجز في هذا التوقيت.
settings-language = اللغة
settings-language-auto = تلقائي (الإعداد الافتراضي للمتصفح)
settings-language-help = اختر لغة واجهة المستخدم، أو اتركة على الوضع التلقائي لمتابعة إعدادات متصفحك.
settings-public-page-language = لغة صفحة الحجز العامة
settings-public-page-language-visitor = لغة كل زائر
settings-public-page-language-host = دائمًا لغتي
settings-public-page-language-help = لغة ملفك الشخصي العام وصفحات الحجز الخاصة بك، ولغة الرسائل الإلكترونية التي يتلقاها ضيوفك. يستخدم "Always my language" اللغة المختارة أعلاه.
settings-error-public-page-language = اختر لغة صفحة الحجز العامة الصالحة.
settings-dynamic-group = اسمح للآخرين بإدراجي في روابط المجموعات الديناميكية
settings-dynamic-group-help = عند تمكينه، يمكن للمستخدمين الآخرين إنشاء روابط URL لاجتماعات جماعية عشوائية تتضمنك (على سبيل المثال { $example }).
settings-lend-resource = امنح calrs وصولًا إلى تقويمي لحجز الموارد
settings-lend-resource-help = عندما يحتاج الحجز إلى حجز مورد مشترك (مختبر تجريبي، غرفة اجتماعات) يمكن لحساب التقويم الخاص بك كتابته إليه، اسمح لـ calrs باستخدام بيانات الاعتماد التقويمية المخزنة لديك لهذا الكتابة.
settings-default-availability = التوفر الافتراضي
settings-default-availability-help = ساعات العمل الافتراضية الخاصة بك. تُستخدم لروابط المجموعات الديناميكية عندما يضمك الآخرون في اجتماع.
settings-copy-to-all = نسخ إلى جميع الأيام
settings-copy-to-all-title = انسخ نوافذ اليوم الأول المفعل إلى جميع الأيام الأخرى المفعلة
settings-add-window = إضافة نافذة زمنية
settings-remove-window = إزالة النافذة
settings-save = حفظ الإعدادات
settings-appearance = المظهر
settings-card-profile = الملف الشخصي
settings-card-languages = اللغات
settings-theme-system = نظام
settings-theme-light = ضوء
settings-theme-dark = داكن

# Sign in (templates/auth/login.html)

login-page-title = تسجيل الدخول
login-heading = تسجيل الدخول
login-subtitle = تسجيل الدخول إلى حسابك calrs
login-sso = تسجيل الدخول باستخدام SSO
login-or = أو
login-email = البريد الإلكتروني
login-password = كلمة المرور
login-submit = تسجيل الدخول باستخدام البريد الإلكتروني
login-no-account = ليس لديك حساب؟ { $link }
login-register-link = سجل

# Registration (templates/auth/register.html)

register-page-title = سجل
register-heading = إنشاء حساب
register-subtitle = سجل حسابًا جديدًا calrs.
register-domains-limited = التسجيل محدود بـ: { $domains }
register-name = الاسم
register-name-placeholder = اسمك
register-email = البريد الإلكتروني
register-password = كلمة المرور
register-password-hint = (حد أدنى 12 حرفًا)
register-submit = إنشاء حساب
register-have-account = هل لديك حساب بالفعل؟ { $link }
register-signin-link = تسجيل الدخول

# Authentication errors (src/auth.rs)

auth-error-rate-limited = عدد محاولات تسجيل الدخول مرتفع جدًا. يرجى المحاولة مرة أخرى لاحقًا.
auth-error-invalid-credentials = البريد الإلكتروني أو كلمة المرور غير صال
auth-error-internal = خطأ داخلي
auth-error-registration-disabled = التسجيل معطل.
auth-error-name-length = يجب أن يتراوح اسم بين 1 و 255 حرفًا.
auth-error-email-length = يجب أن يتراوح طول البريد الإلكتروني بين 1 و 255 حرفًا.
auth-error-email-invalid = يرجى إدخال عنوان بريد إلكتروني صالح
auth-error-email-domain = مجال البريد الإلكتروني غير مسموح به
auth-error-password-length = يجب أن يكون كلمة المرور مكونة من 12 حرفًا على الأقل.
auth-error-email-taken = تم تسجيل البريد الإلكتروني بالفعل
auth-sso-linked-elsewhere = تم ربط حساب يحتوي على عنوان البريد الإلكتروني هذا بالفعل بهوية SSO أخرى. تواصل مع المسؤول.
auth-sso-local-mfa = يوجد بالفعل حساب يحتوي على عنوان البريد الإلكتروني هذا ويستخدم المصادقة الثنائية، لذا لا يمكن ربطه بـ SSO تلقائيًا. تواصل مع المسؤول.
auth-sso-no-account = لا يوجد حساب لهذا عنوان البريد الإلكتروني، ولا يتم إنشاء حسابات جديدة تلقائيًا. تواصل مع المسؤول.
auth-sso-unverified = لم يقوم مزود هويةك بالتحقق من عنوان بريدك الإلكتروني. اطلب من مسؤول التحقق منه لدى المزود، ثم حاول مرة أخرى.
auth-sso-no-email = لم يرسل مزود هوية الخاص بك عنوان بريد إلكتروني. اطلب من المسؤول مشاركته مع calrs، ثم حاول مرة أخرى.
auth-error-create-failed = فشل في إنشاء حساب

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = مصدر التقويم
source-test-sync-heading = التزامن: { $name }
source-test-heading = اختبار الاتصال
source-write-page-title = إعداد إعادة الكتابة في التقويم
source-write-back = العودة إلى لوحة التحكم
source-write-heading = إلى أين يجب أن تذهب الحجوزات؟
source-write-help = عندما يحجز شخص ما اجتماعًا معك، يمكن لـ calrs إنشاء الحدث تلقائيًا في تقويمك. اختر أي تقويم لتسجيل الحجوزات فيه لـ { $name }.
source-write-save = حفظ
source-write-skip = تخطي الآن
source-write-sync-results = نتائج التزامن

source-write-event-count =
        { $count ->
        [zero] { $count } أحداث
        [one] { $count } حدث
        [two] { $count } أحداث
        [few] { $count } أحداث
        [many] { $count } أحداث
        *[other] { $count } أحداث
    }

# Date overrides (templates/overrides.html)

overrides-page-title = تجاوزات التاريخ
overrides-heading = تجاوزات التاريخ
overrides-back-teams = العودة إلى الفرق
overrides-back-event-types = العودة إلى أنواع الأحداث
overrides-intro = أضف استثناءات محددة للتاريخ لـ { $title }.
overrides-add-heading = إضافة تجاوز جديد
overrides-date = التاريخ
overrides-type = نوع التجاوز
overrides-type-blocked = حظر اليوم بأكمله
overrides-type-custom = الساعات المخصصة
overrides-start-time = وقت البدء
overrides-end-time = وقت النهاية
overrides-add-submit = إضافة التجاوز
overrides-existing = التجاوزات الموجودة
overrides-badge-blocked = محظور
overrides-badge-custom = الساعات المخصصة
overrides-delete = حذف
overrides-delete-confirm = حذف هذا التجاوز؟
overrides-empty = لا توجد تواريخ تتجاوزها بعد.<br>استخدم النموذج أعلاه لحظر تواريخ محددة (العطلات، أيام الإجازة) أو تعيين ساعات مخصصة.

# Public team page (templates/team_profile.html)

team-profile-subtitle = اختر نوع حدث لحجز موعد.
team-profile-empty = لا توجد أنواع أحداث متاحة بعد.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = حل المشاكل
troubleshoot-empty = لم يتم العثور على أنواع أحداث. { $link } لبدء استكشاف توفر المشكلات.
troubleshoot-empty-link-label = أنشئ واحدًا
troubleshoot-subtitle = انظر لماذا تكون الفترات الزمنية متاحة أو محجوبة لـ { $title }.
troubleshoot-buffer-before = { $duration } مخزن مؤقت قبل
troubleshoot-buffer-after = { $duration } مخزن مؤقت بعد ذلك
troubleshoot-min-notice = { $duration } إشعار
troubleshoot-blocked-override = تم حظره بسبب تجاوز التاريخ (إجازة يومية)
troubleshoot-custom-hours-active = تجاوز الساعات المخصصة نشط (يستبدل القواعد الأسبوعية)
troubleshoot-microsoft-not-ready = تقويم مايكروسوفت الخاص بك لم يكتمل عملية التزامن الأولى: يظهر كل مرة مشغولًا حتى يكتمل. انظر مصادر التقويم.
troubleshoot-legend-available = متاح
troubleshoot-legend-calendar-event = حدث تقويمي
troubleshoot-legend-booking = الحجز
troubleshoot-legend-resource = الموارد مشغولة
troubleshoot-legend-outside = الساعات الخارجية
troubleshoot-legend-buffer = التحجيز / إشعار الحد الأدنى
troubleshoot-blocked-slots = المقاعد المحجوزة
troubleshoot-none-date-blocked = تم حظر هذا التاريخ بسبب تجاوز التوافر (يوم إجازة). لا توجد أماكن متاحة.
troubleshoot-none-custom-hours = تم تجاوز الساعات المخصصة بشكل نشط ولكن لا توجد نوافذ متطابقة. تحقق من إعدادات التجاوز الخاصة بك.
troubleshoot-none-no-rules = لا توجد قواعد توفر لهذا اليوم من الأسبوع. هذا النوع من الأحداث غير قابل للحجز في { $date }.
troubleshoot-none-all-bookable = لا توجد أماكن محجوزة خلال ساعات التوفر. جميع الأوقات قابلة للحجز.
troubleshoot-label-outside = التوافر الخارجي
troubleshoot-label-available = متاح
troubleshoot-label-min-notice = إشعار أدنى ({ $duration })
troubleshoot-label-beyond-horizon = ما وراء حدود الحجز ({ $days } أيام)
troubleshoot-label-outside-date-range = خارج نطاق التواريخ القابلة للحجز
troubleshoot-label-buffer = مخزن مؤقت ({ $duration })
troubleshoot-label-resource-busy = الموارد مشغولة: { $names }
troubleshoot-detail-around = حول: { $label }
troubleshoot-detail-around-booking = حول: { $guest } حجز
troubleshoot-reason-calendar-event = حدث في التقويم: { $label }
troubleshoot-reason-booking = الحجز: { $label }

# Invite management (templates/invite_form.html)

invites-heading = يدعو
invites-back-teams = العودة إلى الفرق
invites-back-event-types = العودة إلى أنواع الأحداث
invites-intro = أرسل روابط الدعوة لـ { $title }
invites-capped = <strong>تم تقييد الإدخال عند { $max } مستلم لكل إرسال.</strong> أرسل الباقي في دفعة أخرى.
invites-failed-hint = تحقق من سجلات الخادم للحصول على التفاصيل.
invites-quick-link = رابط سريع
invites-quick-link-help = قم بإنشاء رابط واحد الاستخدام وانسخه إلى لوحة المفاتيح الخاصة بك.
invites-get-link = احصل على الرابط
invites-or-email = أو أرسل عبر البريد الإلكتروني
invites-recipients = المستلمون
invites-recipients-hint = (بريد إلكتروني واحد لكل سطر، بحد أقصى { $max })
invites-message = رسالة شخصية
invites-message-hint = (اختياري، مرسل إلى كل المستلمين)
invites-message-placeholder = أتطلع إلى عرض عرض تجريبي لك...
invites-expires-in = ينتهي الصلاحية في
invites-expires-days = { $days } days
invites-expires-never = أبدًا
invites-allow-multiple = السماح بحجزات متعددة لكل مستلم
invites-send = إرسال الدعوات
invites-sent-heading = تم إرسال الدعوات
invites-badge-expired = منتهي الصلاحية
invites-badge-used = مستخدم
invites-badge-active = نشط
invites-sent-by = تم الإرسال بواسطة { $name }
invites-uses = { $used }/{ $max } يستخدم
invites-expires-at = ينتهي الصلاحية { $date }
invites-copy-link = نسخ الرابط
invites-delete = حذف
invites-delete-confirm = حذف هذا الدعوة؟
invites-empty = لم يتم إرسال أي دعوات بعد. استخدم النموذج أعلاه لإرسال رابط الحجز إلى شخص ما.
invites-js-generating = توليد...
invites-js-copied = مُنسخ!
invites-js-error = خطأ

invites-sent-count =
        { $count ->
        [zero] تم إرسال { $count } دعوات.
        [one] تم إرسال دعوة { $count }.
        [two] تم إرسال { $count } دعوات.
        [few] تم إرسال { $count } دعوات.
        [many] تم إرسال { $count } دعوات.
        *[other] تم إرسال { $count } دعوات.
    }

invites-skipped-invalid =
        { $count ->
        [zero] تم تخطي { $count } صفوف غير صالحة:
        [one] تم تخطي { $count } صف غير صالح:
        [two] تم تخطي { $count } صفوف غير صالحة:
        [few] تم تخطي { $count } صفوف غير صالحة:
        [many] تم تخطي { $count } صفوف غير صالحة:
        *[other] تم تخطي { $count } صفوف غير صالحة:
    }

invites-skipped-duplicate =
        { $count ->
        [zero] تم تخطي { $count } صفوف مكررة:
        [one] تم تخطي الصف المكرر { $count }:
        [two] تم تخطي { $count } صفوف مكررة:
        [few] تم تخطي { $count } صفوف مكررة:
        [many] تم تخطي { $count } صفوف مكررة:
        *[other] تم تخطي { $count } صفوف مكررة:
    }

invites-failed =
        { $count ->
        [zero] { $count } يدعو الفشل (DB أو SMTP):
        [one] { $count } فشل الدعوة (DB أو SMTP):
        [two] { $count } يدعو الفشل (DB أو SMTP):
        [few] { $count } يدعو الفشل (DB أو SMTP):
        [many] { $count } يدعو الفشل (DB أو SMTP):
        *[other] { $count } يدعو الفشل (DB أو SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = تحرير مصدر التقويم
source-form-title-add = إضافة التقويم
source-form-heading-edit = تحرير مصدر التقويم
source-form-heading-add = ربط تقويم
source-form-subtitle-edit = قم بتحديث الاتصال. اترك كلمة المرور فارغة للحفاظ على كلمة المرور الحالية. بعد تغيير عنوان URL أو اسم المستخدم، قم بتشغيل عملية التزامن لتحديث قائمة التقويم المكتشفة.
source-form-subtitle-add = قم بتوصيل خادم CalDAV أو Microsoft Exchange (EWS) بحيث يمكن لـ calrs التحقق من التوافر عندما يحجز الضيوف الاجتماعات.
source-form-server-title = خادم CalDAV أو Exchange
source-form-backend = الخلفية
source-form-preset = إعداد مسبق
source-form-connect-google = الاتصال بحساب Google
source-form-google-unavailable = تقويم جوجل غير متاح. تواصل مع المسؤولك.
source-form-name = اسم العرض
source-form-name-placeholder = تقويمي
source-form-url-caldav = عنوان URL لـ CalDAV
source-form-url-ews = عنوان URL لنقطة النهاية الخاصة بـ EWS
source-form-username = اسم المستخدم
source-form-password = كلمة المرور
source-form-password-keep = اترك فارغًا للحفاظ على الموجود
source-form-password-placeholder = كلمة مرور التطبيق أو كلمة مرور الحساب
source-form-skip-test = تجاوز اختبار الاتصال
source-form-skip-test-help = استخدم هذا إذا تعطل الاختبار (وهو شائع في بعض إعدادات BlueMind/Zimbra). يمكنك اختبار الاتصال لاحقًا.
source-form-save = حفظ التغييرات
source-form-add = إضافة مصدر التقويم
source-form-help-google-configured = انقر على الزر أدناه لتفويض calrs للوصول إلى تقويم Google الخاص بك.
source-form-help-google-unconfigured = لم يتم تكوين تكامل تقويم جوجل بعد. اطلب من مسؤول النظام الخاص بك إعداد بيانات الاعتماد الخاصة بـ Google OAuth2 في لوحة الإدارة.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — استخدم نقطة نهاية DAV لخادم BlueMind الخاص بك.<br> عادةً: <code>https://mail.yourcompany.com/dav/</code><br> اسم المستخدم هو <strong>عنوان بريدك الإلكتروني</strong> (مثل <code>alice@yourcompany.com</code>)، وليس اسم تسجيل الدخول فقط.<br> إذا تعطل اختبار الاتصال، حدد "تجاوز اختبار الاتصال" وحاول المزامنة مباشرة.
source-form-help-nextcloud = <strong>Nextcloud</strong> — استخدم جذر WebDAV، وليس عنوان URL محددًا للتقويم.<br> عادةً:<code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — استخدم بريدك الإلكتروني الكامل في مسار الرابط.<br> مثال:<code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> استخدم كلمة مرور محددة للتطبيق (الإعدادات &rarr; الخصوصية والأمان &rarr; التكاملات).
source-form-help-icloud = <strong>iCloud</strong> — استخدم <code>https://caldav.icloud.com/</code><br> تحتاج إلى كلمة مرور محددة للتطبيق من <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (الأمان &rarr; كلمات المرور المحددة للتطبيق).
source-form-help-zimbra = <strong>Zimbra</strong> — استخدم نقطة نهاية DAV لخادم Zimbra الخاص بك.<br> عادةً:<code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — استخدم نقطة نهاية SOGo DAV.<br> عادةً:<code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — استخدم عنوان URL الجذر للخادم.<br> عادةً:<code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: استخدم نقطة نهاية DAV لخادم Baikal الخاص بك.<br> عادةً:<code>https://cal.example.com/dav.php/</code>
source-form-help-kerio = <strong>Kerio Connect</strong>: استخدم عنوان CalDAV لخادم Kerio Connect.<br> عادةً ما يكون <code>https://mail.example.com/caldav/</code><br> يعرض Kerio كل التقاويم التي تشترك فيها. بعد إضافة المصدر، اختر ما تريد مزامنته باستخدام زر <em>التقاويم</em>.
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. استخدم نقطة النهاية SOAP:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> اسم المستخدم هو بريد البريد الإلكتروني للمكتب؛ يجب أن يقبل كلمة المرور HTTP Basic عبر TLS (قم بتفعيلها في مكتب البريد الخلفي إذا كان المستأجر الخاص بك غير مفعل Basic).<br> تأكد أيضًا من اختيار <strong>Microsoft Exchange (EWS)</strong> في القائمة المنسدلة للواجهة الخلفية أعلاه.
source-form-help-google = <strong>تقويم جوجل</strong>: الاتصال عبر OAuth2. لا حاجة إلى كلمة مرور.<br>
source-form-help-other = أدخل عنوان URL الجذري <strong>DAV الخاص بخادم CalDAV</strong> — وليس تقويمًا محددًا أو رابطًا عامًا.<br> calrs سيكتشف تقويماتك تلقائيًا عبر PROPFIND (RFC 4791).

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = جريء
editor-italic-short = مائل
editor-link-short = إدراج الرابط

# Team creation (templates/team_form.html)

team-form-heading = فريق جديد
team-form-name = اسم الفريق
team-form-name-placeholder = الهندسة
team-form-slug = معرّف الرابط
team-form-slug-hint = (معرف مناسب لـ URL)
team-form-slug-pattern-title = الحروف والأرقام والشرطات بالأحرف الصغيرة فقط
team-form-description = الوصف
team-form-optional = (اختياري)
team-form-description-placeholder = ماذا يتعلق هذا الفريق...
team-form-description-help = موضح في صفحة الفريق. يدعم **الخط العريض**، *الخط المائل*، و [الروابط](url).
team-form-visibility = الرؤية
team-form-public = عام
team-form-private = خاص
team-form-visibility-help = تتلقى الفرق الخاصة رمز دعوة للمشاركة. تكون الفرق العامة مرئية على صفحة ملف الفريق.
team-form-members = الأعضاء
team-form-members-help = سيتم إضافةك كمسؤول فريق تلقائيًا. أضف المستخدمين الأفراد أو اربط مجموعات OIDC.
team-form-search-placeholder = البحث عن المستخدمين أو المجموعات...
team-form-search-users = المستخدمون
team-form-search-groups = مجموعات OIDC
team-form-you = (أنت)
team-form-submit = إنشاء فريق

# Team settings (templates/team_settings.html)

team-settings-page-title = الإعدادات
team-settings-subtitle = إعدادات الفريق: يمكن لإدارة الفريق تعديل هذه الإعدادات.
team-settings-public-url = عنوان URL العام
team-settings-public-url-help = يمكن لأي شخص الحجز عبر هذا الرابط.
team-settings-invite-link = رابط الدعوة
team-settings-invite-link-help = شارك هذا الرابط لإعطاء الناس الوصول إلى صفحة الحجز الخاصة بهذه المجموعة الخاصة.
team-settings-avatar = بطاقة تعريف الفريق
team-settings-profile = الملف الشخصي
team-settings-description-placeholder = أخبر الناس عن هذا الفريق...
team-settings-description-help = معروض على صفحة الحجز العامة للفريق. يدعم **الخط العريض**، *الخط المائل*، و [الروابط](url).
team-settings-visibility-help = تُدرج الفرق العامة على صفحة ملف الفريق. تتطلب الفرق الخاصة رابط دعوة للوصول.
team-settings-members-help = إدارة من ينتمي إلى هذه المجموعة. إضافة المستخدمين الأفراد أو ربط مجموعات OIDC للمزامنة التلقائية.
team-settings-time-off-help = إجازة الأعضاء المخطط لها، الموضحة في منطقة التوقيت الخاصة بك، { $timezone }. تظل ملاحظاتهم خاصة.
team-settings-role-member = عضو
team-settings-role-admin = إدارة
team-settings-oidc-group = مجموعة OIDC
team-settings-remove = إزالة
team-settings-save = حفظ التغييرات
team-settings-danger-zone = منطقة الخطر
team-settings-danger-help = حذف هذا الفريق بشكل دائم. ستتم إزالة أنواع الأحداث من الارتباط (ولن يتم حذفها). لا يمكن التراجع عن ذلك.
team-settings-delete = حذف هذه المجموعة
team-settings-delete-confirm = حذف الفريق '{ $name }'؟ لا يمكن عكس ذلك.

# Event type form (templates/event_type_form.html)

etf-heading-edit = تحرير نوع الحدث
etf-heading-new = نوع الحدث الجديد
etf-disabled-banner = هذا النوع من الأحداث معطل، لذا لا يمكن لأي شخص حجزها بعد.
etf-team = فريق
etf-team-hint = (اختياري - اترك فارغًا لنوع الحدث الشخصي)
etf-team-personal = شخصي
etf-scheduling-mode = وضع الجدولة
etf-mode-round-robin = الدورة المفتوحة - تعيين إلى عضو متاح واحد
etf-mode-collective = مجمع — يجب أن يكون جميع الأعضاء متاحين
etf-scheduling-mode-help = يُخصص نظام الـ Round Robin لعضو متاح واحد (الأقل انشغالًا أولاً). يتطلب النظام الجماعي أن يكون جميع الأعضاء متاحين في نفس الوقت.
etf-title = العنوان
etf-title-placeholder = مكالمة تعريفية لمدة 30 دقيقة
etf-slug = معرّف الرابط
etf-slug-placeholder = تم إنشاؤه تلقائيًا من العنوان
etf-description-placeholder = اتصال تمهيدي سريع لمناقشة...
etf-description-help = موضح في صفحة الحجز. يدعم **الخط العريض**، *الخط المائل*، و [الروابط](url).
etf-include-description-in-calendar = تضمين وصف نوع الاجتماع في دعوات التقويم
etf-location = الموقع
etf-location-link = مكالمة فيديو (عنوان URL ثابت)
etf-location-jitsi = جيتسي (غرفة تم إنشاؤها تلقائيًا)
etf-location-webhook = webhook (مزود مخصص)
etf-location-phone = هاتف
etf-location-in-person = شخصيًا
etf-location-custom = مخصص
etf-location-details = التفاصيل
etf-location-details-placeholder = https://meet.example.com/my-room
etf-pattern-placeholder = اترك فارغًا لاستخدام النمط الافتراضي للمنظمة
etf-duration = المدة (الدقائق)
etf-slot-interval = فاصل المواعيد (بالدقائق)
etf-slot-interval-placeholder = نفس المدة
etf-slot-interval-help = كم مرة تبدأ الجداول الزمنية؟ اترك الخانة فارغة لتطابق المدة.
etf-required-members = الأعضاء المطلوبين
etf-required-members-help = يجب أن يكون جميع الأعضاء الذين تم التحقق منهم متاحين لتقديم موعد. قم بإلغاء التحقق من الأعضاء الذين ترغب في استبعادهم (ستتم تجاهل توفرهم).
etf-member-priority = الأولوية للأعضاء
etf-member-priority-help = يتم تخصيص الحجوزات للأعضاء ذوي الأولوية الأعلى أولاً عند توفرها. نفس الأولوية = يتم التوازن من خلال عدد الحجوزات الأخيرة.
etf-member-timezone-title = منطقة التوقيت للمنضمين. يتم تفسير ساعات عملهم الشخصية في هذه المنطقة الزمنية.
etf-priority-high = عالي
etf-priority-medium = متوسط
etf-priority-low = منخفض
etf-section-availability = التوفر
etf-timezone-help = يتم تفسير الساعات أدناه في هذا التوقيت المحلي. بالنسبة لأنواع الأحداث الجماعية، اختر التوقيت المحلي للعمل الخاص بالفريق (وليس بالضرورة توقيت المبدع).
etf-reset-default = إعادة الضبط إلى الإعدادات الافتراضية
etf-reset-default-title = استبدل هذه الساعات بتوفر ملفك الشخصي الافتراضي
etf-availability-prefilled = تم تعبئته مسبقًا من { $link }. يمكنك تجاوزه هنا لنوع الحدث هذا.
etf-availability-prefilled-link = التوفر الافتراضي
etf-section-buffers = المحاصرات وإشعار
etf-buffer-before = وقت فاصل قبل الموعد (بالدقائق)
etf-buffer-after = وقت فاصل بعد الموعد (بالدقائق)
etf-min-notice = إشعار الحد الأدنى
etf-min-notice-help = كم من الوقت يجب أن يحجز شخص ما مسبقًا.
etf-section-limits = حدود الحجز
etf-first-slot-only = فتحة واحدة يوميًا
etf-first-slot-only-help = اعرض فقط أقدم وقت متاح كل يوم.
etf-freq-limit = حد من وتيرة الحجز
etf-freq-limit-help = حدد عدد المرات التي يمكن حجز هذا الحدث فيها لكل فترة.
etf-add-limit = إضافة حد
etf-section-options = خيارات الحجز
etf-requires-confirmation = يتطلب تأكيدًا
etf-requires-confirmation-help = ستكون الحجوزات معلقة حتى تقوم بالموافقة عليها من لوحة التحكم.
etf-sms = إشعارات الرسائل القصيرة
etf-sms-off = مغلق، لا يتم طلب رقم الهاتف
etf-sms-optional = اختياري، يمكن للضيوف ترك رقم
etf-sms-required = مطلوب، يجب على الضيوف ترك رقم
etf-sms-help = يرسل الرسائل النصية للضيف عندما يتم تأكيد حجزهم أو نقله أو إلغاؤه أو عندما يبدأ، بالإضافة إلى البريد الإلكتروني. الضيوف الذين يتركون الحقل فارغًا لا يتلقون أي رسائل نصية. يتطلب بوابة رسائل نصية في { $link }.
etf-admin-panel-link = لوحة الإدارة
etf-additional-guests = الضيوف الإضافيون
etf-guests-none = لا يمكن للضيوف إضافة الآخرين
etf-additional-guests-help = سمح للشخص الذي يقوم بالحجز بدعوة الحضور الإضافيين الذين سيحصلون على دعوة التقويم.
etf-default-view = عرض التقويم الافتراضي
etf-view-month = الشهر - شبكة التقويم مع قائمة الأماكن المتاحة
etf-view-week = الأسبوع - أعمدة لمدة 7 أيام مع فترات زمنية
etf-view-column = العمود — الأيام المدرجة مع فتحات متداخلة
etf-view-week-short = أسبوع
etf-view-column-short = عمود
etf-default-view-help = المنظر الذي يراه الضيوف بشكل افتراضي. يمكنهم تغيير المناظر في أي وقت.
etf-conflict-calendars = تقويمات النزاعات
etf-conflict-calendars-help = حدد التقاويم التي تريد التحقق منها من وجود تعارضات. إذا لم يتم تحديد أي منها، سيتم التحقق من التقاويم المشغولة لديك، مما يستبعد التقاويم التي شاركها معك الزملاء: حدد كل تقويم يجب حظره، بما في ذلك التقاويم المشتركة.
etf-no-resources = لم يتم تكوين أي موارد مشتركة بعد. أضف واحدة (مختبر تجريبي، غرفة اجتماعات) في { $link } لتطلبها هنا.
etf-section-access = الوصول والتنبيهات
etf-visibility-public = عام — مرئي في ملفك الشخصي
etf-visibility-internal = داخلي - يمكن لأي زميل إنشاء روابط الدعوة
etf-visibility-private = خاص - رابط الدعوة فقط
etf-visibility-help = يتحكم في من يمكنه رؤية وحجز هذا النوع من الأحداث.
etf-vis-internal = داخلي
etf-reminder = تذكير بالحجز
etf-reminder-none = لا تذكير
etf-reminder-help = أرسل بريدًا إلكترونيًا تذكيريًا لك ولضيفك قبل الاجتماع.
etf-guest-footer = تذييل البريد الإلكتروني
etf-guest-footer-placeholder = على سبيل المثال، أسئلة؟ الهاتف: +1 555 0100.
etf-guest-footer-help = يتم إضافته في نهاية كل بريد إلكتروني يتلقاه الضيف بشأن هذا الحجز، بلغة كل منها. ويستبدل التذييل الافتراضي الذي يحدده المسؤول. بخط عريض، ومائل، وروابط فقط.
etf-dynamic-group = رابط المجموعة الديناميكي
etf-dynamic-group-help = أنشئ رابط اجتماع طارئ يتحقق من التوافر لك وللمستخدمين الآخرين.
etf-dynamic-group-search = ابحث عن مستخدم لإضافته...
etf-dynamic-group-note = يتم عرض المستخدمين فقط الذين يسمحون بروابط المجموعة الديناميكية.
etf-dynamic-group-url = رابط URL للرابط الجماعي
etf-watcher-teams = فرق المشاهدين
etf-watcher-teams-help = سيتم إبلاغ الفرق المختارة عند إجراء الحجوزات. يمكن للأعضاء المطالبة بالحجوزات للانضمام كحضور.
etf-watcher-team-locked = ليس من فريقك، لذا يبقى متصلاً
etf-watcher-team-private = فريق خاص
etf-save = حفظ التغييرات
etf-create = إنشاء نوع الحدث
etf-js-loading = تحميل...
etf-js-no-default = لا يوجد إعدادات افتراضية
etf-js-reset-done = إعادة تعيين!
etf-js-error = خطأ
etf-js-remove-limit = إزالة الحد
etf-period-day = في اليوم الواحد
etf-period-week = في الأسبوع
etf-period-month = شهريًا
etf-period-year = سنويًا

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = لا توجد أيام محددة
etf-hint-every-day = كل يوم
etf-fmt-day-one = %1 يوم
etf-fmt-day-other = %1 أيام
etf-fmt-hours = %1h
etf-fmt-minutes = %1دقيقة
etf-hint-buffer-both = %1دقيقة قبل، %2دقيقة بعد
etf-hint-buffer-before = %1min مخزن قبل
etf-hint-buffer-after = %1مخزن مؤقت بعد
etf-hint-notice = إشعار %1
etf-hint-no-buffers = لا مخزونات، احجز في أي وقت
etf-hint-max = الحد الأقصى %1
etf-hint-period-day = /يوم
etf-hint-period-week = /أسبوع
etf-hint-period-month = /شهر
etf-hint-period-year = /سنة
etf-hint-no-limits = لا حدود
etf-hint-confirmation-required = تأكيد مطلوب
etf-hint-auto-confirmed = تم تأكيده تلقائيًا
etf-hint-extra-guests-one = حتى %1 ضيف إضافي
etf-hint-extra-guests-other = حتى %1 ضيوف إضافيين
etf-hint-view = %1 عرض
etf-hint-reminder = تذكير %1 قبل
etf-hint-no-reminder = لا تذكير

etf-guests-up-to =
        { $count ->
        [zero] حتى { $count } ضيف إضافي
        [one] حتى { $count } ضيف إضافي
        [two] حتى { $count } ضيف إضافي
        [few] حتى { $count } ضيف إضافي
        [many] حتى { $count } ضيف إضافي
        *[other] حتى { $count } ضيف إضافي
    }

etf-reminder-hours =
    { $count ->
        [zero] قبل { $count } ساعات
        [one] قبل { $count } ساعة
        [two] قبل { $count } ساعات
        [few] قبل { $count } ساعات
        [many] قبل { $count } ساعات
        *[other] قبل { $count } ساعات
    }

etf-reminder-days =
        { $count ->
        [zero] { $count } أيام قبل
        [one] { $count } يوم قبل
        [two] { $count } أيام قبل
        [few] { $count } أيام قبل
        [many] { $count } أيام قبل
        *[other] { $count } أيام قبل
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = إنشاء نوع حدث <strong>عام</strong> — يمكن لأي شخص لديه الرابط الحجز.
etf-preset-private = إنشاء نوع حدث <strong>خاص</strong> — يمكن للأشخاص الذين تدعوهم فقط الحجز.
etf-preset-internal = إنشاء نوع حدث <strong>داخلي</strong> — يمكن لأي زميل مشاركة رابط الحجز.
etf-preset-team = إنشاء نوع حدث <strong>team</strong> - يتم توزيع الحجوزات بين أعضاء الفريق.
etf-pattern-hint = تجاوز النمط اختياري. الرموز: <code>{"{"}username{"}"}</code>، <code>{"{"}event{"}"}</code>، <code>{"{"}date{"}"}</code>، <code>{"{"}random{"}"}</code>. اترك فارغًا لاستخدام الإعدادات الافتراضية للمنظمة التي قام بإعدادها المسؤول.
etf-pattern-random-warning = لا يحتوي هذا النمط على رمز عشوائي <code>{"{"}random{"}"}</code>. ستشارك حجوزتان من هذا النوع من الأحداث في نفس اليوم نفس الغرفة ويمكن للضيف الثاني الدخول إلى اجتماع الضيف الأول. استخدم الغرف المستقرة فقط إذا كان هذا ما تريده.
etf-webhook-hint = يتم استرجاع عنوان URL للقاءات حسب الحجز من webhook الذي تم إعداده بواسطة مسؤول تحت Admin &rarr; Meeting webhook. لا حاجة إلى عنوان URL هنا.

# Admin panel (templates/admin.html)

admin-page-title = إدارة
admin-action-refused = تم رفض الإجراء:
admin-error-last-admin = هذا هو آخر مسؤول مفعل. قم بالترويج أو تمكين مسؤول آخر أولاً.
admin-logo = شعار الشركة
admin-logo-help = معروض على صفحات الحجز العامة. PNG، JPEG، GIF أو WebP، بحد أقصى 2 ميجابايت.
admin-logo-light = موضوع خفيف
admin-logo-dark = موضوع مظلم
admin-logo-dark-help = اختياري. يظهر عندما يستخدم الزائر النمط الداكن؛ وبدونه يتم استخدام الشعار الخفيف في كلا النمطين.
admin-logo-refused = لم يتم حفظ الشعار. قم بتحميل صورة PNG أو JPEG أو GIF أو WebP بحجم لا يتجاوز 2 ميجابايت.
admin-favicon = الفايكون
admin-favicon-help = معروض في علامات التبويب والمواقع المرجعية في المتصفح. موصى به: صورة PNG مربعة بحجم لا يقل عن 32×32 بكسل، بحد أقصى 512 كيلوبايت. بدون واحدة، تُعرض سلطعون calrs.
admin-favicon-refused = لم يتم حفظ favicon. قم بتحميل صورة PNG أو JPEG أو GIF أو WebP بحجم لا يتجاوز 512 كيلوبايت.
admin-favicon-saved = تم حفظ أيقونة الموقع.
admin-upload-save-failed = لم يتمكن الملف من الكتابة إلى دليل بيانات الخادم. يحتوي سجل الخادم على التفاصيل.

# User and team avatar uploads (#307)
avatar-upload-refused = لم يتم حفظ الصورة. قم بتحميل صورة PNG أو JPEG أو GIF أو WebP بحجم لا يتجاوز 2 ميجابايت.
avatar-upload-save-failed = لم يتم حفظ الصورة على الخادم. حاول مرة أخرى لاحقًا، أو اطلب من مسؤولك التحقق من سجل الخادم.
admin-company-link = رابط الشركة
admin-company-link-help = ترتبط الروابط في الشعار بهذا الرابط على صفحات الحجز العامة. اتركها فارغة بدون رابط.
admin-theme = الموضوع
admin-theme-help = اختر موضوع لون لجميع الصفحات. مفتاح التشغيل/الإيقاف الداكن/الضوء منفصل؛ وتتكيف الموضوعات مع كلا الوضعين.
admin-theme-default = افتراضي
admin-theme-default-desc = أزرق نظيف
admin-theme-nord-desc = الضباب القطبي
admin-theme-dracula-desc = أرجواني داكن
admin-theme-gruvbox-desc = دافئ على الطراز rétro
admin-theme-solarized-desc = كلاسيكي إيثان
admin-theme-tokyo-desc = مشهد حضري نيون
admin-theme-custom = مخصص
admin-theme-custom-desc = ألوانك
admin-custom-colors = الألوان المخصصة
admin-color-accent = لهجة
admin-color-accent-hover = تلميح التمييز
admin-color-bg = الخلفية
admin-color-surface = سطح
admin-color-text = نص
admin-save-theme = حفظ الموضوع
admin-users = المستخدمون
admin-user-filter = تصفية حسب الاسم أو البريد الإلكتروني...
admin-badge-admin = إدارة
admin-badge-disabled = معطّل
admin-impersonate = تظاهر
admin-demote = إضعاف
admin-promote = الترويج
admin-disable = تعطيل
admin-enable = تمكين
admin-delete = حذف
admin-no-users-match = لا يوجد مستخدمون يتطابقون مع مرشحك.
admin-no-users = لا يوجد مستخدمون بعد.
admin-groups = المجموعات
admin-group-filter = تصفية حسب اسم المجموعة...
admin-group-name = اسم المجموعة
admin-weight = الوزن:
admin-no-groups-match = لا توجد مجموعات تطابق مرشحك.
admin-no-groups = لم يتم تزامن المجموعات بعد. يتم تزامن المجموعات تلقائيًا من مزود OIDC الخاص بك.
admin-auth-settings = إعدادات المصادقة
admin-registration-enabled = تم تمكين التسجيل
admin-allowed-domains = نطاقات البريد الإلكتروني المسموح
admin-allowed-domains-hint = (مفصولة بفواصل، اترك فارغًا لأي شيء)
admin-save-auth = حفظ إعدادات المصادقة
admin-system-settings = إعدادات النظام
admin-base-url = عنوان URL الأساسي
admin-base-url-help = الرابط العام لهذه النسخة. يُستخدم لإعادة توجيه OIDC والروابط في رسائل البريد الإلكتروني (الموافقة/الرفض، الإلغاء، التذكيرات).
admin-private-hosts = قائمة الموافقة للمضيفين الخاصين
admin-private-hosts-help = مسموح بأسماء المضيفين المفصولة بفواصل للتحويل إلى عناوين IP خاصة/محجوزة لمصادر CalDAV/EWS (إلغاء تفعيل حماية SSRF). أضف فقط المضيفين الذين تتحكم فيهم (على سبيل المثال، خادم تقويم على نفس شبكة Docker). اتركها فارغة للحفاظ على تفعيل الحماية لجميع المضيفين.
admin-trusted-proxies = الوكلاء الموثوق بهم
admin-trusted-proxies-help = العناوين أو نطاقات CIDR للمحولات العكسية التي يُعتقد أن رأس X-Forwarded-For الخاص بها يُستخدم عند تمييز العملاء لتحديد حدود المعدل. اتركها فارغة للقيم الافتراضية (النطاقات المحلية الفريدة والمتصلة بالشبكة: محول على نفس المضيف أو شبكة Docker). أدخل none عندما يتم الوصول إلى calrs مباشرةً، بحيث لا يتمكن العميل من المطالبة بعنوان آخر.
admin-trusted-proxies-everyone = المحولات الموثوقة: "{ $entry }" ستثق بكل عنوان، لذا يمكن لأي عميل الادعاء بأنه أي شخص. بدلاً من ذلك، قم بإدراج عنوان أو نطاق المحول الخاص بك.
admin-trusted-proxies-invalid = المحولات الموثوقة: "{ $entry }" ليست عنوان IP أو نطاق CIDR.
admin-german-formal = الصيغة الألمانية للعنوان
admin-german-formal-du = غير رسمي (du)
admin-german-formal-sie = رسمي (Sie)
admin-german-formal-help = كيف تُستخدم صفحات البريد الإلكتروني لعرض عناوين الزوار الذين يطلب متصفحهم اللغة الألمانية. يحتفظ المستخدمون الذين اختاروا لغة في الملف الشخصي والإعدادات بلغتهم الخاصة.
admin-unset-env = قم بإلغاء تعيين متغير البيئة لتعديل هذا من هنا.
admin-save-system = حفظ إعدادات النظام
admin-status = الحالة:
admin-status-enabled = مُمكّن
admin-status-disabled = معطّل
admin-status-disabled-paren = (معطل)
admin-status-configured = مُهيأ
admin-status-not-configured = غير مُهيأ
admin-via-environment = (عبر البيئة)
admin-issuer = المصدر:
admin-client-id = معرف العميل:
admin-instance = النسخة:
admin-oidc-settings = إعدادات OIDC
admin-oidc-enabled = تم تمكين OIDC
admin-issuer-url = رابط الناشر
admin-client-id-label = معرف العميل
admin-client-secret = سر العميل
admin-keep-current-hint = (اترك فارغًا للحفاظ على الحالة الحالية)
admin-keep-current-set-hint = (اترك فارغًا للحفاظ على الوضع الحالي، مضبوط حاليًا)
admin-keep-unchanged = اترك فارغًا للحفاظ على عدم التغيير
admin-oidc-auto-register = تسجيل المستخدمين الجدد تلقائيًا من OIDC
admin-save-oidc = حفظ إعدادات OIDC
admin-google = تقويم جوجل (OAuth2)
admin-save-google = حفظ إعدادات Google OAuth2
admin-captcha = كابتشا
admin-instance-url = عنوان URL للنظام
admin-site-key = مفتاح الموقع
admin-secret = سري
admin-widget-url = عنوان URL لبرمجة الويدجت
admin-widget-url-help = استبدال إذا تم حظر CDN. تتأثر التغييرات فورًا بعد الحفظ.
admin-wasm-url = عنوان URL لـ Widget WASM
admin-wasm-url-help = من أين يتم تحميل الوحدة النمطية محللها. قم بتعيينها إلى ملف WASM الذي يخدمه خادم Cap للحفاظ على منع صفحات الحجز من الاتصال بـ cdn.jsdelivr.net. اتركها فارغة للافتراضي.
admin-captcha-wasm-url-invalid = يجب أن يكون عنوان URL الخاص بالويدجت WASM هو عنوان URL مطلق http(s).
admin-captcha-disable-help = اترك عنوان URL للجلسة، ومفتاح الموقع، والكلمة السرية فارغة لتعطيل التحقق من صحة الصورة (captcha) على صفحات الحجز.
admin-save-captcha = حفظ إعدادات الكابتشا
admin-resources = الموارد
admin-resources-help = الموارد القابلة للحجز المشتركة (مختبر تجريبي، غرف اجتماعات) مدعومة بتغذية من التقويم. يتم إرفاق الحجوزات بكتل الموارد المشغولة بأنواع الأحداث.
admin-resource-stats = تم تخزين الأحداث: { $events } &middot; مرتبطة بنوع(ات) حدث(ات) { $attached }.
admin-never = أبدًا
admin-resource-sync-failed = (فشل المحاولة الأخيرة: { $error })
admin-writeback-enabled = إعادة الكتابة: مفعل ({ $via })
admin-writeback-readonly = إعادة الكتابة: للقراءة فقط
admin-teams-allowed = الفرق المسموح بها:
admin-teams-allowed-none = لا شيء (المسؤولون العالميون فقط)
admin-sync-now = تزامن الآن
admin-test-write = كتابة الاختبار
admin-delete-resource-confirm = حذف هذا المورد؟ ستتوقف أنواع الأحداث التي تستخدمه عن التحقق منه.
admin-name = الاسم
admin-name-help = اترك فارغًا لاسترجاع الاسم من التغذية.
admin-feed-url = عنوان URL لتغذية ICS (عنوان النشر)
admin-feed-url-help = BlueMind: عنوان التقويم العام أو الخاص لتقويم الموارد.
admin-caldav-url = عنوان URL لجمع CalDAV (لإعادة الكتابة)
admin-caldav-url-help = اختياري. بالنسبة لـ BlueMind، يتم استخراجه تلقائيًا من رابط تغذية RSS.
admin-caldav-username = اسم المستخدم في CalDAV
admin-caldav-password = كلمة مرور CalDAV
admin-resource-teams = مسموح للفرق باستخدام هذا المورد
admin-resource-teams-help = يمكن لإدارة الفرق في هذه الفرق إضافة هذا المورد إلى أنواع أحداث فريقهم. فارغ: للمديرين العالميين فقط.
admin-no-teams = لا توجد فرق بعد.
admin-save-resource = توفير الموارد
admin-add-resource = إضافة مورد
admin-jitsi = جيتسي (روابط الاجتماعات التي تم إنشاؤها تلقائيًا)
admin-jitsi-help = عند تعيين موقع نوع الحدث على "Jitsi (غرفة تم إنشاؤها تلقائيًا)"، يقوم calrs ببناء رابط URL جديد للغرفة لكل حجز عن طريق إضافة النمط أدناه إلى رابط Jitsi الأساسي الخاص بك. لا حاجة إلى استدعاء API خارجي.
admin-display-name = اسم العرض
admin-jitsi-display-name-placeholder = على سبيل المثال، قابل DYB
admin-jitsi-display-name-help = يُعرض للضيوف في محدد الموعد ونموذج الحجز. يُفترض أن يكون "مكالمة فيديو" إذا كان فارغًا.
admin-room-pattern = نمط اسم الغرفة
admin-jitsi-disable-help = اترك عنوان URL الأساسي فارغًا لتعطيل التوليد التلقائي لـ Jitsi.
admin-save-jitsi = حفظ إعدادات Jitsi
admin-meeting-webhook = موقع webhook للقاء (مزودك الخاص)
admin-webhook-url = عنوان URL للويب هاوك
admin-webhook-display-name-placeholder = على سبيل المثال، Zoom، Whereby، اجتماع مخصص
admin-webhook-display-name-help = معروض للضيوف بدلاً من شارة "مكالمة فيديو" العامة.
admin-authentication = المصادقة
admin-auth-none = لا شيء
admin-auth-hmac = HMAC-SHA256 (مؤشر X-Calrs-Signature)
admin-shared-secret = سر مشترك
admin-webhook-disable-help = اترك عنوان URL فارغًا لإيقاف خدمة webhook للمؤتمر.
admin-save-webhook = حفظ إعدادات webhook
admin-smtp = إعدادات SMTP
admin-smtp-test-sent = تم إرسال بريد إلكتروني اختبار.
admin-smtp-test-failed = تعذر إرسال بريد الاختبار الإلكتروني. تحقق من سجلات الخادم وإعدادات SMTP الخاصة بك.
admin-smtp-env-error = خطأ في تكوين بيئة SMTP:
admin-smtp-host = المضيف:
admin-smtp-from = من:
admin-smtp-enabled = تم تمكين SMTP
admin-host = مضيف
admin-port = ميناء
admin-tls-mode = وضع TLS
admin-tls-starttls = STARTTLS (المنفذ 587)
admin-tls-implicit = TLS الضمني (المنفذ 465)
admin-tls-none = لا شيء، غير مشفر (متاح فقط على MTA المحلي)
admin-smtp-username-hint = (اترك فارغًا لمرسل غير مصدق)
admin-from-email = من البريد الإلكتروني
admin-from-name = من الاسم
admin-save-smtp = حفظ إعدادات SMTP
admin-send-test-email = أرسل بريدًا إلكترونيًا تجريبيًا إلى
admin-send-test-email-hint = (يُفترض أن يكون بريدًا إلكترونيًا لحسابك)
admin-send-test-email-btn = إرسال بريد إلكتروني اختبار
admin-smtp-clear-confirm = حذف إعدادات SMTP للقاعدة البيانات؟
admin-clear-db-config = مسح الإعدادات المخزنة في قاعدة البيانات
admin-sms = إعدادات الرسائل القصيرة
admin-sms-help = يمكن للضيوف تلقي الرسائل القصيرة إذا كانت مفعّلة لنوع الحدث وأدخلوا رقم هاتفهم. يمكن للمضيفين اختيار تنبيهاتهم بعد التحقق من رقم الهاتف المحمول.
admin-sms-test-sent = تم إرسال رسالة اختبار.
admin-sms-test-checked = تم قبول الشهادات.
admin-sms-test-error = رفض بوابة الرسائل القصيرة الطلب.
admin-sms-captcha-warning = نموذج الحجز عام، ورقم المستلم يأتي من الضيف، لذا فإن الرسائل النصية القصيرة بدون كابتشا هي اتصال مفتوح يمكن لشخص آخر تحصيل رسوم منك مقابلها. قم بتكوين الكابتشا أعلاه، وتقييد دول الوجهة في إعدادات بوابة الاتصال الخاصة بك.
admin-sms-sent-today = تم الإرسال اليوم:
admin-sms-segments-today = الأقسام المدفوعة اليوم:
admin-sms-unknown-today = لا يوجد رد من البوابة، محسوب ضد الحد:
admin-sms-of-cap = من { $cap }
admin-sms-config-error = خطأ في تكوين الرسائل القصيرة:
admin-sms-gateway = البوابة:
admin-sms-account = الحساب:
admin-sms-sender = المرسل:
admin-sms-enabled = تم تمكين الرسائل القصيرة (SMS)
admin-sms-gateway-label = البوابة
admin-required-on-switch = مطلوب عند تغيير البوابة
admin-sms-docs = { $provider } وثائق API
admin-sms-country = رمز البلد الافتراضي
admin-sms-country-hint = (يُستخدم عندما يدخل الضيوف إلى رقم هاتف محلي)
admin-sms-daily-cap = الحد اليومي
admin-sms-daily-cap-hint = (يتم دفع رسوم لكل جزء من رسائل SMS حسب UTC يوميًا للحالة بأكملها، 0 بدون حدود)
admin-sms-daily-cap-help = تُعتبر الرسالة التي تحتوي على ما يصل إلى 160 حرفًا جزءًا واحدًا، أو ما يصل إلى 70 حرفًا عندما تحتوي على حرف خارج الأبجدية القياسية للاتصالات (GSM). يتم احتساب رسالة أطول كجزء واحد لكل 153 حرفًا (67)، وتُحسب رسائل الاختبار أيضًا. بعد تجاوز الحد calrs يتوقف إرسال الرسائل النصية ويستمر في إرسال رسائل البريد الإلكتروني، لذا لا تفشل الحجوزات أبدًا لأن ميزانية الرسائل القصيرة (SMS) نفدت.
admin-save-sms = حفظ إعدادات الرسائل القصيرة
admin-send-test-sms = أرسل رسالة اختبار إلى
admin-send-test-sms-hint-check = (اترك فارغًا للتحقق فقط من البيانات التعريفية)
admin-send-test-sms-hint-e164 = (التنسيق E.164)
admin-test-gateway = بوابة الاختبار
admin-sms-clear-confirm = حذف إعدادات الرسائل القصيرة للبيانات؟
admin-sms-allow-all = السماح لجميع المستخدمين بتفعيل الرسائل القصيرة للضيوف ولأنفسهم
admin-sms-allow-all-help = بشكل افتراضي، يمكن للمسؤولين فقط تفعيل الرسائل القصيرة. تُخصم تكلفة كل رسالة من رصيد الحساب الذي تم إعداده هنا.
admin-save-policy = سياسة التوفير
admin-guest-footer = تذييل بريد الإلكتروني للضيف
admin-guest-footer-help = تم إضافة نص قصير في نهاية كل بريد إلكتروني يتم إرساله إلى الضيوف والحضور: التأكيدات، والتذكيرات، والإلغاءات، وما إلى ذلك. لا يتم تغيير البريد الإلكتروني الموجه إلى المضيف، وإلى عضو في الفريق يدعي الحجز.
admin-guest-footer-default = التذييل الافتراضي
admin-guest-footer-default-help = يُستخدم عندما لا يحتوي نوع الحدث على تذييل خاص به. يتم إرسال نفس النص بلغات مختلفة. بخط عريض، ومائل، والروابط فقط.
admin-guest-footer-allow-all = دع جميع المستخدمين يحددون تذييلًا لأنواع الأحداث الخاصة بهم
admin-guest-footer-allow-all-help = متوقف افتراضيًا: يظهر التذييل تحت اسم هذه النسخة، لذا لا يمكن إلا للمسؤولين كتابة تذييل. التذييل المخصص لنوع الحدث يحل محل التذييل الافتراضي أعلاه.
admin-save-guest-footer = حفظ التذييل

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = نسخ
admin-copied = مُنسخ
admin-sections = أقسام الإدارة
admin-tab-overview = نظرة عامة
admin-tab-users = المستخدمون
admin-tab-access = تسجيل الدخول والأمان
admin-tab-notifications = البريد الإلكتروني والرسائل القصيرة
admin-tab-meetings = روابط الاجتماعات
admin-tab-resources = الموارد
admin-tab-branding = التسويق بالعلامة التجارية
admin-tab-system = نظام
admin-att-title = يحتاج إلى اهتمام
admin-mast-users = { $count ->
    [zero] { $count } مستخدم
    [one] { $count } مستخدم
    [two] { $count } مستخدم
    [few] { $count } مستخدم
    [many] { $count } مستخدم
    *[other] { $count } مستخدم
}
admin-mast-bookings = { $count ->
    [zero] { $count } حجوزات
    [one] { $count } حجز
    [two] { $count } حجوزات
    [few] { $count } حجوزات
    [many] { $count } حجوزات
    *[other] { $count } حجوزات
}
admin-mast-attention = { $count ->
    [zero] { $count } الأشياء تحتاج إلى اهتمام.
    [one] { $count } شيء يحتاج إلى اهتمام.
    [two] { $count } الأشياء تحتاج إلى اهتمام.
    [few] { $count } الأشياء تحتاج إلى اهتمام.
    [many] { $count } الأشياء تحتاج إلى اهتمام.
    *[other] { $count } الأشياء تحتاج إلى اهتمام.
}
admin-mast-clear = لا شيء يحتاج إلى اهتمام.
admin-sev-failing = فشل
admin-sev-missing = مفقود
admin-sev-off = مطفأ
admin-sev-exposed = معرض
admin-sev-expiring = منتهي الصلاحية
admin-sev-stale = ممل
admin-fig-title = الشخصيات الرئيسية
admin-chart-week-short = W{ $week }
admin-chart-now = الآن
admin-chart-ended-key = المواعيد الملغاة أو المرفوضة أو المنتهية الصلاحية، حسب الأسبوع
admin-pct = { $value }%
admin-att-review = مراجعة
admin-att-smtp-error = تكوين SMTP من البيئة غير صالح: لا يتم إرسال بريد إلكتروني.
admin-att-smtp-missing = البريد الإلكتروني غير مُكوّن: لا يتلقى الضيوف والمضيفون أي رسائل تأكيد أو تذكير أو إلغاء.
admin-att-smtp-disabled = تم إيقاف إرسال البريد الإلكتروني.
admin-att-sources-failing = مصادر التقويم لا تعمل على التزامن
admin-att-writeback = الحجوزات القادمة مفقودة من تقويم المضيف
admin-att-sms-captcha = تم إعداد الرسائل القصيرة بدون كابتشا: يمكن استخدام نموذج الحجز العام لإرسال الرسائل المدفوعة.
admin-att-resources-failing = فشل تغذية الموارد في التزامن
admin-att-pending-expiring = المطلبات المعلقة تنتهي صلاحيتها خلال 24 ساعة.
admin-att-sources-stale = مصادر التقويم غير متزامنة لمدة تزيد عن 24 ساعة.
admin-att-base-url = لم يتم تعيين عنوان URL الأساسي العام: قد لا تعمل الروابط الموجودة في رسائل البريد الإلكتروني وإعادة التوجيهات لعملية تسجيل الدخول الفردية.
admin-kpi-bookings = الحجوزات، آخر 30 يومًا
admin-kpi-prev = الأيام الثلاثين السابقة: { $count }
admin-kpi-upcoming = المقابلات القادمة
admin-kpi-upcoming-week = الأيام السبعة القادمة: { $count }
admin-kpi-pending = الطلبات المعلقة
admin-kpi-pending-expiring = ينتهي الصلاحية خلال 24 ساعة: { $count }
admin-kpi-pending-none = لا شيء ينتظر الموافقة
admin-kpi-pending-ok = لا ينتهي أي منها خلال 24 ساعة.
admin-kpi-active = المستخدمون النشطون
admin-kpi-active-sub = تسجيل الدخول خلال 30 يومًا، من بين جميع الحسابات المفعلة
admin-chart-weekly = الحجوزات أسبوعيًا
admin-chart-weekly-help = الحجوزات التي تم إجراؤها كل أسبوع خلال الأسابيع الـ 12 الماضية، حسب حالتها الحالية.
admin-series-confirmed = مؤكد
admin-series-pending = معلق
admin-series-ended = مُلغى أو مرفوض
admin-chart-bar-label = الأسبوع { $week }: { $confirmed } مؤكد، { $pending } قيد الانتظار، { $ended } إلغاء أو رفض.
admin-chart-table = اعرض كجدول
admin-chart-week = أسبوع من
admin-chart-total = إجمالي
admin-chart-empty = لا توجد حجز خلال الأسابيع الـ 12 الماضية.
admin-status-title = الحجوزات حسب الحالة
admin-status-empty = لا يوجد حجز بعد.
admin-st-cancelled = مُلغى
admin-st-declined = رفض
admin-st-expired = انتهت المهلة دون رد
admin-svc-title = الخدمات
admin-svc-email = البريد الإلكتروني (SMTP)
admin-svc-sms = رسالة نصية قصيرة
admin-svc-oidc = تسجيل الدخول الفردي (OIDC)
admin-svc-google = تقويم جوجل
admin-svc-microsoft = مايكروسوفت 365 / Outlook.com
admin-svc-registration = التسجيل الذاتي
admin-svc-jitsi = روابط اجتماعات Jitsi
admin-svc-webhook = ربط webhook للقاء
admin-svc-base-url = عنوان URL الأساسي العام
admin-state-error = خطأ
admin-top-event-types = أكثر أنواع الفعاليات حجزًا
admin-top-hosts = أكثر المضيفين انشغالًا
admin-top-help = تم تأكيد الحجوزات التي تم إجراؤها خلال الـ 90 يومًا الماضية.
admin-top-empty = لا توجد حجز مؤكد خلال الـ 90 يومًا الماضية.
admin-top-team = فريق
admin-health-title = صحة التقويم
admin-health-help = تنسيق حالة كل مصدر تقويم، والحجوزات التي لم تتمكن من الكتابة إلى تقويم المضيف.
admin-health-healthy = صحي
admin-health-failing = فشل
admin-health-stale = غير متزامن لمدة 24 ساعة
admin-health-disabled = تم إيقاف التشغيل
admin-health-writeback-count = فشل إعادة الكتابة
admin-health-no-sources = لا يوجد مصدر تقويم متصل بعد.
admin-health-failing-title = فشل المصادر في التزامن
admin-health-col-source = المصدر
admin-health-col-owner = المالك
admin-health-col-error = آخر خطأ
admin-health-col-since = فشل منذ
admin-health-attempts = المحاولات الفاشلة: { $count }
admin-health-owner-hint = يستمر حساب التوافر بناءً على آخر عملية تزامن جيدة. يرى المالك الخطأ على صفحة مصادر التقويم الخاصة به وسيتم إرسال بريد إلكتروني إليه عندما يستمر الخطأ.
admin-health-writeback-title = الحجوزات مفقودة من تقويم المضيف
admin-health-col-booking = الحجز
admin-health-col-host = مضيف
admin-health-col-retry = إعادة المحاولة
admin-health-retrying = محاولة مرة أخرى
admin-health-retry-exhausted = محاولات متعبة
admin-health-resources-title = فشل تغذية الموارد في التزامن
admin-inv-title = المخزون
admin-inv-users = حسابات المستخدمين
admin-inv-users-sub = المشرفون: { $admins }، معطل: { $disabled }.
admin-inv-signin-sub = كلمة المرور: { $local }، SSO: { $sso }
admin-inv-new-users = حسابات جديدة، 30 يوماً
admin-inv-mfa-sub = الحسابات المحلية المسجلة بخطوتين للتحقق
admin-inv-teams = فرق
admin-inv-groups-sub = مجموعات OIDC: { $count }
admin-inv-event-types = أنواع الأحداث
admin-inv-event-types-sub = مفعل: { $enabled }، الفريق: { $team }
admin-inv-bookings = الحجوزات
admin-inv-bookings-sub = مؤكد: { $count }
admin-inv-sources = مصادر التقويم
admin-inv-sources-sub = مفعل: { $count }
admin-inv-resources-failing = التغذية الفاشلة: { $count }
admin-inv-sms = رسائل SMS، آخر 30 يومًا
admin-inv-sms-today = اليوم: { $count }
admin-users-filter-label = تصفية المستخدمين
admin-filter-all = كل
admin-filter-admins = المشرفون
admin-filter-disabled = معطّل
admin-filter-never = لم يتم تسجيل الدخول أبداً
admin-provider-local = كلمة المرور
admin-provider-oidc = SSO
admin-col-user = مستخدم
admin-col-role = الدور
admin-col-signin = تسجيل الدخول
admin-col-last = آخر تسجيل دخول
admin-col-created = انضم
admin-col-actions = الإجراءات
admin-user-actions = الإجراءات لـ { $name }
admin-role-user = عضو
admin-badge-mfa = 2FA
admin-delete-confirm-btn = حذف بشكل دائم
admin-users-shown = %1 من %2 مستخدم

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = حذف المستخدم بشكل دائم { $email }?{"\u000A"}{"\u000A"} هذا يحذف سجل المستخدم الخاص بهم، وحساب الجدولة، ومصادر التقويم، وأنواع الفعاليات، وجميع البيانات المملوكة لهم بشكل فريد. سيتم حذف الحجوزات السابقة مع أنواع الفعاليات الخاصة بها.{"\u000A"}{"\u000A"}لمستخدمي OIDC/SSO: إذا تم تمكين التسجيل التلقائي، سيتم إنشاء هذا الشخص مرة أخرى عند تسجيل الدخول التالي.{"\u000A"}{"\u000A"} لا يمكن عكس ذلك.
admin-system-settings-help = الرابط العام وإعدادات أمان الشبكة. يمكن أيضًا إعداد هذه الإعدادات باستخدام متغيرات البيئة <code>CALRS_BASE_URL</code> و <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. عندما يتم إعداد متغير بيئة، فإن <strong>يأخذ الأولوية</strong> على القيمة أدناه.
admin-set-by-env = يتم تعيينه بواسطة البيئة ({ $var })، متجاوزًا القيمة المخزنة
admin-google-help = لتفعيل تكامل تقويم Google، قم بإنشاء تفويضات OAuth2 في <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. قم بتفعيل <strong>CalDAV API</strong> (قراءة أوقات الانشغال والكتابة مرة أخرى) و <strong>Google Calendar API</strong> (روابط Google Meet)، ثم أضف { $redirect_uri } كعنوان URL لإعادة التوجيه المصرح به.
admin-room-pattern-help = الرموز المتاحة: <code>{"{"}username{"}"}</code> (المضيف)، <code>{"{"}event{"}"}</code> (معرّف الرابط لنوع الحدث)، <code>{"{"}date{"}"}</code> (YYYYMMDD)، <code>{"{"}random{"}"}</code> (8 أحرف). الافتراضي: { $default }.
admin-room-pattern-warning = بدون <code>{"{"}random{"}"}</code>، يكون اسم الغرفة متوقعًا: فإن ضيوفين يحجزان نفس نوع الحدث في نفس اليوم ينتهي بهم الأمر بمشاركة غرفة ويمكنهم رؤية اجتماع بعضهم البعض. تُسمح بالغرف المستقرة (على سبيل المثال، غرفة شخصية واحدة لكل مضيف)، ولكن فقط إذا كنت تفهم التنازل.
admin-meeting-webhook-help = عند تعيين موقع نوع الحدث على "Webhook (المزود المخصص)"، يقوم calrs بإرسال حمولة الحجز إلى هذا الرابط على تأكيد ويتوقع جسم JSON <code>{"{"}"url": "https://..."{"}"}</code> مرة أخرى.
admin-auth-hmac-help = مع HMAC، يرسل calrs <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> عبر هيكل الطلب الخام.
admin-tls-none-warning = اختر <strong>لا شيء</strong> فقط لشبكة توصيل على هذه الآلة التي لا تقدم STARTTLS، أو شهادتها مشفرة ذاتيًا. البريد وأي بيانات اعتماد، يجب أن تعبر الخط بشكل واضح.
admin-smtp-env-error-help = قم بإصلاح متغيرات بيئة <code>CALRS_SMTP_*</code>، أو قم بإلغاء تعيينها لإدارة SMTP من قاعدة البيانات هنا.
admin-smtp-env-managed = تم الإدارة عبر <strong>متغيرات البيئة</strong> (تتجاوز قاعدة البيانات). قم بتحرير متغيرات <code>CALRS_SMTP_*</code> لتغييرها، أو قم بإلغاء تعيينها لإدارة SMTP من هنا.
admin-smtp-env-help = بدلاً من ذلك، قم بتكوينها عبر متغيرات البيئة (التي تتجاوز هذا الإعداد): <code>CALRS_SMTP_HOST</code>، <code>CALRS_SMTP_PORT</code>، <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>، <code>tls</code> أو <code>none</code>)، <code>CALRS_SMTP_USERNAME</code>، <code>CALRS_SMTP_PASSWORD</code>، <code>CALRS_SMTP_FROM_EMAIL</code>، <code>CALRS_SMTP_FROM_NAME</code>. يتم التطلب فقط من <code>CALRS_SMTP_HOST</code> و <code>CALRS_SMTP_FROM_EMAIL</code>؛ قم بحذف اسم المستخدم وكلمة المرور للاتصال عبر MTA محلي دون المصادقة.
admin-sms-env-error-help = قم بإصلاح متغيرات البيئة <code>CALRS_SMS_*</code>، أو قم بإلغاء تعيينها لإدارة رسائل SMS من قاعدة البيانات هنا.
admin-sms-env-managed = تم الإدارة عبر <strong>متغيرات البيئة</strong> (تتجاوز قاعدة البيانات). قم بتحرير متغيرات <code>CALRS_SMS_*</code> لتغييرها، أو قم بإلغاء تعيينها لإدارة الرسائل النصية القصيرة من هنا.
admin-sms-env-help = بدلاً من ذلك، قم بتكوينها عبر متغيرات البيئة (التي تتجاوز هذا): <code>CALRS_SMS_PROVIDER</code>، <code>CALRS_SMS_API_KEY</code>، <code>CALRS_SMS_API_SECRET</code>، <code>CALRS_SMS_SENDER</code>، <code>CALRS_SMS_BASE_URL</code>، <code>CALRS_SMS_DAILY_CAP</code>، <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>وضع التجربة في Twilio مفعل</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). يتلقى الضيوف قالب <code>sms_appointment_reminders</code> المسبق الإعداد الخاص بـ Twilio، وليس الرسالة الفعلية، ولن يتم الوصول إلى الأرقام إلا التي تم التحقق منها في وحدة التحكم الخاصة بـ Twilio. هذا مساعد اختبار للحسابات التجريبية. قم بإلغاء تعيين المتغير قبل إجراء الحجوزات.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = اختر البروتوكول الذي يتحدث عنه الخادم الخاص بك. تستهدف EWS Exchange 2019/2016/2013 على الشبكة المحلية.

admin-sms-going-live = <strong>قبل البث المباشر:</strong> حد من دول الوجهة في بوابة الاتصال الخاصة بك (يسمي Twilio هذه الإذن الجغرافي)، حافظ على حساب مدفوع مسبقًا بدون إعادة شحن تلقائية، واترك الـ captcha مفعلًا. الثلاثة عناصر المذكورة بينها تحدد مقدار تكلفة محاولة إرسال رسالة نصية قصيرة احتيالية.

troubleshoot-heading = استكشاف توفر المشاكل

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = الاسم والاسم الفرعي مطلوبان.
form-error-team-name-length = يجب أن يكون الاسم مكونًا من 255 حرفًا كحد أقصى.
form-error-team-description-length = يجب أن يكون الوصف بحد أقصى 5000 حرف.
form-error-slug-charset = يجب أن يحتوي Slug على الأحرف الصغيرة والأرقام والشرطات فقط.
form-error-slug-reserved = هذا السلوغ محجوز. يرجى اختيار واحد مختلف.
form-error-team-slug-taken = فريق مع هذا السلوغ موجود بالفعل.
form-error-title-required = العنوان مطلوب لتوليد slug.
form-error-event-type-slug-taken = نوع حدث مع هذا السلاغ موجود بالفعل.
form-error-event-type-slug-taken-team = نوع حدث مع هذا الرمز الفرعي موجود بالفعل في هذه المجموعة.
form-error-event-type-title-required = يجب وجود عنوان.
form-error-event-type-title-length = يجب أن يكون العنوان بحد أقصى 255 حرفًا.
form-error-event-type-duration = يجب أن تكون المدة عددًا صحيحًا من الدقائق، من 1 إلى 1440 (24 ساعة).
form-error-event-type-number = يجب أن تكون الحواجز، والإشعار الأدنى، والتذكير، والضيوف الإضافيون أرقامًا صحيحة، 0 أو أكثر.
form-error-event-type-horizon = يجب أن يكون فترة الحجز عددًا صحيحًا من الأيام، 0 أو أكثر. اتركها فارغة بدون حدود.
form-error-location-required = يُطلب تفاصيل الموقع (على سبيل المثال، رابط مكالمة فيديو، أو رقم هاتف، أو عنوان).
form-error-bookable-range-order = يجب أن يكون تاريخ النهاية في أو بعد تاريخ البدء.
form-error-bookable-range-invalid = أدخل التواريخ بصيغة YYYY-MM-DD.
form-error-not-team-admin = أنت لست مسؤولًا عن فريق هذه المجموعة.
form-error-no-account = لم يتم العثور على حساب جدولة. يرجى الاتصال بإداري.
form-error-all-fields-required = جميع الحقول مطلوبة.
form-error-encryption = خطأ في التشفير.
form-error-connection-failed = فشل الاتصال: { $error }. تحقق من عنوان URL والبيانات الاعتمادية، أو تحقق من "تجاوز اختبار الاتصال" للإنقاذ على أي حال.

# Settings page flash (src/web/mod.rs)

settings-saved = تم حفظ الإعدادات.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = يجب أن يتراوح اسمك بين 1 و 255 حرفًا.
settings-error-username-length = يجب أن يكون اسم المستخدم مكونًا من حرفين على الأقل.
settings-error-username-taken = تم استخدام اسم المستخدم هذا بالفعل.
settings-error-booking-email = يرجى إدخال عنوان بريد إلكتروني لحجز صالح.
settings-error-save-failed = فشل في حفظ الإعدادات.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = لم يتم العثور على الفريق أو أنك لست مسؤول فريق.
error-team-not-found = لم يتم العثور على الفريق.
error-event-type-not-found = لم يتم العثور على نوع الحدث.
error-decrypt-failed = فشل في فك تشفير الاعتمادات المخزنة.
error-source-not-found = لم يتم العثور على المصدر.
error-source-no-password = لا يحتوي المصدر على كلمة مرور مخزنة.
error-oauth-invalid-state = معلمة حالة غير صالحة. يرجى المحاولة مرة أخرى.
error-oauth-no-code = لم يتم استلام رمز التفويض.
error-oauth-not-configured = Google OAuth2 غير مُكوّن.
error-no-scheduling-account = لم يتم العثور على حساب جدولة.
error-private-event-type-not-found = لم يتم العثور على نوع الحدث الخاص.
error-access-denied = تم رفض الوصول.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = هذا الموعد لم يعد متاحًا.
error-slot-too-soon = هذا الموعد غير متاح بعد الآن (مبكر جدًا).
error-slot-beyond-horizon = هذا الموعد خارج نافذة الحجز.
error-slot-not-yet-bookable = هذا الموعد غير مفتوح للحجز بعد.
error-invite-required = يتطلب نوع هذا الحدث رابط دعوة.
error-invite-invalid = رابط الدعوة غير صالح.
error-invite-expired = انتهت صلاحية رابط الدعوة هذا.
error-invite-used = تم استخدام رابط الدعوة هذا بالفعل.
error-invalid-date = تاريخ غير صالح.
error-invalid-time = وقت غير صالح.
error-invalid-date-format = صيغة تاريخ غير صالحة.
error-invalid-time-format = صيغة وقت غير صالحة.
error-too-many-bookings = عدد محاولات الحجز مرتفع جدًا. يرجى المحاولة مرة أخرى خلال بضع دقائق.
error-too-many-requests = كثير جدًا من الطلبات. يرجى المحاولة مرة أخرى لاحقًا.
error-no-members-available = لا يوجد أعضاء في الفريق متاحين لهذا الموعد.
error-dynamic-group-public-only = روابط المجموعات الديناميكية متاحة فقط لأنواع الأحداث العامة.
error-user-not-found = لم يتم العثور على المستخدم.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = فشل التحقق باستخدام كابتشا
bae-title-invalid-booking = تفاصيل الحجز غير صالحة
bae-title-unavailable = غير متوفر حاليًا
bae-title-cannot-approve = لا يمكن الموافقة على هذا الحجز
bae-title-invalid-link = رابط غير صالح
bae-title-invalid-or-expired = رابط غير صالح أو منتهي الصلاحية
bae-title-booking-not-found = لم يتم العثور على الحجز
bae-title-already-approved = موافق عليه بالفعل
bae-title-already-declined = تم الرفض بالفعل
bae-title-already-cancelled = تم إلغاؤه بالفعل
bae-title-booking-cancelled = تم إلغاء الحجز
bae-title-booking-declined = تم رفض الحجز

# Booking action error page: bodies

bae-body-go-back = يرجى العودة والمحاولة مرة أخرى.
bae-body-unavailable = المضيف لا يقبل المزيد من الحجوزات لهذا التاريخ. يرجى اختيار تاريخ مختلف، أو التحقق مرة أخرى لاحقًا.
bae-body-resource-gone = لم يعد المورد المطلوب متاحًا في هذا الوقت. اطلب من الضيف اختيار موعد آخر.
bae-body-no-claim-token = لم يتم توفير رمز المطالبة.
bae-body-claim-invalid = رابط المطالبة هذا لم يعد صالحًا.
bae-body-booking-gone = هذا الحجز لم يعد موجودًا.
bae-body-decline-link-invalid = رابط التراجع هذا غير صالح، أو انتهى الصلاحية، أو تم معالجة الحجز بالفعل.
bae-body-cancel-link-invalid = رابط الإلغاء هذا غير صالح، أو انتهى صلاحيته، أو تم إلغاء الحجز بالفعل.
bae-body-cancel-link-invalid-short = رابط الإلغاء هذا غير صالح أو انتهى صلاحيته.
bae-body-reschedule-link-invalid = هذا رابط إعادة جدولة الحجز غير صالح، أو انتهى الصلاحية، أو تم معالجة الحجز بالفعل.
bae-body-approval-link-invalid = رابط الموافقة هذا غير صالح أو انتهى صلاحيته.
bae-body-already-approved = تمت الموافقة على هذا الحجز بالفعل.
bae-body-already-declined = تم رفض هذا الحجز بالفعل.
bae-body-already-cancelled = تم إلغاء هذا الحجز بالفعل.
bae-body-was-cancelled = تم إلغاء هذا الحجز.
bae-body-declined-by-host = تم رفض هذا الحجز من قبل المضيف.

# Booking form validation (src/web/mod.rs)

validate-name-length = يجب أن يتراوح اسمك بين 1 و 255 حرفًا.
validate-email-length = يجب أن يتراوح حجم البريد الإلكتروني بين 1 و 255 حرفًا.
validate-email-invalid = يرجى إدخال عنوان بريد إلكتروني صالح.
validate-notes-length = يجب أن تكون الملاحظات 5000 حرف أو أقل.
validate-date-too-far = لا يمكن الحجز لأكثر من عام واحد مقدماً.
validate-guest-footer-too-long = يجب أن يكون الجزء السفلي من البريد الإلكتروني يحتوي على 500 حرف أو أقل.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = لا يُسمح بوجود ضيوف إضافيين لهذا النوع من الفعاليات.
guests-too-many =
        { $max ->
        [zero] يمكنك إضافة ما يصل إلى { $max } ضيوف إضافيين.
        [one] يمكنك إضافة ضيف إضافي واحد كحد أقصى.
        [two] يمكنك إضافة ما يصل إلى { $max } ضيوف إضافيين.
        [few] يمكنك إضافة ما يصل إلى { $max } ضيوف إضافيين.
        [many] يمكنك إضافة ما يصل إلى { $max } ضيوف إضافيين.
        *[other] يمكنك إضافة ما يصل إلى { $max } ضيوف إضافيين.
    }
guests-invalid-email = بريد إلكتروني للضيف الإضافي غير صالح: { $email }
dynamic-group-min-usernames = تتطلب روابط المجموعات الديناميكية اسم مستخدمين على الأقل.
dynamic-group-user-not-found = لم يتم العثور على المستخدم "{ $username }".
dynamic-group-user-opted-out = لم يقم المستخدم "{ $username }" بتفعيل روابط المجموعات الديناميكية.

error-slot-unavailable-member = هذا الموضع لم يعد متاحًا ({ $username } لديه تعارض).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = طلب منتهي الصلاحية: { $event }، { $date } في { $time } ({ $tz }). لم يرد المضيف، يرجى حجز موعد آخر.
email-pending-expired-status = طلب منتهي الصلاحية
email-pending-expired-headline = انتهت صلاحية طلب الحجز الخاص بك: لم يرد المضيف في الوقت المناسب. يرجى اختيار موعد آخر.
email-pending-expired-action = اختر وقتًا آخر
bae-body-host-busy = المضيف (أو عضو في الفريق المطلوب) لم يعد متاحًا في الوقت الحالي. اطلب من الضيف اختيار موعد آخر.
bae-body-host-not-synced = تقويم مايكروسوفت الخاص بالمضيف لم يكتمل عملية التزامن الأولى، لذا لا يمكن لـ calrs تحديد ما إذا كان هذا الوقت فارغًا. حاول مرة أخرى بعد دقيقة، أو تحقق من خطأ التزامن في مصدر التقويم تحت مصادر التقويم.
bookings-error-generic = حدث خطأ ما.
bookings-error-no-bookable-dates = لا تتبقى أي تواريخ قابلة للحجز لهذا النوع من الفعاليات، لذا لم يتمكن الضيف من اختيار وقت جديد. قم بتمديد نطاق التواريخ أولاً.
bookings-error-reschedule-pending = تم بالفعل طلب من الضيف اختيار وقت جديد ولم يجبه بعد.
bookings-error-reschedule-resend-too-soon = تم إرسال الطلب عبر البريد الإلكتروني إلى الضيف قبل أقل من ساعة. حاول مرة أخرى لاحقًا.
bookings-resend-reschedule = إعادة إرسال الطلب
bookings-resend-reschedule-hint = أرسل للضيف نفس الرابط مرة أخرى عبر البريد الإلكتروني (مرة واحدة على الأكثر في الساعة).
troubleshoot-detail-pending-request = { $title } (طلب معلق)
troubleshoot-detail-claimed-booking = { $title } (حجز مُطالب به)
troubleshoot-detail-unsupported-recurrence = { $calendar } (لا يمكن قراءة قاعدة التكرار calrs، وتُحتسب مشغولة من بدايتها)
etf-pending-blocks-slot = الحظر على الطلبات المعلقة يمنع تحديد الوقت المحدد
etf-pending-blocks-slot-help = بينما ينتظر الطلب إجابتك، لا يمكن لأي شخص آخر حجز ذلك الوقت، في هذا النوع من الأحداث أو أي من الأحداث الأخرى الخاصة بك.
etf-pending-expiry = تاريخ انتهاء الصلاحية للطلب
etf-pending-expiry-help = تنتهي صلاحية الطلبات التي لم يُردّ عليها عند بدء الاجتماع. يمكنك تحديد مهلة أقصر، وقد تقلّ أكثر إذا أُغلق الحجز قبل انتهائها. في الحالتين، قد تتلقى تذكيرين على الأكثر يفصل بينهما ساعتان على الأقل. عند انتهاء صلاحية الطلب، يُطلب من الضيف اختيار موعد آخر.
etf-pending-expiry-never = حتى بدء الاجتماع

etf-pending-expiry-hours =
        { $hours ->
        [zero] بعد { $hours } ساعات
        [one] بعد { $hours } ساعة
        [two] بعد { $hours } ساعات
        [few] بعد { $hours } ساعات
        [many] بعد { $hours } ساعات
        *[other] بعد { $hours } ساعات
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = مرسل بواسطة
# Sender display name of guest emails: the host, then the instance name (#221).
email-sender-via = { $host } عبر { $instance }
email-date-at-time = { $date } عند { $time }
email-detail-phone = هاتف:
email-detail-expires = ينتهي الصلاحية:
email-detail-new-date = التاريخ الجديد:
email-detail-new-time = الوقت الجديد:
email-detail-previous = السابق:
email-detail-requested = مطلوب:
email-detail-originally = أصليًا:
email-detail-organizer = منظم:
email-detail-booked-by = تم الحجز بواسطة:
email-detail-invited-by = مدعو من قبل:
email-detail-message = الرسالة:
email-action-approve = الموافقة
email-action-decline = رفض
email-action-pick-new-time = اختر وقتًا جديدًا
email-host-approve-line = الموافقة: { $url }
email-host-decline-line = رفض: { $url }
email-host-approval-dashboard = تسجيل الدخول إلى لوحة التحكم الخاصة بك لتأكيد أو رفض هذا الحجز.
email-host-new-subject = حجز جديد: { $event }، { $guest } ({ $date })
email-host-new-heading = حجز جديد!
email-host-new-message = { $guest } حجز موعدًا معك.
email-host-confirmed-subject = مؤكد: { $event }، { $guest } ({ $date })
email-host-confirmed-heading = تم تأكيد الحجز
email-host-confirmed-message = لقد وافقت على الحجز بـ { $guest }.
email-host-confirmed-footer = تم إضافة الحدث إلى تقويمك.
email-host-sync-failure-subject = الإجراء المطلوب: التقويم غير محدث لـ { $event } ({ $date })
email-host-sync-failure-heading = لم يتم تحديث تقويمك
email-host-sync-failure-intro = تم نقل هذا الحجز، لكن calrs لم يتمكن من تحديث الحدث في تقويم Google الخاص بك. الضيف لديه الوقت الجديد؛ ولا يزال تقويمك يعرض الوقت القديم.
email-host-sync-failure-action = افتح الحدث في تقويم جوجل وانقله إلى الوقت المذكور أعلاه. انقل الحدث الموجود بدلاً من إعادة إنشائه، وإلا فإن رابط Google Meet الذي يمتلكه الضيف بالفعل يتوقف عن العمل.
email-writeback-failure-subject = الإجراء المطلوب: { $event } ({ $date }) غير موجود في تقويمك
email-writeback-failure-heading = حجز مفقود من تقويمك
email-writeback-failure-intro = calrs لم يتمكن من إضافة هذا الحجز إلى تقويمك، حتى بعد عدة محاولات. تم تأكيد الحجز والضيف لديه الدعوة.
email-writeback-failure-action = أضف الحدث إلى تقويمك بنفسك حتى لا تفوته، وتحقق من مصدر التقويم في calrs. calrs سيستمر في المحاولة مرة أخرى لبضع ساعات أخرى؛ لن تتلقى هذا البريد الإلكتروني مرة أخرى لهذا الحجز.
email-detail-error = خطأ:
email-source-failure-subject = الإجراء المطلوب: مصدر التقويم "{ $source }" لا يتم مزامنة الوقت
email-source-failure-heading = توقف مصدر التقويم عن التزامن
email-source-failure-intro = لم يتمكن calrs من مزامنة مصدر هذا التقويم لأكثر من ساعة. لا تزال صفحات الحجز الخاصة بك تقدم مواعيد، ولكنها تعتمد على آخر مزامنة ناجحة، لذا لا يتم أخذ الأحداث المضافة أو التي تم نقلها منذ ذلك الحين في الاعتبار.
email-source-failure-action = تحقق من المصدر في صفحة مصادر التقويم: فإن كلمة المرور المنتهية الصلاحية أو تعطيل الوصول هما السبب المعتاد. لن تسمع عن هذا المصدر مرة أخرى إلا إذا تم استعادته ثم فشل مرة أخرى.
email-detail-source = مصدر التقويم:
email-detail-failing-since = الفشل منذ:
email-host-reminder-subject = تذكير: { $event }، { $guest } ({ $date })
email-host-reminder-heading = حجز قادم
email-host-reminder-message = تذكير: لديك حجز مع { $guest } قادم.
email-host-cancel-subject = ملغى: { $event }، { $guest } ({ $date })
email-host-cancel-message-by-host = لقد ألغيت هذا الحجز.
email-host-cancel-message-by-guest = { $guest } ألغوا حجزهم.
email-host-approval-subject = الإجراء المطلوب: { $event }، { $guest } ({ $date })
email-host-approval-heading = إجراء مطلوب
email-host-approval-message = { $guest } يريد حجز موعد معك.
email-host-approval-reminder-subject = تذكير: { $guest } ينتظر إجابتك ({ $event }، { $date })
email-host-approval-reminder-heading = تذكير: إجراء مطلوب
email-host-approval-reminder-message = { $guest } لا يزال ينتظر إجابتك. إذا لم ترد، سيتم رفض الطلب تلقائيًا في { $deadline }.
email-host-approval-footer = يمكنك أيضًا إدارة هذا من لوحة التحكم الخاصة بك.
email-host-expired-subject = منتهي الصلاحية: { $event } مع { $guest } ({ $date })
email-host-expired-heading = انتهت صلاحية طلب الحجز
email-host-expired-message = لم يرد أحد على الطلب من { $guest } قبل الموعد النهائي، لذلك تم رفضه تلقائيًا وتم إخبار الضيف باختيار وقت آخر.
email-host-expired-footer = يمكنك تغيير المدة التي تنتظرها الطلبات في إعدادات نوع الحدث.
email-host-reschedule-request-subject = طلب إعادة جدولة: { $event }، { $guest } ({ $email })
email-host-reschedule-request-message = يريد { $guest } إعادة جدولة حجزهم.
email-watcher-claim-subject = الادعاء متاح: { $event }، { $guest } ({ $date })
email-watcher-claim-message = حجز جديد متاح للاستلام. انقر أدناه للانضمام كحضور.
email-watcher-claim-link = ادعِ هذا الحجز: { $url }
email-watcher-claim-footer = يمكنك أيضًا المطالبة من لوحة التحكم الخاصة بك.
email-claim-confirmed-subject = تم المطالبة بالحجز: { $event }، { $guest } ({ $date })
email-claim-confirmed-footer = سيتم إضافتك كحضور لهذا الاجتماع.
email-attendee-greeting = مرحبًا،
email-attendee-message = لقد تم إضافتك كحضور لحجز.
email-attendee-rescheduled-message = تم نقل حجز حضورك إلى وقت جديد.
email-attendee-cancelled-message = تم إلغاء الحجز الذي كنت تحضره.
email-attendee-cancelled-subject = مُلغى: { $event }
email-original-booking-cancelled = تم إلغاء حجزك الأصلي أيضًا.
email-pick-new-time-subject = إعادة جدولة: { $event }، يرجى اختيار وقت جديد
email-pick-new-time-message = { $host } يحتاج إلى إعادة جدولة حجزك. يرجى اختيار وقت جديد.
email-pick-new-time-link = اختر وقتًا جديدًا: { $url }
email-rescheduled-message = تم إعادة جدولة حجزك بواسطة { $host }.
email-reschedule-approved-message = { $host } قد أكد الوقت الجديد لحجزك.
email-rescheduled-ics-attached-plain = تم إرفاق دعوة تقويم محدثة.
email-rescheduled-ics-attached-html = تم إرفاق دعوة تقويم محدثة بهذا البريد الإلكتروني.
email-need-to-reschedule = هل تحتاج إلى إعادة جدولة الموعد؟ { $url }
email-invite-subject = { $host } دعاك لحجز: { $event }
email-invite-message = { $host } دعاك لحجز: { $event }
email-invite-link = انقر على الرابط أدناه لاختيار وقت:
email-invite-action = اختر وقتًا
email-cancel-reason-calendar-deleted = تم حذف حدث التقويم من قبل المضيف.

# Embed snippet generator (templates/embed.html)
embed-page-title = تضمين — { $title }
embed-heading = التضمين: { $title }
embed-subtitle = قم بإنشاء مقتطف لدمج نوع الحدث هذا على موقعك الإلكتروني الخاص بك.
embed-warn-internal = تنبيه: هذا نوع الحدث هو <strong>داخلي</strong>. سيحتاج الزوار المدمجين إلى رابط دعوة صالح لحجز الزيارة — ولن يحتوي المقتطف الذي تم إنشاؤه على رابط دعوة. فكر في تغيير مستوى الرؤية إلى عام للاستخدام المباشر للتضمين.
embed-warn-private = تنبيه: هذا نوع الحدث <strong>خاص</strong>. سيحتاج الزوار المدمجين إلى رابط دعوة صالح لحجز الزيارة — لن يحتوي المقتطف الذي تم إنشاؤه على رابط دعوة. فكر في تغيير مستوى الرؤية إلى عام للحصول على التضمين المباشر.
embed-warn-private-team = تنبيه: هذه المجموعة <strong>خاصة</strong>. لا يمكن للزوار المدمجين الحجز بدون رابط دعوة المجموعة — لن يحتوي المقتطف الذي تم إنشاؤه على رابط. فكر في تحويل المجموعة إلى عامة للحصول على الاندماج المباشر.
embed-need-username = يجب عليك تعيين <strong>اسم المستخدم</strong> قبل أن تتمكن من تضمين نوع الحدث هذا — رابط التضمين هو { $path }. { $link } ثم عُد.
embed-need-username-link = حدد اسم المستخدم في الإعدادات
embed-username-placeholder = اسم المستخدم
embed-tab-inline = مباشر
embed-tab-floating = زر طائر
embed-tab-element = النقر على العنصر
embed-layout = التخطيط
embed-theme = الموضوع
embed-theme-auto = أوتو (متابعة الزائر)
embed-brand-color = لون العلامة التجارية
embed-use-org-color = استخدم لون المنظمة
embed-fix-time-format = تنسيق الوقت الثابت (يخفي مفتاح التبديل بين 12 ساعة/24 ساعة)
embed-fixed-tz = أوقات العرض بتوقيت الحدث (يخفي محدد التوقيت)
embed-fixed-tz-hint = الأفضل للمواعيد الشخصية. يرى الزوار الوقت المحلي للحدث، مع اسم التوقيت المحدد.
embed-button-text = نص الزر
embed-button-default = احجز اجتماعًا
embed-button-position = موضع الزر
embed-pos-bottom-right = الأسفل اليمين
embed-pos-bottom-left = الأسفل الأيسر
embed-pos-top-right = الركن العلوي الأيمن
embed-pos-top-left = الرأس الأيسر العلوي
embed-button-colors = ألوان الزر
embed-button-fg-placeholder = نص
embed-button-colors-hint = الخلفية / النص
embed-show-icon = إظهار أيقونة التقويم
embed-element-help = أدخل المقتطف إلى موقعك مرة واحدة، ثم أضف السمات البيانية للبيانات المعروضة إلى أي عنصر قابل للنقر (زر، رابط، div) تريد تفعيل المودال عليه.
embed-snippet = مقطع قصير
embed-loading = تحميل...
embed-preview = معاينة مباشرة
embed-preview-back = العودة إلى المعاينة
embed-preview-floating-hint = انقر على الزر لمحاكاة النافذة المنبثقة
embed-preview-element-hint = مؤشرات العرض التجريبي — على موقعك، أضف خصائص البيانات من المقتطف إلى أي عنصر. انقر على أحدهما لتجربة النافذة المنبثقة:
embed-preview-text-link = أو انقر على رابط النص هذا
embed-snippet-attr-comment = أضف هذه السمات إلى أي عنصر قابل للنقر على صفحتك:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date } عند { $start } – { $end }
base-impersonating = أنت تتظاهر بـ { $name }
slots-rescheduling-banner = إعادة جدولة: { $title } (حالياً { $date } في { $time })
slots-invite-required-title = يتطلب الحجز رابط دعوة
team-settings-slug-url = مستخدم في رابط الفريق: { $url }
team-event-type-no-teams = لا توجد فرق بعد.
team-event-type-not-team-admin = أنت لست مسؤولًا عن فريق لأي من الفرق.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = لم يتم تكوين تكامل تقويم جوجل. اطلب من مسؤول النظام الخاص بك إعداد بيانات الاعتماد الخاصة بـ Google OAuth2 في لوحة الإدارة.
google-error-no-base-url = عنوان URL الأساسي العام غير مُكوّن. قم بإعداده عبر متغير البيئة CALRS_BASE_URL أو في لوحة الإدارة تحت إعدادات النظام قبل استخدام تدفقات OAuth2.
google-error-authorization = فشل تفويض جوجل: { $error }
google-error-token-exchange = فشل تبادل الرموز: { $error }
google-error-account-email = فشل في استرجاع بريد الإلكتروني لحساب Google: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = عنوان URL للتغذية غير صالح: { $error }
admin-resource-feed-check-failed = فشل التحقق من التغذية: { $error }
admin-resource-caldav-invalid = عنوان URL غير صالح لـ CalDAV: { $error }
admin-resource-credentials-failed = تعذر تخزين البيانات المصادقة: { $error }
admin-resource-added = تم إضافة المورد "{ $name }". الأحداث المحفوظة: { $count }.
admin-resource-updated = تم تحديث الموارد. الأحداث المحفوظة: { $count }.
admin-resource-deleted = تم حذف الموارد.
admin-resource-not-found = لم يتم العثور على المورد.
admin-resource-synced = تم تزامن التغذية. الأحداث المحفوظة: { $count }.
admin-resource-sync-error = فشل التزامن: { $error }
admin-resource-no-caldav-url = لا يوجد عنوان URL لـ CalDAV مُعدّ، ولا يمكن استخلاص أي منه من عنوان URL للتغذية.
admin-resource-no-write-credentials = لا توجد بيانات اعتماد للكتابة متاحة (لا يوجد حساب خدمة، ولا يوجد عضو مسجل لديه مصدر تقويم مطابق).
admin-resource-write-passed = اكتب اختبارًا ناجحًا مع { $user } (تم الإنشاء: { $created }، تم التنظيف: { $cleaned }).
admin-resource-write-verified = تم التحقق منه
admin-resource-write-unverified = غير مؤكد
admin-resource-write-check-calendar = تحقق من تقويم الموارد
admin-resource-write-failed = كتابة الاختبار فشل. آخر خطأ: { $error }
admin-base-url-invalid = يجب أن يكون عنوان URL الأساسي هو عنوان URL مطلق http(s)، على سبيل المثال https://cal.example.com.
admin-company-link-invalid = يجب أن يبدأ رابط الشركة بـ http:// أو https://.
admin-smtp-host-required = يجب توفير مضيف SMTP.
admin-smtp-from-invalid = يرجى إدخال عنوان بريد إلكتروني صالح "من".
admin-smtp-port-invalid = يجب أن يكون منفذ SMTP رقمًا بين 1 و 65535.
admin-smtp-tls-invalid = يجب أن يكون وضع TLS هو "starttls"، "tls" أو "none".
admin-smtp-password-required = يُطلب كلمة مرور عند تكوين SMTP للمرة الأولى.
admin-sms-switch-needs-secret = يتطلب تغيير بوابة الرسائل القصيرة إدخال بيانات الاعتماد الخاصة بهذه البوابة.
admin-sms-settings-invalid = إعدادات الرسائل القصيرة: { $error }.
admin-sms-sender-format = يجب أن يكون مرسل الرسائل القصيرة الرقمية بصيغة دولية، على سبيل المثال +15551234567.
admin-sms-not-configured = لم يتم تكوين الرسائل القصيرة.
admin-sms-load-failed = تعذر تحميل إعدادات الرسائل القصيرة.
admin-sms-check-accepted = تم قبول الاعتمادات من قبل البوابة.
admin-sms-bad-number = هذا ليس رقم هاتف قابل للاستخدام.
admin-sms-test-body = calrs رسالة اختبار. بوابة الرسائل القصيرة الخاصة بك تعمل بشكل صحيح.
admin-sms-test-accepted = تم قبول رسالة الاختبار بواسطة البوابة.
admin-sms-test-over-cap = تم الوصول إلى حد الرسائل القصيرة اليوم، لذا لم يتم إرسال رسالة الاختبار. تُحسب رسائل الاختبار مقابل الحد اليومي مثل أي رسالة أخرى.
admin-sms-test-ledger-failed = لم يتم تسجيل استخدام الرسائل القصيرة، لذلك لم يتم إرسال رسالة الاختبار.

## Local multi-factor authentication

mfa-title = المصادقة الثنائية
mfa-invalid = فشل التحقق. تحقق من كلمة المرور أو الرمز الخاص بك. لا يمكن استخدام الرموز إلا مرة واحدة؛ انتظر رمزًا جديدًا إذا لزم الأمر. بعد إجراء العديد من المحاولات، انتظر 15 دقيقة. إذا انتهت صلاحية الإعداد، ابدأ مرة أخرى.
mfa-restart = العودة إلى تسجيل الدخول
mfa-manage = إدارة المصادقة الثنائية
mfa-recovery-help = احفظ رموز الاسترداد هذه في مكان آمن. يتم عرضها مرة واحدة فقط. كل رمز يحل محل رمز المصادقة لاستخدام واحد فقط. رموز الاسترداد الجديدة تحل محل جميع الرموز السابقة.
mfa-continue = متابعة لوحة التحكم
mfa-continue-consent = متابعة إلى صفحة الموافقة
mfa-enabled = تم تمكين المصادقة الثنائية.
mfa-disabled = تم تعطيل المصادقة الثنائية.
mfa-required-help = يحتاج المشرف الخاص بك إلى المصادقة الثنائية للحسابات المحلية. لا يمكنك تعطيلها.
mfa-code = رمز المصادقة أو رمز الاستعادة
mfa-regenerate = إنشاء أكواد استعادة جديدة
mfa-disable = تعطيل المصادقة الثنائية
mfa-enable = قم بإعداد المصادقة الثنائية
mfa-changes-help = تتطلب التغييرات كلمة المرور الخاصة بك. يتطلب تعطيل المصادقة الثنائية العوامل أو استبدال رموز الاستعادة أيضًا رمزًا وتسجيل الخروج من جلساتك الأخرى.
mfa-back = العودة إلى الإعدادات
mfa-setup-help = قم بمسح رمز الاستجابة السريعة هذا باستخدام تطبيق المصادقة الخاص بك، أو أدخل المفتاح أدناه يدويًا. أدخل رمزًا مكونًا من ستة أرقام لإكمال الإعداد. ينتهي الإعداد بعد 10 دقائق.
mfa-qr-alt = رمز الاستجابة السريعة لإعداد المصادق
mfa-login-help = أدخل رمزًا من تطبيق المصادقة الخاص بك، أو استخدم أحد رموز الاسترداد المحفوظة لديك. ينتهي صلاحية تسجيل الدخول هذا بعد 10 دقائق.
mfa-totp-code = رمز المصادقة بستة أرقام
mfa-verify = التحقق
mfa-policy-help = ينطبق هذا السياسة على الحسابات المحلية. يستخدم SSO تقنية MFA من مزود الهوية. يجب على المسؤولين المحليين إعداد تقنية MFA قبل تغيير هذه السياسة. يتطلب طلب MFA تسجيل الخروج من الجلسات المحلية التي لم تنجح في اجتياز تقنية MFA ويتطلب التسجيل عند تسجيل الدخول التالي.
mfa-policy = سياسة التحقق متعدد العوامل للحساب المحلي
mfa-optional = اختياري
mfa-required = مطلوب
mfa-save-policy = حفظ سياسة MFA

# First day of the week (#330)
week-start-label = اليوم الأول من الأسبوع
week-start-inherit-site = استخدم الإعدادات الافتراضية للموقع
week-start-inherit-owner = استخدم الإعداد الافتراضي للمالك

## Booking directory and personal favorites

directory-title = دليل الحجز
directory-help = ابحث عن رابط اجتماع زميلك أو فريقك. قم بتحديد النجوم على الاجتماعات التي تشاركها كثيرًا للحفاظ عليها على لوحة التحكم الخاصة بك.
directory-search = البحث حسب الشخص أو الفريق أو عنوان الاجتماع
directory-find = البحث
directory-favorites-only = المفضلة فقط
directory-favorites = المقابلات المفضلة
directory-browse = تصفح الدليل
directory-generate = إنشاء رابط الدعوة
directory-invite-help = دعوة للاستخدام مرة واحدة، صالحة لمدة 7 أيام.
directory-add = أضف { $title } إلى المفضلة
directory-remove = احذف { $title } من المفضلات
directory-added = تم الإضافة إلى المفضلة.
directory-removed = تم إزالته من التفضيلات.
directory-error = تعذر إكمال هذا الإجراء. قم بتحديث الصفحة وحاول مرة أخرى.
directory-manual-copy = انسخ هذا الرابط يدويًا:
directory-empty = لم يتم العثور على أي اجتماعات. حاول البحث مرة أخرى.
directory-favorites-empty = لم يتم العثور على أي مفضلة. قم بتحديد الاجتماعات النجمية في الدليل لرؤيتها هنا.
directory-with-hosts = مع { $names }

## Microsoft Graph calendar connection (independent of SSO)
microsoft-calendar-title = تقويم مايكروسوفت 365 / Outlook.com
microsoft-calendar-help = قم بتوصيل تقويم مايكروسوفت الخاص بك بالموافقة الموكلة. قد يختلف حساب مايكروسوفت الخاص بك عن حساب تسجيل الدخول الخاص بك calrs. للاستخدام المحلي للتبادل، استخدم الخلفية الخلفية EWS أدناه.
microsoft-calendar-connect = ربط تقويم Microsoft
microsoft-calendar-unconfigured = يجب على المسؤول تكوين تطبيق مايكروسوفت قبل أن يتم ربط التقويمات.
microsoft-admin-help = سجّل تطبيق ويب باستخدام عنوان إعادة التوجيه هذا بالضبط. اطلب الأذونات المفوّضة Calendars.ReadWrite وUser.Read وoffline_access (وليس أذونات التطبيق). يربط كل مستخدم حسابه الخاص. لا حاجة إلى استخدام التدفق الضمني أو تدفق العميل العام.
microsoft-tenant-label = مستأجر مايكروسوفت
microsoft-tenant-help = يسمح common عمدًا بحسابات العمل/المدرسة والحسابات الشخصية إذا كان تسجيل التطبيق يدعم كلا النوعين. استخدم organizations لحسابات العمل/المدرسة فقط، وconsumers للحسابات الشخصية فقط، أو UUID المستأجر / النطاق الموثق لتقييد الوصول.
microsoft-admin-save = حفظ إعدادات مايكروسوفت
microsoft-error-impersonation = لا يمكن ربط تقويم مايكروسوفت أثناء انتحال شخصية مستخدم آخر.
microsoft-error-start = تعذر بدء تفويض مايكروسوفت. تحقق من إعدادات التطبيق والعنوان العام لـ HTTPS، وتأكد من أن هذا المصدر ينتمي إلى حسابك.
microsoft-error-state = حالة تفويض مايكروسوفت غير صالحة أو منتهية الصلاحية أو مستخدمة بالفعل، أو تم تغيير جلسة الاتصال الخاصة بك. أعد بدء الاتصال.
microsoft-error-consent = لم يتم إكمال تفويض مايكروسوفت. ابدأ مرة أخرى واوافق على قراءة/كتابة التقويم، والوصول إلى الملف الشخصي والوصول غير المتصل بالإنترنت.
microsoft-error-connect = تعذر الاتصال بجدول Microsoft. تحقق من إعدادات التطبيق والصلاحيات. لإعادة الاتصال، اختر حساب Microsoft الأصلي؛ لاستخدام حساب آخر، أضف مصدرًا جديدًا.
microsoft-error-sync = تم الاتصال بـ Microsoft، لكن عملية مزامنة التقويم فشلت. تحقق من أن الحساب يحتوي على تقويم عبر Exchange Online أو Outlook.com. عد إلى مصادر التقويم لمزامنة التقويم مرة أخرى أو إعادة الاتصال.
microsoft-error-selection = تم الاتصال بـ Microsoft، لكن لا يمكن تحميل اختيار التقويم. العودة إلى مصادر التقويم.
microsoft-error-settings = لم يتم حفظ إعدادات مايكروسوفت. تحقق من معرف UUID للعميل، والمستأجر، والوصول إلى قاعدة البيانات. الاحتفاظ بسر فارغ يحافظ على السر الموجود.
microsoft-error-heading = تقويم مايكروسوفت غير متصل
microsoft-error-settings-heading = إعدادات مايكروسوفت لم يتم حفظها
microsoft-error-back-admin = العودة إلى لوحة الإدارة
source-test-microsoft-ok = الاتصال بالتقويم من مايكروسوفت مقبول.
source-test-microsoft-failed = فشل اتصال تقويم مايكروسوفت. تحقق من الوصول إلى التقويم أو أعد الاتصال.
source-test-microsoft-credentials = تعذّر تحميل بيانات تسجيل الدخول في تقويم مايكروسوفت. أعد توصيل حسابك.
microsoft-callback-needs-https = قم بتعيين عنوان URL الأساسي العام إلى مصدر HTTPS، بدون مسار، لعرض عنوان URL لإعادة الاتصال للتسجيل.
source-form-backend-ews = تبادل مايكروسوفت في الموقع (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = إدارة إدارية
sources-admin-managed-title = تم توفيره من قبل المسؤول
sources-locked-notice = يدير مسؤولك الصلاحي التبادل مركزيًا. تم تعطيل إضافة مصادر تقويم إضافية.
sources-locked-by-admin = يتم تعطيل إضافة مصادر التقويم الشخصية من قبل المسؤول. يتم إدارة تقويم Exchange الخاص بك مركزيًا.
sources-managed-no-edit = يتم توفير مصدر هذا التقويم من قبل المسؤول ولا يمكن تحريره.
sources-managed-no-remove = يتم توفير مصدر هذا التقويم من قبل المسؤول ولا يمكن إزالته.
sources-managed-global-disabled = هذا المصدر يتم إدارته من قبل الإدارة، ولكن Exchange العالمي معطل.
admin-ews-title = التبادل (EWS): التقمص العالمي
admin-ews-help = قم بتكوين نقطة نهاية خدمة ويب واحدة لتبادل الخدمات وحساب خدمة يحمل دور <code>ApplicationImpersonation</code> RBAC. ثم يتم قراءة تقويم كل مستخدم من خلال التقمص، لذلك لا يدخلون أي بيانات اعتماد. PowerShell على Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-calrs@yourdomain</code>.
admin-ews-endpoint = النقطة النهائية
admin-ews-managed-count = المصادر المُدارة:
admin-ews-enable = تمكين Exchange العالمي عبر التقمص الشخصي
admin-ews-url = عنوان URL لنقطة النهاية الخاصة بـ EWS
admin-ews-username = اسم المستخدم لحساب الخدمة
admin-ews-password = كلمة مرور حساب الخدمة
admin-ews-password-keep = (اترك فارغًا للحفاظ على الحالة الحالية)
admin-ews-password-unchanged = (غير متغير)
admin-ews-password-placeholder = كلمة مرور حساب الخدمة
admin-ews-domain = نطاق صندوق البريد الإلكتروني
admin-ews-optional = (اختياري)
admin-ews-domain-help = املأ كلا الحقلين عندما يعرف العناوين calrs (AD UPN، بريد إلكتروني OIDC) وجودها في نطاق آخر غير صناديق البريد في Exchange. يتم إعادة كتابة عنوان واحد فقط في نطاق المستخدمين بالضبط، مع الحفاظ على الجزء المحلي: <code>alice@example.local</code> → <code>alice@example.com</code>. تُستخدم العناوين الموجودة في أي نطاق آخر كما هي. اترك كلا الحقلين فارغين لتظاهر بعنوان كل مستخدم calrs كما هو.
admin-ews-auto = التوفير التلقائي لجميع المستخدمين (الحاليين + المستقبليين)
admin-ews-auto-help = عند التحقق، يحصل كل مستخدم مفعل عنوانه موثوق عليه على مصدر Exchange مُدار: يتم إنشاء الحسابات التي أنشأها المستخدمون باستخدام calrs، وحسابات SSO التي تم التحقق من بريدها الإلكتروني بواسطة مزود الهوية، والعناوين المؤكدة أدناه. عند الحفظ هنا، يتم تشغيل الدفعة على الفور.
admin-ews-lock = منع المستخدمين العاديين من إضافة مصادر التقويم الخاصة بهم
admin-ews-lock-help = يمكن للمسؤولين تجاوز هذا القفل. تظل المصادر المضافة من قبل المستخدمين الموجودين موجودة حتى تقوم بحذفها.
admin-ews-disable-note = بينما تكون الميزة مغلقة، يتم الاحتفاظ بالمصادر المُدارة ولكن لا يتم مزامنتها، ولا يتم كتابة أي حجز إليها. عند إعادة تشغيلها، يتم إعادة تشغيلها مرة أخرى.
admin-ews-remove = إزالة المصادر المُدارة وتنظيف كلمة مرور الخدمة
admin-ews-remove-confirm = حذف كل مصدر تبادل تم إدارته، مع تخزين التقويمات وأوقات الانشغال calrs منه، وكلمة مرور الخدمة المخزنة؟ يتم إيقاف تبادل عالمي. تبقى الحجوزات المكتوبة بالفعل في صناديق البريد هناك.
admin-ews-notice-removed = تم إزالة المصادر المُدارة: { $count }. تم مسح كلمة مرور الخدمة وتم إيقاف Exchange العالمي. تظل الحجوزات المكتوبة بالفعل في صناديق البريد موجودة هناك.
admin-ews-notice-https-required = يجب أن يستخدم نقطة النهاية EWS https://: يتم إرسال كلمة مرور حساب الخدمة مع كل طلب. لم يتم حفظ أي شيء.
admin-ews-notice-password-cleared = تم حفظ الإعدادات. تم تغيير الطرف النهائي أو حساب الخدمة، لذلك تم مسح كلمة المرور المخزنة: يجب إدخالها مرة أخرى قبل أن يعمل Exchange العالمي.
admin-ews-notice-source-removed = تم إزالة المصدر المُدار، مع التقويمات المخزنة وأوقات الذروة.
admin-ews-row-remove = إزالة
admin-ews-row-remove-confirm = قم بإزالة مصدر تبادل { $email } المُدار، مع تقوائمه المؤرشفة وأوقات الذروة؟ إنشاء التوفير التلقائي يعيد إنشائه عند الحفظ التالي أو تأكيد الدخول أو تسجيل الدخول باستخدام SSO؛ إيقاف الحساب يمنعه من العمل.
admin-ews-trust-no-mailbox = لا شيء (أسماء العناوين لا تحتوي على صندوق بريد)
admin-ews-notice-selections-reset = تغيرت القراءات في بعض المصادر التي تم إدارتها في صندوق البريد، لذا تم إعادة اكتشاف تقويماتهم. أنواع الأحداث التي تم إعادة تعيين اختيار التقويم الخاص بها: { $count } (مدرجة في سجل الخادم).
admin-ews-notice-reconfirm = يقوم تجاوز النطاق الآن بتعيين بعض العناوين المؤكدة إلى صندوق بريد آخر. العناوين التي يجب تأكيدها مرة أخرى: { $count } (انظر القائمة أدناه).
admin-ews-row-taken-over = تم الاستيلاء عليه من { $user } في { $when }.
admin-ews-notice-trust-changed = لا شيء مؤكد: تم تغيير عنوان هذا الحساب أو صندوق البريد الذي يفتحه منذ عرض الصفحة. راجع القائمة مرة أخرى.
sources-managed-user-untrusted = هذا المصدر يتم إدارته من قبل الإدارة، ولكن عنوان الحساب لم يتم تأكيده بعد، لذا فهو غير متزامن.
sources-managed-user-suspended = هذا المصدر يتم إدارته من قبل المسؤول، ولكن الحساب معطل، لذا فهو غير متزامن.
admin-ews-save = حفظ إعدادات EWS
admin-ews-save-provision = حفظ وتوفير جميع المستخدمين الآن
admin-ews-status-title = حالة التزامن لكل مستخدم
admin-ews-status-summary = { $ok } من { $total } صناديق البريد المشتركة. سيظهر المستخدم الذي لا يمتلك صندوق بريد تبادل (على سبيل المثال، حساب إداري محلي) دائمًا خطأً. هذا متوقع.
admin-ews-col-user = مستخدم
admin-ews-col-mailbox = صندوق البريد
admin-ews-col-last-sync = آخر تكامل
admin-ews-col-status = الحالة
admin-ews-row-disabled = معطّل
admin-ews-row-synced = متزامن
admin-ews-row-never = لم يتم التزامن أبدًا
admin-ews-row-no-mailbox = لا صندوق بريد تبادل
admin-ews-notice-saved = تم حفظ إعدادات التبادل.
admin-ews-notice-provisioned = تم حفظ إعدادات التبادل. تم إنشاء مصادر مُدارة: { $count }.
admin-ews-notice-invalid-url = عنوان URL للنقطة النهائية لـ EWS غير صالح (http(s) فقط، لا يوجد عنوان خاص إلا إذا كان مدرجًا في القائمة المسموح بها). لم يتم حفظ أي شيء.
admin-ews-notice-incomplete = لتشغيل Exchange العالمي، قم بملء عنوان URL للنقطة النهائية، وحساب الخدمة وكلمة المرور الخاصة به. لم يتم حفظ أي شيء.
admin-ews-notice-provision-failed = تم حفظ الإعدادات، لكن عملية تأهيل المصادر المشغلة فشلت. راجع سجل الخادم.
admin-ews-registration-warning = التسجيل الذاتي مفتوح. الحسابات التي يتم إنشاؤها بهذه الطريقة لا تحصل على مصدر Exchange مُدار أبدًا، حتى مع "توفير جميع المستخدمين الآن": لا شيء يثبت أنهم يملكون عنوانهم. لمنح أحدها صندوق بريد، تأكد من العنوان أدناه، أو قم بتشغيل calrs user trust-email، بمجرد أن تعرف أنه يخص ذلك الشخص.
admin-ews-from-domain = مجال المستخدمين
admin-ews-notice-override-domains = يتطلب تجاوز نطاق صندوق البريد كلا النطاقين، كل منهما نطاقًا عاديًا مثل example.com: النطاق الذي يسجل فيه مستخدموك الدخول ونطاق صناديق البريد الخاصة بهم. لم يتم حفظ أي شيء.
admin-ews-notice-trusted = تم تأكيد العنوان. بينما يكون Exchange العالمي قيد التشغيل، يتم الآن إنشاء المصدر المُدار للمستخدم: انظر جدول الحالة.
admin-ews-row-suspended = الحساب معطل: غير متزامن
admin-ews-row-untrusted = العنوان غير مؤكد: غير متزامن
admin-ews-row-conflict = غير مُزوّد: مصدر مستخدم آخر يقرأ بالفعل هذا صندوق البريد الإلكتروني
admin-ews-trust-title = العناوين للتأكيد
admin-ews-trust-help = تتمتع هذه الحسابات الممكن تفعيلها في نطاقات البريد الإلكتروني المسموح بها بعنوان لا يملكه أحد (مسجلة ذاتيًا، أو تم إنشاؤها قبل وجود هذا التحقق)، لذلك لا تحصل على مصدر Exchange مُدار. تأكد من واحد فقط عندما تعرف أن العنوان يخص ذلك الشخص: التأكيد يسمح لـ calrs بقراءة تقويم صندوق البريد الخاص به.
admin-ews-trust-confirm = تأكيد
admin-ews-search = البحث حسب المستخدم أو صندوق البريد الإلكتروني
admin-ews-no-match = لا يوجد صندوق بريد أو عنوان مُدار لتأكيد مطابقة هذا البحث.
admin-ews-conflicts-more = صندوق البريد مستخدم بالفعل من قبل مستخدم آخر: يظهر { $shown } من { $total }.
admin-ews-http-warning = يستخدم الطرف النهائي http://: يتم إرسال كلمة مرور حساب الخدمة غير مشفرة. يفضل https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = إجازة
time-off-page-title = إجازة
time-off-heading = إجازة
time-off-subtitle = الفترات التي لا تقوم فيها بحجز أي مواعيد. كل نوع من الفعاليات التي تستضيفها يتبعها، سواء كانت شخصية أو جماعية. لا يرى الضيوف إلا أن هذه الأوقات غير متاحة.
time-off-upcoming = مخطط له
time-off-empty = لا يوجد إجازة مخطط لها.
time-off-kept-notice = يتم الاحتفاظ بالحجوزات التي تم إجراؤها بالفعل خلال فترة زمنية: إضافة إجازة لا تلغي شيئًا. يمكنك إلغاء الحجوزات أو إعادة جدولة الحجوزات من قسم الحجوزات إذا كنت بحاجة لذلك.
time-off-pending-notice = لا يمكن الآن الموافقة على الطلبات التي تنتظر موافقتك خلال فترة زمنية: رفضها، أو حذف إجازة العمل أولاً.
time-off-in-progress = قيد التقدم
time-off-entered-in = تم إدخاله في { $timezone }
time-off-delete = حذف
time-off-delete-confirm = حذف إجازة هذا الوقت؟ ستصبح الأوقات قابلة للحجز مرة أخرى.
time-off-add-heading = إضافة إجازة
time-off-from = من
time-off-to = إلى
time-off-time-optional = الوقت (اختياري)
time-off-times-help = اترك الأوقات فارغة لحظر الأيام بأكملها، بما في ذلك التواريخ. الأوقات موجودة في منطقتك الزمنية، { $timezone }.
time-off-label = ملاحظة (اختياري)
time-off-label-help = أنت فقط ترى ذلك، هنا وفي برنامج حل المشكلات. الضيوف وزملائك في الفريق لا يفعلون ذلك أبدًا.
time-off-team-admins-notice = يرى مشرفو فرقك ومشرفو الحالات تواريخ وأوقات إجازتك، وليس الملاحظة.
time-off-add-submit = إضافة إجازة
time-off-added = تم إضافة إجازة.
time-off-deleted = تم حذف إجازة الوقت.
time-off-range = { $start } إلى { $end }
time-off-at = { $date }، { $time }
time-off-same-day = { $date }، { $start } إلى { $end }
time-off-from-time = { $date }، من { $time }
time-off-until-time = { $date }، حتى { $time }
time-off-impersonating = أنت تعرض هذه الصفحة كـ { $name }. إجازة العمل للقراءة فقط بالنسبة لك هنا، والملخصات مخفية.
time-off-error-date = أدخل التواريخ بصيغة YYYY-MM-DD والساعات بصيغة HH:MM.
time-off-error-order = يجب أن يكون النهاية بعد البداية.
time-off-error-too-long = يمكن أن تستمر فترة الإجازة لمدة تصل إلى عام واحد.
time-off-error-past = لقد انتهت هذه الفترة بالفعل.
time-off-error-label = يمكن أن يتكون الملاحظة من 200 حرف كحد أقصى.
time-off-error-too-many = لديك بالفعل 100 دورة مخططة. احذف بعضها قبل إضافة المزيد.
time-off-hint = لحظر التواريخ في كل نوع من الأحداث في وقت واحد، استخدم { $link }.
troubleshoot-label-time-off = إجازة
troubleshoot-legend-time-off = إجازة

directory-all-favorites = جميع المفضلات
pager-label = صفحات
pager-range = { $from } إلى { $to } من { $total }
pager-previous = السابق
pager-next = التالي
admin-users-search = البحث
admin-figures-cached = تم حساب أرقام الحجوزات قبل { $seconds } ثوانٍ.

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = التطبيقات المتصلة
apps-heading = التطبيقات المتصلة
apps-subtitle = التطبيقات التي سمحت لها بالعمل كما تفعل أنت، مثل مساعدي الذكاء الاصطناعي المتصلين عبر MCP. إن إلغاء أحدها ينهي وصوله على الفور.
apps-approved = موافق عليه على { $date }
apps-last-used = آخر استخدام في { $date }.
apps-never-used = لم يتم استخدامه بعد
apps-revoke = إلغاء
apps-revoke-confirm = إلغاء الوصول لـ { $name }؟ يجب الموافقة على التطبيق مرة أخرى لإعادة الاتصال.
apps-revoked = تم إلغاء الوصول.
apps-empty = لا يوجد تطبيق متصل. يطلب عميل MCP موافقتك في المرة الأولى التي يتصل فيها.
oauth-slots = اقرأ أوقات الحجز للأنواع القابلة للحجز من الأحداث التي تديرها
oauth-bookings-read = اقرأ الحجوزات التي تستضيفها، مع تفاصيل الضيوف
oauth-bookings-write = احجز، ألغِ وأعد جدولة الحجوزات على أنواع الفعاليات التي تديرها، عن طريق إرسال رسائل بريد إلكتروني للضيوف.
oauth-api-closed = يطلب هذا التطبيق استخدام واجهة برمجة التطبيقات REST API، ولا يمكن استخدامها إلا من قِبل المسؤولين في هذه النسخة. لا يمكن الموافقة عليه.
api-tokens-page-title = رموز API
api-tokens-heading = رموز API
api-tokens-subtitle = الرموز التي تستخدمها نصوصك البرمجية الخاصة لتنفيذ واجهة برمجة التطبيقات REST calrs كما تفعل أنت. تعمل الرمز حتى تنتهي صلاحيتها أو تقوم بإلغاؤها.
api-tokens-not-allowed = يمكن للمسؤولين فقط إنشاء رموز API في هذه النسخة.
api-tokens-new = رمز جديد
api-tokens-name = الاسم
api-tokens-name-hint = ما هو الغرض منه، مثل مزامنة نظام إدارة علاقات العملاء (CRM)
api-tokens-scopes = التصاريح
api-tokens-expiry = ينتهي الصلاحية
api-tokens-expiry-7 = في 7 أيام
api-tokens-expiry-30 = في 30 يوماً
api-tokens-expiry-90 = في 90 يوماً
api-tokens-expiry-365 = في عام واحد
api-tokens-expiry-never = أبدًا
api-tokens-create = إنشاء الرمز
api-tokens-created = انسخ هذا الرمز الآن: يتم عرضه مرة واحدة فقط.
api-tokens-created-on = تم إنشاؤه في { $date }
api-tokens-expires-on = ينتهي الصلاحية في { $date }.
api-tokens-never-expires = لا ينتهي صلاحيته أبداً
api-tokens-revoke-confirm = سيتم إلغاء { $name }? البرامج النصية التي تستخدمه وتوقف عن العمل على الفور.
api-tokens-revoked = تم إلغاء الرمز.
api-tokens-empty = لا يوجد رمز API بعد.
api-tokens-error-name = امنح الرمز اسمًا لا يتجاوز 100 حرف.
api-tokens-error-scope = اختر إذنًا واحدًا على الأقل.
api-tokens-error-limit = لديك بالفعل 20 رمزًا. ألغِ واحدًا أولاً.
api-tokens-docs = يتم وصف كيفية استخدام الرمز في فصل REST API من الوثائق calrs.
api-docs-title = مرجع API
api-docs-subtitle = كل نقطة نهاية من calrs REST API، الموصوفة بواسطة هذه النسخة نفسها.
api-docs-closed = في هذه النسخة فقط يمكن للمسؤولين استخدام REST API.
api-docs-try = لمحاولة تقديم طلب، اختر التفويض والصق رمز وصول شخصي. لا تقوم هذه الصفحة بإرسال جلستك إلى واجهة برمجة التطبيقات (API).
api-docs-tokens = رموز API
api-docs-spec = وثيقة مفتوحة المصدر (JSON)
api-docs-guide = دليل REST API
api-docs-noscript = تحتاج المرجع التفاعلي إلى JavaScript. يصف مستند OpenAPI نفس واجهة برمجة التطبيقات (API).
admin-api-tokens = رموز API
admin-api-tokens-allow-all = دع جميع المستخدمين يستخدمون واجهة برمجة التطبيقات REST API
admin-api-tokens-allow-all-help = متوقف افتراضيًا: لا يمكن إنشاء رموز الوصول الشخصية أو ربط التطبيقات بـ REST API عبر OAuth إلا للمسؤولين، لأن كلتيهما تقرآن بيانات الضيوف. إيقاف هذا الإعداد يمنع رموز الوصول وتطبيقات API الخاصة بالمستخدمين الآخرين حتى يتم تفعيله مرة أخرى. لا يتأثر عملاء MCP.
admin-revoke-apps = إلغاء التطبيقات المتصلة ({ $count })

# Write destination per event type (#47)
etf-write-destination = اكتب الحجوزات المؤكدة إلى
etf-write-destination-default = الإعداد الافتراضي (الإعداد المصدر)
etf-write-destination-help = لنوع الحدث هذا فقط. يقوم الإعداد الافتراضي بكتابتها إلى تقويم الكتابة الخاص بكل مصدر من مصادرك. في نوع حدث الفريق، يغطي ذلك فقط الحجوزات التي تستضيفها.
etf-write-destination-team = يختار كل عضو المكان الذي يتم فيه كتابة الحجوزات التي يستضيفها، تحت { $link }.
sources-destinations-heading = الحجوزات حسب نوع الحدث
sources-destinations-help = اختر التقويم الذي تُكتب إليه الحجوزات المؤكدة لكل نوع من الأحداث. في حدث من نوع الفريق، يشمل ذلك الحجوزات التي تستضيفها؛ أما الأعضاء الآخرون فيختارون حجوزاتهم الخاصة. الحجوزات المكتوبة بالفعل تنتقل إلى موعد كتابتها التالي: إعادة جدولة، موافقة، محاولة أخرى أو مطالبة.
sources-destinations-saved = تم الحفظ. ستذهب الحجوزات الجديدة إلى التقويمات المختارة هنا.
write-destination-not-yours = لم يتم حفظ أي شيء: اختر أحد التقويمات الخاصة بك، لنوع الحدث الذي تستضيفه.
write-destination-unavailable = { $name } (غير متاح)
write-destination-refused = رفض هذا التقويم الحجز الأخير ({ $error })، والذي انتقل إلى إعداد المصدر بدلاً من ذلك. يحاول الحجز التالي مرة أخرى.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = webhooks
webhooks-back = العودة إلى أنواع الأحداث
webhooks-subtitle = يرسل calrs رسالة JSON موقعة إلى هذه العناوين عندما يتم إجراء حجز أو طلبه أو الموافقة عليه أو رفضه أو انتهاء صلاحيته أو إلغاؤه أو نقله.
webhooks-not-allowed = webhooks متاحة للمسؤولين فقط في هذه النسخة.
webhooks-endpoints = النقاط النهائية
webhooks-empty = لا توجد روابط ويب بعد. أضف واحدة أدناه لجعل calrs يبلغ نظامًا آخر عن حجوزاتك.
webhooks-scope = إرسال الأحداث لـ
webhooks-scope-personal = جميع أنواع الفعاليات الشخصية الخاصة بي
webhooks-scope-event-type = نوع الحدث: { $title }
webhooks-scope-team-event-type = نوع الحدث: { $title } ({ $team })
webhooks-added-by = تم الإضافة بواسطة { $name }
webhooks-state-off = تم إيقاف التشغيل
webhooks-never-sent = لم يتم إرسال أي شيء بعد
webhooks-state-ok = تم النجاح في التسليم الأخير
webhooks-state-failing = فشل التسليم الأخير
webhooks-queued =
    { $count ->
        [zero] { $count } عمليات تسليم في انتظار إعادة المحاولة
        [one] عملية تسليم واحدة في انتظار إعادة المحاولة
        [two] { $count } عمليات تسليم في انتظار إعادة المحاولة
        [few] { $count } عمليات تسليم في انتظار إعادة المحاولة
        [many] { $count } عمليات تسليم في انتظار إعادة المحاولة
        *[other] { $count } عمليات تسليم في انتظار إعادة المحاولة
    }
webhooks-gave-up =
        { $count ->
        [zero] { $count } تم التخلي عن التسليمات بعد كل محاولة إعادة المحاولة
        [one] يتم التخلي عن تسليم واحد بعد كل محاولة ثانية
        [two] { $count } تم التخلي عن التسليمات بعد كل محاولة إعادة المحاولة
        [few] { $count } تم التخلي عن التسليمات بعد كل محاولة إعادة المحاولة
        [many] { $count } تم التخلي عن التسليمات بعد كل محاولة إعادة المحاولة
        *[other] { $count } تم التخلي عن التسليمات بعد كل محاولة إعادة المحاولة
    }
webhooks-send-test = إرسال اختبار
webhooks-enable = شغّل
webhooks-disable = إيقاف التشغيل
webhooks-delete = إزالة
webhooks-delete-confirm = إزالة هذا البوابة الخلفية؟ تم إسقاط التوصيلات التي لا تزال في انتظارها.
webhooks-edit = تحرير
webhooks-url = عنوان URL
webhooks-url-hint = (https)
webhooks-secret = التوقيع السري
webhooks-secret-hint = (على الأقل { $min } حرف، علامات لكل طلب، لن تُعرض مرة أخرى)
webhooks-save = حفظ
webhooks-add = أضف رابط webhook
webhooks-add-submit = إضافة webhook
webhooks-privacy-note = تحتوي كل رسالة على اسم الضيف، وبريده الإلكتروني، ورقم هاتفه، والملاحظات. أرسلها فقط إلى نظام تثق به مع هذه البيانات.
webhooks-notice-created = تم إضافة webhook. استخدم "إرسال اختبار" للتحقق من وصوله.
webhooks-notice-updated = تم حفظ webhook.
webhooks-notice-deleted = تم إزالة webhook.
webhooks-notice-enabled = تم تفعيل webhook.
webhooks-notice-disabled = تم إيقاف webhook. تم إسقاط التسليمات التي كانت لا تزال في انتظارها.
webhooks-notice-test-ok = تم تسليم الاختبار: أجاب الطرف النهائي بحالة 2xx.
webhooks-error-url = أدخل عنوان URL كامل، مثل https://hooks.example.com/calrs.
webhooks-error-https = يجب أن يبدأ عنوان URL بـ https://. يعمل http البسيط فقط لمضيف على قائمة الموافقة للمضيفين الخاصين.
webhooks-error-credentials = قم بإزالة اسم المستخدم وكلمة المرور من الرابط: يوثق سر التوقيع calrs.
webhooks-error-secret = يجب أن يكون سر التوقيع يتراوح بين 16 إلى 256 حرفًا طويلًا.
webhooks-error-scope = لا يمكنك إضافة webhook إلى هذا النوع من الأحداث.
webhooks-error-limit = هذا النطاق يحتوي بالفعل على الحد الأقصى لـ 10 webhook.
webhooks-error-test = لم يتم تسليم الاختبار. يتم عرض السبب مع webhook.
admin-webhooks = webhooks الحجز
admin-webhooks-help =
        { $count ->
        [zero] { $count } يتم إعداد webhook على هذه النسخة.
        [one] تم إعداد webhook واحد على هذا المثيل.
        [two] { $count } يتم إعداد webhook على هذه النسخة.
        [few] { $count } يتم إعداد webhook على هذه النسخة.
        [many] { $count } يتم إعداد webhook على هذه النسخة.
        *[other] { $count } يتم إعداد webhook على هذه النسخة.
    }
admin-webhooks-allow-all = دع أي مستخدم يضيف webhook
admin-webhooks-allow-all-help = متوقف افتراضيًا: يرسل webhook أسماء الضيوف وعناوين بريدهم الإلكتروني وأرقام هواتفهم إلى عنوان يختاره المستخدم، لذا لا يمكن إلا للمسؤولين إضافة واحد. إيقاف هذا الإعداد يوقف webhooks التي أضافها المستخدمون الآخرون.
admin-webhooks-manage = إدارة webhook الخاص بك
webhooks-events = الفعاليات
webhooks-events-all = جميع الأحداث
webhooks-event-created = محجوز (مؤكد)
webhooks-event-requested = مطلوب (في انتظار الموافقة)
webhooks-event-confirmed = موافق عليه
webhooks-event-declined = رفض
webhooks-event-expired = منتهي الصلاحية وغير مستجابة
webhooks-event-cancelled = مُلغى
webhooks-event-rescheduled = تم إعادة جدولة
webhooks-error-events = اختر حدثًا واحدًا على الأقل.
webhooks-error-test-limit = كثير من الاختبارات في وقت قصير. انتظر بضع دقائق وحاول مرة أخرى.
webhooks-added-by-former = تم الإضافة بواسطة عضو سابق
webhooks-signature-help = يتم توقيع كل طلب: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> هو HMAC-SHA256 للجسم الخام، مفتاحًا مع سر التوقيع. يتم وصف الجسم والتحققات التي يجب على المستلم إجراؤها في صفحة webhook الخاص بالوثائق calrs.
webhooks-state-suspended = معلق: الشخص الذي أضافه لم يعد قادرًا على إدارة هذا النوع من الأحداث. انقله لإعادة البدء.
webhooks-adopt = السيطرة على
webhooks-notice-adopted = تم الاستيلاء على الويب هاك واستئنافه.
webhooks-event-claimed = تم الادعاء به من قبل مراقب
webhooks-error-address = لا يمكن استخدام هذا العنوان: calrs يرسل فقط إلى عناوين الإنترنت العامة، ما لم يكن المضيف على قائمة الموافقة للمضيفين الخاصين.
webhooks-adopt-help = إن تحويله إليك يجعلها ملكك ويعيد تشغيلها. تأكد من العنوان الذي يرسله وحدد سر توقيع جديد: قد يكون السر السابق معروفًا للشخص الذي أضافه. يتم إسقاط الطلبات التي لا تزال في انتظار التسليم.
webhooks-error-not-suspended = يمكن فقط استبدال webhook المعلق.
webhooks-error-new-secret = يشير عنوان URL الآن إلى مضيف آخر: أدخل سر توقيع جديد أيضًا.
webhooks-url-masked-hint = (الشخص الذي أضافه فقط هو من يرى الرابط الكامل: أدخله مرة أخرى للحفظ)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = اختر واحدًا
book-question-pick-one = حدد مربعًا واحدًا على الأقل.
book-question-read-policy = اقرأ السياسة
book-question-new-tab = (يفتح في علامة تبويب جديدة)
answer-yes = نعم
answer-no = لا
answer-agreed = موافق
answer-not-agreed = غير متفق عليه
answer-you-agreed = لقد وافقت
answer-you-did-not-agree = لم توافق
answer-agreed-recorded-by = موافق، تم التسجيل بواسطة { $name }
answer-recorded-for-you-by = تم تسجيله نيابة عنك بواسطة { $name }.
bookings-answers = الإجابات
validate-notes-required = يرجى إضافة ملاحظة للمضيف.
validate-question-required = يرجى الإجابة بـ "{ $question }".
validate-question-too-long = الإجابة على "{ $question }" طويلة جدًا.
validate-question-unknown-option = الإجابة على "{ $question }" ليست أحد الخيارات المقدمة.
validate-questions-invalid = لم يتمكن من قراءة أسئلة الحجز. أعد تحميل الصفحة وحاول مرة أخرى.
validate-questions-too-many = يمكن لنوع الحدث أن يطرح ما يصل إلى { $max } سؤال حجز.
validate-question-kind = السؤال { $position }: هذا النوع من الأسئلة غير متاح.
validate-question-kind-change = السؤال { $position }: السؤال المحفوظ يحافظ على نوعه. احذفه وأضف سؤالًا جديدًا بدلاً منه.
validate-question-label-empty = السؤال { $position }: السؤال فارغ.
validate-question-label-too-long = السؤال { $position }: السؤال طويل جدًا (200 حرف، 1000 للحقل الاختياري).
validate-question-help-too-long = السؤال { $position }: نص المساعدة طويل جدًا (بحد أقصى 500 حرف).
validate-question-options-few = السؤال { $position }: قدم خيارين على الأقل.
validate-question-options-many = السؤال { $position }: 30 خيارًا كحد أقصى.
validate-question-option-empty = السؤال { $position }: الاختيار فارغ.
validate-question-option-too-long = السؤال { $position }: الاختيار طويل جدًا (بحد أقصى 200 حرف).
validate-question-option-duplicate = السؤال { $position }: الخياران لهما نفس النص.
validate-question-link = السؤال { $position }: يجب أن يكون رابط السياسة عنوانًا كاملًا يبدأ بـ https:// أو http://.
etf-section-booking-form = نموذج الحجز
etf-booking-form-help = يقدم الضيوف دائمًا أسمائهم وبريدهم الإلكتروني. أضف الأسئلة التي يحتاجها هذا النوع من الفعاليات: يجيب الضيوف عليها عند الحجز، وتصلك الإجابات مع الحجز.
etf-notes-mode = حقل الملاحظات
etf-notes-mode-off = مخفي
etf-notes-mode-optional = اختياري
etf-notes-mode-required = مطلوب
etf-q-empty = لا توجد أسئلة بعد.
etf-q-add = أضف سؤالًا
etf-q-kind = النوع
etf-q-kind-short-text = نص قصير
etf-q-kind-long-text = نص طويل
etf-q-kind-single-choice = اختيار واحد
etf-q-kind-multiple-choice = عدة خيارات
etf-q-kind-checkbox = مربع الاختيار
etf-q-label = سؤال
etf-q-help = نص المساعدة
etf-q-required = مطلوب
etf-q-options = خيارات
etf-q-option = اختيار %1
etf-q-add-option = أضف خيارًا
etf-q-remove-option = إزالة هذا الخيار
etf-q-consent = تسجل هذه الصندوق الموافقة (سياسة الخصوصية، تسجيل)
etf-q-link = رابط السياسة
etf-q-link-help = اختياري. يظهر تحت الصندوق، ويفتح في علامة تبويب جديدة.
etf-q-in-calendar = اكتب الإجابة في حدث التقويم
etf-q-in-calendar-help = إيقافها للإجابات الحساسة: أي شخص يمكنه قراءة تقويمك سيراها.
etf-q-not-in-calendar = ليس في حدث التقويم
etf-q-consent-word = الموافقة
etf-q-edit = تحرير
etf-q-done = مكتمل
etf-q-move-up = تحرك للأعلى
etf-q-move-down = تحرك للأسفل
etf-q-remove = إزالة
etf-q-untitled = سؤال بدون عنوان
etf-q-kind-locked = السؤال المحفوظ يحافظ على طابعه.
etf-q-limit = بحد أقصى %1 أسئلة.
etf-q-preview = عرض صفحة الحجز
etf-q-key = مفتاح webhook: %1
etf-hint-questions-one = سؤال واحد
etf-hint-questions-other = %1 أسئلة
etf-hint-no-questions = لا أسئلة

# Language names, for the languages a host speaks (landing.rs).
language-name-en = إنجليزي
language-name-fr = فرنسي
language-name-de = ألماني
language-name-es = إسباني
language-name-it = إيطالي
language-name-pt = برتغالي
language-name-nl = هولندي
language-name-pl = بولندي
language-name-et = إستوني
language-name-ar = عربي
language-name-zh = صيني
language-name-ja = ياباني
language-name-ko = كوري
language-name-ru = روسي
language-name-uk = أوكراني
language-name-sv = سويدي
language-name-da = دانماركي
language-name-nb = نرويجي
language-name-fi = فنلندي
language-name-cs = تشيكي
language-name-ro = روماني
language-name-el = يوناني
language-name-tr = تركي
language-name-hi = هندي
language-name-he = عبري
language-name-hu = هنغاري

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = قسم
etf-section-placeholder = بدء العملية
etf-section-help = يتم تجميع الاجتماعات مع نفس القسم تحته على الصفحة العامة، كما هو موضح في النص.
etf-section-order-link = غيّر الترتيب
settings-based-in = مقرها في
settings-based-in-placeholder = باريس، فرنسا
settings-based-in-help = مدينة أو منطقة، تظهر تحت اسمك في صفحتك العامة.
settings-speaks = اللغات التي تتحدثها
settings-speaks-help = مظهرة تحت اسمك على صفحتك العامة، بلغة كل زائر.
page-order-heading = ترتيب صفحتك
page-order-team-heading = ترتيب الصفحة { $team }
page-order-subtitle = تظهر الأقسام والاجتماعات على الصفحة العامة بهذا الترتيب. يتم تعيين قسم الاجتماع في إعداداته.
page-order-back = رجوع
page-order-empty = لا توجد اجتماعات بعد.
page-order-up = تحرك للأعلى
page-order-down = تحرك للأسفل
page-order-section-up = تحرك { $section } للأعلى
page-order-section-down = تحرك { $section } للأسفل
page-order-type-up = انقل { $title } للأعلى
page-order-type-down = انقل { $title } للأسفل
page-order-not-listed = ليس على الصفحة العامة (معطلة، داخلية أو خاصة)
