// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الصلاه في وقتها';

  @override
  String get routeNotFound => 'الصفحة غير موجودة، يرجى المحاولة مرة أخرى.';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get okButton => 'حسناً';

  @override
  String get comingSoon => 'قريباً...';

  @override
  String get retryAgain => 'إعادة المحاولة';

  @override
  String get openLocationSettings => 'إعدادات الموقع';

  @override
  String get onboardingNotificationTitle => 'لا تفوّت صلاتك أبداً';

  @override
  String get onboardingNotificationSubtitle =>
      'اسمح بالإشعارات لإيقاظ شاشتك وسماع\nصوت الأذان العذب في أوقات الصلاة';

  @override
  String get allowNotificationsButton => 'تفعيل الإشعارات';

  @override
  String notificationPermissionError(String error) {
    return 'خطأ في صلاحية الإشعارات: $error';
  }

  @override
  String get onboardingLocationTitle => 'مواقيت صلاة دقيقة';

  @override
  String get onboardingLocationSubtitle =>
      'يرجى السماح بالوصول إلى الموقع لحساب\nمواقيت الصلاة بدقة لمدينتك';

  @override
  String get enableLocationButton => 'تفعيل الموقع الجغرافي';

  @override
  String get detectedLocation => 'الموقع محدد';

  @override
  String get loadingPrayer => 'جاري تحميل الصلاة...';

  @override
  String get loadingPrayerTimes => 'جاري تحميل مواقيت الصلاة...';

  @override
  String get noPrayerTimesFound => 'لم يتم العثور على مواقيت الصلاة';

  @override
  String nextPrayerLabel(String prayer) {
    return 'الصلاة القادمة: $prayer';
  }

  @override
  String get prayerAt => 'موعد الصلاة ';

  @override
  String get mandatoryAlarmActive => 'منبه الأذان مفعّل';

  @override
  String get dailyPrayerSchedule => 'جدول الصلوات اليومي';

  @override
  String get comingUpNext => 'الصلاة القادمة';

  @override
  String get alarmsArmed => '.. المنبهات مفعّلة';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerGeneral => 'الصلاة';

  @override
  String get adhanChannelName => 'إشعارات الأذان';

  @override
  String get adhanChannelDesc => 'قناة الأذان والتنبيهات لأوقات الصلاة';

  @override
  String adhanNotificationTitle(String prayer) {
    return 'حان وقت صلاة $prayer';
  }

  @override
  String get adhanNotificationBody => 'حيّ على الصلاة 🕌';

  @override
  String get errorLocationDisabled =>
      'خدمات الموقع متوقفة، يرجى تفعيل الـ GPS.';

  @override
  String get errorLocationDenied =>
      'تم رفض صلاحية الموقع، يرجى السماح بالوصول للموقع.';

  @override
  String get errorLocationPermanentlyDenied =>
      'صلاحية الموقع مرفوضة نهائياً، يرجى تفعيلها من إعدادات الهاتف.';

  @override
  String get errorLoadCityName => 'تعذّر تحديد اسم المدينة.';

  @override
  String get errorLoadPrayerTimes =>
      'تعذّر تحميل مواقيت الصلاة، يرجى المحاولة مرة أخرى.';

  @override
  String get unknownLocation => 'موقع غير معروف';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get alarmAndNotificationSection => 'التنبيهات والإشعارات';

  @override
  String get adhanSounds => 'أصوات الأذان';

  @override
  String get defaultOption => 'الافتراضي';

  @override
  String get restartPrayerTimeTitle => 'تحديث مواقيت الصلاة';

  @override
  String get restartPrayerTimeSubtitle =>
      'اضغط لتحديث الموقع وإعادة جدولة المنبهات';

  @override
  String get prayerTimesRefreshed => 'تم تحديث مواقيت الصلاة بنجاح';

  @override
  String get refreshingPrayerTimes => 'جاري تحديث المواقيت والمنبهات...';

  @override
  String get changingLanguage => 'جاري تغيير اللغة...';

  @override
  String get locationSection => 'الموقع الجغرافي';

  @override
  String get currentLocation => 'الموقع الحالي';

  @override
  String get cityNotFound => 'لم يتم تحديد المدينة';

  @override
  String autoDetectSubtitle(String city) {
    return '$city،\nتحدد تلقائي';
  }

  @override
  String get languageSection => 'اللغة';

  @override
  String get languageTileTitle => 'لغة التطبيق (العربية)';

  @override
  String get languageTileSubtitle => 'بدّل الزر لتغيير اللغة إلى الإنجليزية';

  @override
  String get supportAndInfoSection => 'الدعم والمعلومات';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get aboutAndRateUs => 'عن التطبيق وتقييمنا';

  @override
  String get versionNumber => 'الإصدار 1.2.0';

  @override
  String get developerName => 'أحمد البدري';

  @override
  String get developerRole => 'الصلاه في وقتها';

  @override
  String get developerBio =>
      'هل لديك استفسار أو اقتراح أو تحتاج إلى مساعدة؟ يسعدني تواصلك في أي وقت.';

  @override
  String get getInTouchSection => 'وسائل التواصل';

  @override
  String get portfolioTitle => 'Website';

  @override
  String get copyPortfolioTooltip => 'نسخ رابط الموقع';

  @override
  String get openPortfolioTooltip => 'فتح الموقع';

  @override
  String get whatsappTitle => 'واتساب';

  @override
  String whatsappSubtitle(String phone) {
    return 'محادثة عبر $phone';
  }

  @override
  String get chatAction => 'محادثة';

  @override
  String get sendEmailTitle => 'إرسال بريد إلكتروني';

  @override
  String get copyEmailTooltip => 'نسخ البريد';

  @override
  String get composeTooltip => 'مراسلة';

  @override
  String get linkedinTitle => 'حساب لينكدإن';

  @override
  String get connectAction => 'تواصل';

  @override
  String get sendQuickMessageSection => 'أرسل رسالة سريعة';

  @override
  String get subjectHint => 'الموضوع (مثال: اقتراح، مشكلة، رأي)';

  @override
  String get messageHint => 'اكتب رسالتك هنا...';

  @override
  String sendToEmail(String email) {
    return 'إرسال إلى $email';
  }

  @override
  String get contactReplyTime => 'نرد عادةً خلال 24 ساعة';

  @override
  String get couldNotLaunchAction =>
      'تعذّر فتح الرابط، يرجى المحاولة مرة أخرى.';

  @override
  String get whatsappDefaultMessage =>
      'السلام عليكم بشمهندس احمد بتواصل معاك بخصوص ابلكيشن Pray in time';

  @override
  String get emailDefaultSubject => 'دعم وملاحظات تطبيق صلاتي في وقتها';

  @override
  String get emailFeedbackSubject => 'ملاحظات حول تطبيق صلاتي في وقتها';

  @override
  String get portfolioLinkLabel => 'رابط الموقع';

  @override
  String get emailAddressLabel => 'البريد الإلكتروني';

  @override
  String copiedToClipboard(String label) {
    return 'تم نسخ $label إلى الحافظة';
  }

  @override
  String get privacyEmailSubject => 'صلاتي في وقتها - استفسار حول الخصوصية';

  @override
  String get privacyShieldTitle => 'خصوصيتك أمانة';

  @override
  String get privacyShieldDesc =>
      'يعمل التطبيق بالكامل على جهازك دون أي تتبع أو إعلانات أو جمع بيانات خارجي.';

  @override
  String get privacyBadgeOffline => 'يعمل بدون إنترنت';

  @override
  String get privacyBadgeNoAccounts => 'بدون حسابات';

  @override
  String get privacyBadgeZeroAds => 'بدون إعلانات';

  @override
  String get privacyOverviewTitle => 'نظرة عامة';

  @override
  String get privacyOverviewContent =>
      'مرحباً بك في تطبيق صلاتي في وقتها. خصوصيتك تمثل أولوية قصوى بالنسبة لنا. توضح سياسة الخصوصية هذه كيفية تعامل التطبيق مع بياناتك. باختصار: صُمم التطبيق بمعمارية تعمل بالكامل على جهازك أولاً، فنحن لا ندير أي خوادم خارجية ولا نجمع أو نبيع أو نشارك بياناتك الشخصية أبداً.';

  @override
  String get privacyLocationTitle => 'بيانات الموقع وتحديد المدينة';

  @override
  String get privacyLocationContent =>
      'لحساب مواقيت الصلاة الإسلامية بدقة (الفجر، الشروق، الظهر، العصر، المغرب، والعشاء) لمنطقتك، يطلب التطبيق صلاحية الوصول إلى موقع جهازك أثناء الاستخدام.\n\n• الحساب على الجهاز: تُعالج إحداثيات الـ GPS محلياً عبر معادلات فلكية دقيقة وتُحفظ على جهازك للعمل فوراً بدون إنترنت.\n• عرض اسم المدينة: يُستخدم محرك العناوين المدمج في نظام الهاتف لعرض اسم مدينتك/منطقتك داخل التطبيق وحفظه محلياً.\n• لا تتبع في الخلفية: لا يتم تتبع موقعك في الخلفية أو إرساله إلى أي خوادم خاصة بنا.';

  @override
  String get privacyAlarmsTitle => 'المنبهات وتشغيل صوت الأذان';

  @override
  String get privacyAlarmsContent =>
      'يقوم التطبيق بجدولة منبهات الصلاة لمدة تصل إلى 14 يوماً مقدماً مباشرةً على جهازك حتى لا تفوتك أي صلاة حتى لو كان التطبيق مغلقاً تماماً.\n\n• منبهات النظام الدقيقة: تُجدول محلياً عبر مدير المنبهات في أندرويد (AlarmClock) مع استعادة تلقائية بعد إعادة تشغيل الهاتف.\n• خدمة الصوت الأمامية: عند دخول وقت الصلاة، تعمل خدمة وسائط مؤقتة فقط لتشغيل صوت الأذان كاملاً وإظهار زر \"إيقاف الأذان\" في الإشعار، ثم تتوقف تلقائياً.\n• بدون خوادم إشعارات: لا نستخدم أي خدمات سحابية خارجية لإرسال التنبيهات.';

  @override
  String get privacyStorageTitle => 'الإعدادات والتخزين المحلي';

  @override
  String get privacyStorageContent =>
      'تُخزن البيانات مثل حالة البدء، لغة التطبيق، آخر إحداثيات محددة، اسم المدينة، جدول المنبهات المحلي، وطريقة الحساب حصرياً على جهازك عبر SharedPreferences.\n\n• لا يتطلب التطبيق إنشاء حساب أو تسجيل دخول.\n• تُحذف جميع البيانات المخزنة محلياً نهائياً بمجرد مسح بيانات التطبيق أو إلغاء تثبيته.';

  @override
  String get privacyThirdPartyTitle => 'خدمات الطرف الثالث والتتبع';

  @override
  String get privacyThirdPartyContent =>
      'لا يحتوي التطبيق على أي حزم تحليلات خارجية (Analytics) أو شبكات إعلانية أو وسطاء بيانات. نحن لا نتتبع سلوكك أو معرّفات جهازك أو عادات استخدامك.';

  @override
  String get permissionsUsedHeader => 'الصلاحيات المستخدمة';

  @override
  String get permLocationTitle => 'الموقع الجغرافي (أثناء الاستخدام)';

  @override
  String get permLocationDesc =>
      'يُستخدم لحساب مواقيت الصلاة محلياً وتحديد اسم مدينتك.';

  @override
  String get permNotificationsTitle => 'الإشعارات';

  @override
  String get permNotificationsDesc =>
      'لتنبيهك عند دخول وقت الصلاة وإظهار زر \"إيقاف الأذان\".';

  @override
  String get permExactAlarmsTitle => 'المنبهات الدقيقة';

  @override
  String get permExactAlarmsDesc =>
      'لإطلاق منبه الأذان في الثانية المحددة بدقة حتى في وضع سكون الهاتف.';

  @override
  String get permForegroundMediaTitle =>
      'تشغيل الوسائط في الخلفية وإيقاظ الجهاز';

  @override
  String get permForegroundMediaDesc =>
      'لتشغيل صوت الأذان كاملاً بوضوح حتى والشاشة مغلقة أو التطبيق مقفول.';

  @override
  String get permBootTitle => 'التشغيل بعد إعادة فتح الهاتف';

  @override
  String get permBootDesc =>
      'لاستعادة جدول منبهات الصلاة تلقائياً بعد إعادة تشغيل الهاتف.';

  @override
  String get privacyQuestionsTitle => 'هل لديك استفسار حول الخصوصية؟';

  @override
  String get privacyQuestionsDesc =>
      'إذا كان لديك أي سؤال أو اقتراح بخصوص سياسة الخصوصية، يسعدنا تواصلك معنا.';

  @override
  String privacyEmailButton(String email) {
    return 'البريد: $email';
  }

  @override
  String get privacyFooterVersion => 'صلاتي في وقتها • الإصدار 1.2.0';

  @override
  String get privacyLastUpdated => 'آخر تحديث: ديسمبر 2026';

  @override
  String get aboutHeroTagline =>
      'رفيقك الأمين لمواقيت الصلاة الدقيقة وتنبيهات الأذان الكاملة — صُمم بخصوصية وبساطة تامة.';

  @override
  String get rateUsCardTitle => 'هل أعجبك تطبيق صلاتي في وقتها؟';

  @override
  String get rateUsCardSubtitle =>
      'تقييمك بـ 5 نجوم على APKPure يساعد غيرك في الوصول للتطبيق ويشجعنا على إضافة المزيد من المميزات!';

  @override
  String get rateOnApkpureButton => 'اكتب تقييمك على APKPure';

  @override
  String get shareAndUpdatesHeader => 'المشاركة والتحديثات';

  @override
  String get shareAppTitle => 'شارك التطبيق (صدقة جارية)';

  @override
  String get shareAppSubtitle => 'أرسل رابط التحميل لأهلك وأصدقائك عبر واتساب';

  @override
  String get shareAction => 'مشاركة';

  @override
  String get copyAppLinkTitle => 'نسخ رابط تحميل التطبيق';

  @override
  String get copyAppLinkSubtitle => 'apkpure.com/pray-in-time';

  @override
  String get appLinkLabel => 'رابط التحميل';

  @override
  String get checkUpdatesTitle => 'التحقق من التحديثات';

  @override
  String get checkUpdatesSubtitle =>
      'حمّل أحدث إصدار رسمي من صفحة التطبيق على APKPure';

  @override
  String get openStoreAction => 'فتح';

  @override
  String shareWhatsappMessage(String url) {
    return '🕌 تطبيق صلاتي في وقتها (Pray in Time)\nمواقيت صلاة دقيقة ومنبه أذان كامل يعمل حتى والتطبيق مغلق وبدون إعلانات!\n\nحمّله الآن من APKPure:\n$url';
  }

  @override
  String get aboutCalculationHeader => 'طريقة الحساب والمميزات';

  @override
  String get calcMethodTitle => 'التقويم وطريقة الحساب';

  @override
  String get calcMethodDesc => 'الهيئة المصرية العامة للمساحة • المذهب الشافعي';

  @override
  String get alarmEngineTitle => 'محرك أذان تلقائي لمدة 14 يوماً';

  @override
  String get alarmEngineDesc =>
      'يعمل في الخلفية بدون إنترنت ويستعيد المنبهات بعد إعادة تشغيل الهاتف';

  @override
  String get aboutFooterText => 'صُنع بحب ❤️ لخدمة المسلمين في كل مكان';

  @override
  String get chooseAdhanSound => 'اختر صوت الأذان';

  @override
  String get chooseAdhanSoundHint =>
      'اضغط على المؤذن للاختيار، أو زر التشغيل للاستماع';

  @override
  String get adhanSoundDefault => 'الأذان بصوت الشيخ مشاري راشد العفاسي';

  @override
  String get adhanSoundDefaultSubtitle => 'مشاري راشد العفاسي';

  @override
  String get adhanSoundGazy => 'الشيخ محمد جازي';

  @override
  String get adhanSoundGazySubtitle => 'الاذان بصوت الشيخ محمد جازي';

  @override
  String get adhanSoundQatami => 'الشيخ ناصر القطامي';

  @override
  String get adhanSoundQatamiSubtitle => 'الاذان بصوت الشيخ ناصر القطامي';

  @override
  String get adhanSoundNaqshbandi => 'الشيخ سيد النقشبندي';

  @override
  String get adhanSoundNaqshbandiSubtitle => 'الأذان بصوت الشيخ سيد النقشبندي';

  @override
  String adhanSoundSaved(String name) {
    return 'تم اختيار صوت الأذان: $name';
  }

  @override
  String get saveButton => 'حفظ';

  @override
  String get backButton => 'رجوع';

  @override
  String get updateAvailableTitle => 'يتوفر تحديث جديد';

  @override
  String updateVersionBadge(String version) {
    return 'الإصدار $version';
  }

  @override
  String get updateWhatsNew => 'الجديد في هذا التحديث:';

  @override
  String get updateNowButton => 'تحديث الآن';

  @override
  String get updateLaterButton => 'لاحقاً';

  @override
  String get appearanceSection => 'المظهر';

  @override
  String get themeTileTitleLight => 'الوضع النهاري';

  @override
  String get themeTileTitleDark => 'الوضع الليلي';

  @override
  String get themeTileSubtitleToDark => 'بدّل للتحويل إلى الوضع الليلي';

  @override
  String get themeTileSubtitleToLight => 'بدّل للتحويل إلى الوضع النهاري';

  @override
  String get prayerRemindersTitle => 'التذكير قبل الصلاة';

  @override
  String get prayerRemindersSubtitle =>
      'قبل الصلوات بـ 15 دقيقة وقبل الفجر بـ 30 و15 دقيقة';

  @override
  String get prayerRemindersEnabled => 'تم تفعيل التذكير قبل الصلاة';

  @override
  String get prayerRemindersDisabled => 'تم إيقاف التذكير قبل الصلاة';

  @override
  String get whatsNewTitle => 'ما الجديد في هذا التحديث';

  @override
  String get whatsNewSubtitle => 'مزايا وتحسينات جديدة أصبحت جاهزة لك';

  @override
  String get whatsNewGotIt => 'تمام، فهمت';

  @override
  String get whatsNewLightModeTitle => 'الوضع النهاري والليلي';

  @override
  String get whatsNewLightModeDesc =>
      'بدّل في أي وقت بين الوضع النهاري والليلي من الإعدادات.';

  @override
  String get whatsNewWidgetsTitle => 'ويدجت الشاشة الرئيسية (4×2 و 2×2)';

  @override
  String get whatsNewWidgetsDesc =>
      'أضف الويدجت على شاشة هاتفك لمتابعة الصلاة القادمة والعداد مباشرة.';

  @override
  String get whatsNewRemindersTitle => 'التذكير قبل الصلاة بصوت هادئ';

  @override
  String get whatsNewRemindersDesc =>
      'تنبيه قبل كل صلاة بـ 15 دقيقة، وقبل الفجر بـ 30 و15 دقيقة.';

  @override
  String get whatsNewVolumeStopTitle => 'إيقاف الأذان بأزرار الصوت';

  @override
  String get whatsNewVolumeStopDesc =>
      'اضغط زر رفع أو خفض الصوت أثناء الأذان لإيقافه فوراً.';
}
