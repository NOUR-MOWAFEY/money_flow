// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ماني فلو';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navCharts => 'التقارير';

  @override
  String get navBudget => 'الميزانية';

  @override
  String get navHistory => 'السجل';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsUserDefault => 'المستخدم';

  @override
  String get settingsTapToEditProfile => 'اضغط لتعديل الملف الشخصي';

  @override
  String get settingsPreferences => 'التفضيلات';

  @override
  String get settingsPersonalization => 'التخصيص';

  @override
  String get settingsSecurityAndData => 'الأمان والبيانات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get languageSystem => 'لغة الجهاز';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageSubtitleSystem => 'اتباع لغة النظام تلقائياً';

  @override
  String get languageSubtitleEnglish => 'استخدام الواجهة الإنجليزية';

  @override
  String get languageSubtitleArabic => 'استخدام الواجهة العربية';

  @override
  String get settingsThemes => 'المظهر';

  @override
  String get settingsQuickCategories => 'الفئات السريعة';

  @override
  String get settingsQuickCategoriesMostUsedEmpty =>
      'الأكثر استخداماً (لا توجد معاملات بعد)';

  @override
  String settingsQuickCategoriesMostUsedActive(int count) {
    return 'الأكثر استخداماً (أفضل $count فئات)';
  }

  @override
  String get settingsQuickCategoriesEmpty =>
      'اختر حتى 4 فئات أو استخدم الأكثر استخداماً';

  @override
  String settingsQuickCategoriesPinned(int count, String names) {
    return '$count/4 مثبتة: $names';
  }

  @override
  String get settingsQuickAddWidget => 'أداة الإضافة السريعة';

  @override
  String settingsQuickAddWidgetSubtitle(String amounts, String currency) {
    return 'المبالغ: $amounts $currency';
  }

  @override
  String get settingsDefaultCurrency => 'العملة الافتراضية';

  @override
  String get settingsManageCategories => 'إدارة الفئات';

  @override
  String get settingsManageCategoriesSubtitle => 'نظّم فئاتك';

  @override
  String get settingsRecurringTransactions => 'المعاملات المتكررة';

  @override
  String get settingsRecurringTransactionsSubtitle =>
      'عرض وتعديل المعاملات المتكررة';

  @override
  String get settingsAutoShowKeyboard => 'إظهار لوحة المفاتيح تلقائياً';

  @override
  String get settingsAutoShowKeyboardOn =>
      'التركيز على المبلغ عند إضافة معاملة';

  @override
  String get settingsAutoShowKeyboardOff => 'اضغط على حقل المبلغ يدوياً';

  @override
  String get settingsDailyReminders => 'التذكيرات اليومية';

  @override
  String get settingsFingerprintPin => 'البصمة / رمز PIN';

  @override
  String get settingsFingerprintPinSubtitle => 'إعدادات القفل والبصمة ورمز PIN';

  @override
  String get settingsBackupData => 'نسخ احتياطي للبيانات';

  @override
  String get settingsBackupDataSubtitle => 'تصدير نسخة احتياطية بصيغة JSON';

  @override
  String get settingsRestoreData => 'استعادة البيانات';

  @override
  String get settingsRestoreDataSubtitle => 'الاستعادة من ملف نسخ احتياطي JSON';

  @override
  String get settingsResetData => 'إعادة تعيين البيانات';

  @override
  String get settingsResetDataSubtitle => 'حذف جميع البيانات نهائياً';

  @override
  String get reminderSummaryOff => 'متوقف';

  @override
  String get reminderModeAuto => 'تلقائي';

  @override
  String get reminderModeManual => 'يدوي';

  @override
  String reminderSummaryActive(String mode, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تذكيراً',
      few: 'تذكيرات',
      two: 'تذكيران',
      one: 'تذكير',
    );
    return '$mode · $count $_temp0 يومياً';
  }

  @override
  String get themeStyleLight => 'فاتح';

  @override
  String get themeStyleLightSubtitle => 'خلفيات ساطعة واضحة';

  @override
  String get themeStyleDark => 'داكن';

  @override
  String get themeStyleDarkSubtitle => 'خلفيات داكنة متوازنة';

  @override
  String get themeStylePureDark => 'داكن خالص';

  @override
  String get themeStylePureDarkSubtitle => 'أسود خالص لشاشات OLED';

  @override
  String get themeStyleTinted => 'ملوّن';

  @override
  String get themeStyleTintedSubtitle => 'داكن بلمسة لونية';

  @override
  String get themeAppearance => 'المظهر';

  @override
  String get themePrimaryColor => 'اللون الأساسي';

  @override
  String get themePreview => 'معاينة';

  @override
  String get themePrimaryButton => 'الزر الرئيسي';

  @override
  String get themeDefaultTag => '• افتراضي';

  @override
  String get themeDefaultWord => 'افتراضي';

  @override
  String get themeCustomColor => 'لون مخصص';

  @override
  String get themeCustomColorActive => 'لون مخصص مفعّل';

  @override
  String get themeCustomColorPick => 'اختر أي لون أساسي من عجلة الألوان';

  @override
  String get themePickCustomColor => 'اختر لوناً مخصصاً';

  @override
  String get themeDarkenedContrast => 'تم تعتيمه لتحسين تباين الأزرار';

  @override
  String get themeApply => 'تطبيق';

  @override
  String get themeResetToDefault => 'إعادة للافتراضي';

  @override
  String get themeColorOceanBlue => 'أزرق محيطي';

  @override
  String get themeColorRoyalIndigo => 'نيلي ملكي';

  @override
  String get themeColorViolet => 'بنفسجي';

  @override
  String get themeColorFuchsia => 'فوشيا';

  @override
  String get themeColorRose => 'وردي';

  @override
  String get themeColorCrimson => 'قرمزي';

  @override
  String get themeColorSunsetOrange => 'برتقالي غروب';

  @override
  String get themeColorAmber => 'كهرماني';

  @override
  String get themeColorEmerald => 'زمردي';

  @override
  String get themeColorTeal => 'تركوازي';

  @override
  String get themeColorCustom => 'مخصص';

  @override
  String themeColorWithDefault(String name) {
    return '$name (افتراضي)';
  }

  @override
  String get homeHello => 'مرحباً،';

  @override
  String get homeShowBalance => 'إظهار الرصيد';

  @override
  String get homeHideBalance => 'إخفاء الرصيد';

  @override
  String get homeEnvironments => 'المحافظ المخصصة';

  @override
  String get homeManage => 'إدارة';

  @override
  String get homeNoActiveEnvironments => 'لا توجد محافظ نشطة';

  @override
  String get homeNoActiveEnvironmentsSubtitle =>
      'خصّص وافصل أموالك للرحلات أو المناسبات أو ميزانيات محددة.';

  @override
  String get homeCreateEnvironment => 'إنشاء محفظة';

  @override
  String homeClosedEnvironments(int count) {
    return 'المحافظ المغلقة ($count)';
  }

  @override
  String get homeCurrentBalance => 'الرصيد الحالي';

  @override
  String get homeViewTotalBalanceTooltip => 'عرض تفاصيل الرصيد الإجمالي';

  @override
  String get homeLoadingBalance => 'جارٍ التحميل...';

  @override
  String get homeFailedLoadBalance => 'تعذر تحميل الرصيد';

  @override
  String get homeLatestTransactions => 'أحدث المعاملات';

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get envDeductedFromMain => 'مخصومة من الرصيد الرئيسي';

  @override
  String get envNotDeductedFromMain => 'غير مخصومة من الرصيد الرئيسي';

  @override
  String get envClosed => 'مغلقة';

  @override
  String envOfAmount(String amount) {
    return 'من $amount';
  }

  @override
  String get historyTitle => 'سجل المعاملات';

  @override
  String get historySubtitle => 'ابحث وصفّ وراجع جميع معاملاتك';

  @override
  String get historySearchHint => 'ابحث بالعنوان أو المبلغ...';

  @override
  String get historyScrollToTop => 'العودة للأعلى';

  @override
  String get historyAll => 'الكل';

  @override
  String get historyExpenses => 'المصروفات';

  @override
  String get historyIncome => 'الدخل';

  @override
  String get historyDate => 'التاريخ';

  @override
  String get historyCategory => 'الفئة';

  @override
  String get historyAllTime => 'كل الأوقات';

  @override
  String get historyThisWeek => 'هذا الأسبوع';

  @override
  String get historyThisMonth => 'هذا الشهر';

  @override
  String get historyCustomRange => 'نطاق مخصص';

  @override
  String get historyNewestFirst => 'الأحدث أولاً';

  @override
  String get historyOldestFirst => 'الأقدم أولاً';

  @override
  String get historyHighestAmount => 'الأعلى مبلغاً';

  @override
  String get historyLowestAmount => 'الأقل مبلغاً';

  @override
  String get historySelectDateRange => 'اختر النطاق الزمني';

  @override
  String get historyFilterByCategory => 'تصفية حسب الفئة';

  @override
  String get historyAllCategories => 'جميع الفئات';

  @override
  String get historySortTransactions => 'ترتيب المعاملات';

  @override
  String get historyResetAll => 'إعادة تعيين الكل';

  @override
  String historyTransactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'معاملة',
      few: 'معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: 'معاملة',
    );
    return '$count $_temp0';
  }

  @override
  String get historyNet => 'الصافي: ';

  @override
  String get historyNoMatching => 'لا توجد معاملات مطابقة';

  @override
  String get historyNoMatchingSubtitle =>
      'جرّب تغيير عوامل التصفية أو كلمات البحث';

  @override
  String get historyNoTransactions => 'لا توجد معاملات بعد';

  @override
  String get historyNoTransactionsSubtitle =>
      'أضف معاملتك الأولى لعرض السجل هنا';

  @override
  String get historyResetFilters => 'إعادة تعيين الفلاتر';

  @override
  String get txAddTitle => 'إضافة معاملة';

  @override
  String get txEditTitle => 'تعديل المعاملة';

  @override
  String get txAddButton => 'إضافة';

  @override
  String get txEditButton => 'تعديل';

  @override
  String get txSaveButton => 'حفظ';

  @override
  String get selectCategoryTitle => 'اختر الفئة';

  @override
  String get txExpenses => 'المصروفات';

  @override
  String get txIncome => 'الدخل';

  @override
  String get budgetTitle => 'الميزانية';

  @override
  String get budgetSubtitle => 'حدّد حدود الإنفاق وتابع تقدمك';

  @override
  String get budgetHistoryTooltip => 'سجل الميزانيات';

  @override
  String get budgetEmptyMessage =>
      'لا توجد ميزانيات بعد.\nاضغط + لإضافة أول حد إنفاق.';

  @override
  String get budgetPeriodWeekly => 'أسبوعي';

  @override
  String get budgetPeriodMonthly => 'شهري';

  @override
  String get reportsTitle => 'التقارير';

  @override
  String get reportsPeriodDaily => 'يومي';

  @override
  String get reportsPeriodWeekly => 'أسبوعي';

  @override
  String get reportsPeriodMonthly => 'شهري';

  @override
  String get reportsAvgDailySpend => 'متوسط الإنفاق اليومي';

  @override
  String reportsOverDays(int days) {
    return 'خلال $days يوماً';
  }

  @override
  String reportsVsPrev(String arrow, String percent) {
    return '$arrow $percent% مقارنة بالسابق';
  }

  @override
  String get reportsNetCashFlow => 'صافي التدفق النقدي';

  @override
  String get reportsNoIncomeLogged => 'لم يُسجل دخل بعد';

  @override
  String reportsSavingsPercent(String percent) {
    return 'الادخار: $percent%';
  }

  @override
  String get reportsTopCategory => 'أعلى فئة';

  @override
  String get reportsNone => 'لا يوجد';

  @override
  String get reportsNoExpensesYet => 'لا توجد مصروفات بعد';

  @override
  String get reportsAvgExpense => 'متوسط المصروف';

  @override
  String reportsTransactionsCount(int count) {
    return '$count معاملات';
  }

  @override
  String get reportsPeriodHighlights => 'أبرز نتائج الفترة';

  @override
  String get reportsHighestSpendDay => 'أعلى يوم إنفاقاً';

  @override
  String get reportsLargestExpense => 'أكبر مصروف';

  @override
  String get reportsNoSpendDays => 'أيام بدون إنفاق';

  @override
  String get reportsNoExpenses => 'لا توجد مصروفات';

  @override
  String reportsDaysRatio(int noSpend, int total) {
    return '$noSpend / $total يوماً';
  }

  @override
  String get reportsCategoryNets => 'صافي الفئات';

  @override
  String reportsSeeAllCount(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get reportsNoCategoryActivity => 'لا يوجد نشاط للفئات في هذه الفترة';

  @override
  String get reportsIncomeAndExpenses => 'الدخل والمصروفات';

  @override
  String get reportsSpendingBreakdown => 'توزيع المصروفات';

  @override
  String get reportsNoExpensesPeriod => 'لا توجد مصروفات لهذه الفترة';

  @override
  String get reportsNetIncome => 'صافي الدخل';

  @override
  String get reportsNetExpense => 'صافي المصروفات';

  @override
  String reportsTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتان',
      one: 'معاملة واحدة',
      zero: '0 معاملة',
    );
    return '$_temp0';
  }

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonReset => 'إعادة تعيين';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonYes => 'نعم';

  @override
  String get commonNo => 'لا';

  @override
  String get commonToday => 'اليوم';

  @override
  String get commonYesterday => 'أمس';

  @override
  String get commonAreYouSure => 'هل أنت متأكد؟';

  @override
  String get commonProceedPrompt => 'هل تريد حقاً المتابعة؟';

  @override
  String get valEnterAmount => 'يرجى إدخال المبلغ';

  @override
  String get valChooseCategory => 'يرجى اختيار فئة';

  @override
  String get valCategoryUnavailable =>
      'الفئة المختارة لم تعد متوفرة. يرجى اختيار فئة أخرى';

  @override
  String get valRequiredField => 'حقل مطلوب';

  @override
  String get valMaxTwoLines => 'أدخل سطرين كحد أقصى';

  @override
  String get valMaxTenLetters => 'يجب ألا يتجاوز كل سطر 10 أحرف';

  @override
  String get txMostUsedCategories => 'الفئات الأكثر استخداماً';

  @override
  String get txPinnedCategories => 'الفئات المثبتة';

  @override
  String get txEnvTransactionTitle => 'معاملة مرتبطة بمحفظة';

  @override
  String txEnvTransactionBody(String title) {
    return 'هذه المعاملة مرتبطة بمحفظة (\"$title\").\n\nللحفاظ على توازن الميزانية والرصيد، لا يمكن تعديلها أو حذفها مباشرة من المعاملات. يمكنك إدارتها أو شحنها أو تسويتها من قسم المحافظ المخصصة.';
  }

  @override
  String get txUnderstood => 'حسناً';

  @override
  String get calcTitle => 'الآلة الحاسبة';

  @override
  String get catSearchHint => 'ابحث عن فئة';

  @override
  String get totalBalanceTitle => 'إجمالي الرصيد';

  @override
  String get totalBalanceSubtitle => 'الرصيد الرئيسي + المحافظ المخصصة';

  @override
  String get totalBalanceMainLedger => 'الرصيد الرئيسي';

  @override
  String get totalBalanceMainLedgerBalance => 'رصيد الحساب الرئيسي';

  @override
  String get totalBalanceMainLedgerDesc => 'الحساب الأساسي والمعاملات النقدية';

  @override
  String get totalBalanceTotalInflow => 'إجمالي الوارد';

  @override
  String get totalBalanceTotalOutflow => 'إجمالي المنصرف';

  @override
  String totalBalanceRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'معاملة مسجلة',
      few: 'معاملات مسجلة',
      two: 'معاملتان مسجلتان',
      one: 'معاملة مسجلة',
      zero: 'معاملة مسجلة',
    );
    return '$count $_temp0';
  }

  @override
  String get totalBalanceViewHistory => 'عرض السجل';

  @override
  String get secTitle => 'الأمان';

  @override
  String get secAuthentication => 'المصادقة';

  @override
  String get secPinManagement => 'إدارة رمز PIN';

  @override
  String get secAppLock => 'قفل التطبيق';

  @override
  String secAppLockActive(String lengthLabel) {
    return 'التطبيق محمي برمز PIN من $lengthLabel';
  }

  @override
  String secAppLockInactive(String lengthLabel) {
    return 'فعّل رمز PIN من $lengthLabel لتأمين التطبيق';
  }

  @override
  String get secBiometrics => 'البصمة / المصادقة الحيوية';

  @override
  String get secBiometricsUnsupported =>
      'المصادقة الحيوية غير مدعومة على هذا الجهاز';

  @override
  String get secBiometricsEnableLockFirst => 'فعّل قفل التطبيق أولاً';

  @override
  String get secBiometricsUnlockDesc => 'الفتح باستخدام بصمة الإصبع أو الوجه';

  @override
  String get secPinLength => 'طول رمز PIN';

  @override
  String secPinLengthActive(String lengthLabel) {
    return 'يتم استخدام رمز $lengthLabel (يتحقق من الرمز الحالي للتبديل)';
  }

  @override
  String get secPinLengthInactive => 'اختر 4 أو 6 أرقام لرمز PIN';

  @override
  String secDigitsCount(int count) {
    return '$count أرقام';
  }

  @override
  String get secChangePin => 'تغيير رمز PIN';

  @override
  String secChangePinActive(String lengthLabel) {
    return 'حدّث رمز PIN الحالي ($lengthLabel)';
  }

  @override
  String get secChangePinInactive => 'فعّل قفل التطبيق لتعيين رمز PIN';

  @override
  String get secLocalSecurityTitle => 'أمان محلي متكامل';

  @override
  String secLocalSecurityDesc(String lengthLabel) {
    return 'يتم تشفير رمز PIN ($lengthLabel) بخوارزمية SHA-256 وحفظه حصرياً داخل التخزين الآمن على جهازك.';
  }

  @override
  String get secWelcomeBack => 'مرحباً بعودتك';

  @override
  String secEnterPinAccess(String lengthLabel) {
    return 'أدخل رمز PIN ($lengthLabel) للوصول إلى ماني فلو';
  }

  @override
  String get secClear => 'مسح';

  @override
  String get secAppLockEnabledToast => 'تم تفعيل قفل التطبيق بنجاح';

  @override
  String get secConfirmPinToDisable => 'أكد رمز PIN للتعطيل';

  @override
  String get secAppLockDisabledToast => 'تم تعطيل قفل التطبيق';

  @override
  String get secBiometricEnabledToast => 'تم تفعيل الفتح بالبصمة';

  @override
  String get secBiometricDisabledToast => 'تم تعطيل الفتح بالبصمة';

  @override
  String get secBiometricFailedToast =>
      'تم إلغاء المصادقة الحيوية أو أنها غير متوفرة';

  @override
  String get secPinChangedToast => 'تم تغيير رمز PIN بنجاح';

  @override
  String secSwitchPinTitle(int length) {
    return 'التبديل إلى رمز من $length أرقام';
  }

  @override
  String secPinUpdatedToast(int length) {
    return 'تم تحديث رمز PIN إلى $length أرقام';
  }

  @override
  String get dmBackupTitle => 'النسخ الاحتياطي';

  @override
  String get dmBackupSavedToast => 'تم حفظ النسخة الاحتياطية على الجهاز بنجاح!';

  @override
  String get dmBackupSharedToast => 'تمت مشاركة ملف النسخة الاحتياطية بنجاح!';

  @override
  String get dmWhatToBackup => 'ماذا تريد أن تنسخ احتياطياً؟';

  @override
  String get dmSafeOffline => 'آمن ودون إنترنت';

  @override
  String get dmBackupSafeDesc =>
      'يتم إنشاء النسخة الاحتياطية مباشرة على جهازك كملف JSON. لا يتم إرسال أي بيانات إلى خوادم خارجية.';

  @override
  String get dmSelectAtLeastOneBackup =>
      'يرجى اختيار عنصر واحد على الأقل للنسخ الاحتياطي.';

  @override
  String get dmExportJsonFile => 'تصدير ملف JSON';

  @override
  String get dmExportBackup => 'تصدير النسخة الاحتياطية';

  @override
  String get dmExportChooseHow => 'اختر طريقة تصدير ملف النسخة الاحتياطية JSON';

  @override
  String get dmSaveToDevice => 'حفظ على الجهاز';

  @override
  String get dmSaveToDeviceDesc => 'اختر مجلداً على جهازك لحفظ الملف';

  @override
  String get dmShareBackup => 'مشاركة النسخة الاحتياطية';

  @override
  String get dmShareBackupDesc =>
      'إرسال عبر واتساب أو Google Drive أو البريد...';

  @override
  String get dmSelectAll => 'تحديد الكل';

  @override
  String get dmRestoreTitle => 'استعادة البيانات';

  @override
  String dmRestoredSuccessToast(int count) {
    return 'تمت استعادة $count عنصر بنجاح!';
  }

  @override
  String get dmRestoreFromBackup => 'الاستعادة من نسخة احتياطية';

  @override
  String get dmRestoreIntro =>
      'استورد المعاملات والفئات والميزانيات والإعدادات من ملف JSON محفوظ مسبقاً.';

  @override
  String get dmRestoreSafeDesc =>
      'تتم معالجة ملف النسخة الاحتياطية JSON بالكامل على جهازك. لا يتم رفع أو إرسال أي بيانات خارجياً.';

  @override
  String get dmRestoreFlexibleTitle => 'خيارات مرنة';

  @override
  String get dmRestoreFlexibleDesc =>
      'بعد اختيار ملف النسخة الاحتياطية، يمكنك معاينة جميع السجلات واختيار عناصر محددة والدمج أو الاستبدال.';

  @override
  String get dmReadingFile => 'جارٍ قراءة ملف النسخة الاحتياطية...';

  @override
  String get dmSelectBackupFile => 'اختر ملف النسخة الاحتياطية';

  @override
  String get dmSelectBackupFileDesc =>
      'اضغط لتصفح جهازك واختيار ملف نسخ احتياطي لتطبيق ماني فلو (.json)';

  @override
  String get dmBrowseFiles => 'تصفح الملفات';

  @override
  String get dmUnknownDate => 'تاريخ غير معروف';

  @override
  String dmExportedLabel(String date) {
    return 'تاريخ التصدير: $date';
  }

  @override
  String get dmChangeFile => 'تغيير';

  @override
  String dmTotalItemsFound(int count) {
    return 'تم العثور على $count عنصر في النسخة الاحتياطية';
  }

  @override
  String get dmWhatToRestore => 'ماذا تريد أن تستعيد؟';

  @override
  String get dmSelectAtLeastOneRestore =>
      'يرجى اختيار عنصر واحد على الأقل للاستعادة.';

  @override
  String get dmRestoreSelectedData => 'استعادة البيانات المحددة';

  @override
  String get dmRestoreMode => 'وضع الاستعادة';

  @override
  String get dmRestoreMergeTitle => 'الدمج مع البيانات الحالية';

  @override
  String get dmRestoreMergeDesc =>
      'الاحتفاظ بالبيانات الحالية وإضافة السجلات من النسخة الاحتياطية دون حذف أي شيء.';

  @override
  String get dmRestoreReplaceTitle => 'استبدال البيانات الحالية';

  @override
  String get dmRestoreReplaceDesc =>
      'مسح السجلات الحالية للأنواع المحددة واستبدالها بعناصر النسخة الاحتياطية.';

  @override
  String get dmConfirmRestore => 'تأكيد الاستعادة';

  @override
  String dmConfirmRestoreReplaceDesc(int count) {
    return 'تنبيه: لقد اخترت \"استبدال البيانات الحالية\". سيتم مسح البيانات الحالية للأنواع المحددة واستبدالها بـ $count سجل من هذه النسخة.';
  }

  @override
  String dmConfirmRestoreMergeDesc(int count) {
    return 'سيتم دمج البيانات المحددة ($count عنصر) مع بياناتك الحالية دون حذف أي شيء.';
  }

  @override
  String get dmCannotUndone => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get dmRestoreNow => 'استعادة الآن';

  @override
  String get dmResetTitle => 'إعادة تعيين البيانات';

  @override
  String dmResetSuccessToast(int count) {
    return 'تم حذف $count سجل بنجاح.';
  }

  @override
  String get dmWhatToReset => 'ماذا تريد أن تعيد تعيينه؟';

  @override
  String get dmPermanentAction => 'إجراء دائم';

  @override
  String get dmPermanentActionDesc =>
      'لا يمكن استرداد البيانات المحذوفة. نوصي بشدة بتصدير نسخة احتياطية قبل إعادة التعيين.';

  @override
  String get dmSelectAtLeastOneReset =>
      'يرجى اختيار عنصر واحد على الأقل لإعادة التعيين.';

  @override
  String get dmResetSelectedData => 'إعادة تعيين البيانات المحددة';

  @override
  String get dmPermanentlyDeleteTitle => 'حذف نهائي؟';

  @override
  String dmPermanentlyDeleteDesc(int count) {
    return 'هل أنت متأكد من حذف $count سجل محدد؟ سيؤدي هذا إلى مسح بياناتك نهائياً من هذا الجهاز.';
  }

  @override
  String get dmResetWarning =>
      'لا يمكن التراجع عن هذا الإجراء. يُنصح بتصدير نسخة احتياطية أولاً.';

  @override
  String get dmTypeTransactions => 'المعاملات';

  @override
  String get dmTypeCategories => 'الفئات';

  @override
  String get dmTypePinnedCategories => 'الفئات المثبتة';

  @override
  String get dmTypeBudgets => 'الميزانيات';

  @override
  String get dmTypeRecurringTransactions => 'المعاملات المتكررة';

  @override
  String get dmTypeEnvironments => 'المحافظ المخصصة';

  @override
  String get dmTypeUserProfile => 'الملف الشخصي والإعدادات';

  @override
  String get catFood => 'طعام';

  @override
  String get catTransport => 'مواصلات';

  @override
  String get catShopping => 'تسوق';

  @override
  String get catBills => 'فواتير';

  @override
  String get catRent => 'إيجار';

  @override
  String get catHealth => 'صحة';

  @override
  String get catEducation => 'تعليم';

  @override
  String get catEntertainment => 'ترفيه';

  @override
  String get catTravel => 'سفر';

  @override
  String get catGroceries => 'بقالة';

  @override
  String get catSubscriptions => 'اشتراكات';

  @override
  String get catCoffee => 'قهوة';

  @override
  String get catFitness => 'لياقة';

  @override
  String get catBeauty => 'تجميل';

  @override
  String get catClothing => 'ملابس';

  @override
  String get catElectronics => 'إلكترونيات';

  @override
  String get catFuel => 'وقود';

  @override
  String get catInsurance => 'تأمين';

  @override
  String get catRepairs => 'صيانة';

  @override
  String get catPets => 'حيوانات أليفة';

  @override
  String get catKids => 'أطفال';

  @override
  String get catBooks => 'كتب';

  @override
  String get catCharity => 'صدقة';

  @override
  String get catGifts => 'هدايا';

  @override
  String get catOther => 'أخرى';

  @override
  String get catSalary => 'راتب';

  @override
  String get catFreelance => 'عمل حر';

  @override
  String get catBusiness => 'أعمال';

  @override
  String get catInvestment => 'استثمار';

  @override
  String get catGift => 'هدية';

  @override
  String get catBonus => 'مكافأة';

  @override
  String get catCommission => 'عمولة';

  @override
  String get catSideHustle => 'دخل إضافي';

  @override
  String get catSelling => 'مبيعات';

  @override
  String get catRefund => 'استرداد';

  @override
  String get catDeleted => 'فئة محذوفة';

  @override
  String get catDefault => 'فئة';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get envStatusActive => 'نشط';

  @override
  String get notifChannelName => 'التذكيرات اليومية للمعاملات';

  @override
  String get notifChannelDescription => 'تذكيرات لتسجيل دخلك ومصروفاتك اليومية';

  @override
  String get onboardingBrandName => 'ماني فلو';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingSlide1Title => 'تتبّع كل قرش';

  @override
  String get onboardingSlide1Desc =>
      'سجّل دخلك ومصروفاتك اليومية بسهولة مع الفئات والملاحظات وحساب الرصيد الفوري في الوقت الحقيقي.';

  @override
  String get onboardingSlide2Title => 'ضع ميزانيات ذكية';

  @override
  String get onboardingSlide2Desc =>
      'حدّد حدود إنفاق شهرية أو أسبوعية للفئات للالتزام بميزانيتك وادخار المزيد من المال.';

  @override
  String get onboardingSlide3Title => 'رؤى ورسوم بيانية واضحة';

  @override
  String get onboardingSlide3Desc =>
      'احصل على رؤية شاملة لعاداتك المالية عبر رسوم بيانية تفاعلية وتحليلات تفصيلية للإنفاق.';

  @override
  String get onboardingSetupTitle => 'خصّص تطبيقك';

  @override
  String get onboardingSetupSubtitle => 'أعد ملفك الشخصي وعملتك الأساسية';

  @override
  String get onboardingPhotoOptional => 'الصورة (اختياري)';

  @override
  String get onboardingYourName => 'اسمك';

  @override
  String get onboardingNameHint => 'مثال: نور موافي';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGetStarted => 'ابدأ الآن';

  @override
  String get onboardingPickImageError =>
      'تعذر اختيار الصورة. يُرجى المحاولة مرة أخرى.';

  @override
  String get onboardingEmptyNameError => 'يُرجى إدخال اسمك للبدء';

  @override
  String get onboardingCompleteError =>
      'تعذر إتمام الإعداد. يُرجى المحاولة مرة أخرى.';

  @override
  String get profileEditTitle => 'تعديل الملف الشخصي';

  @override
  String get profileUpdatedToast => 'تم تحديث الملف الشخصي بنجاح!';

  @override
  String get profileDisplayName => 'اسم العرض';

  @override
  String get profileNameHint => 'أدخل اسمك';

  @override
  String get profileNameEmptyError => 'لا يمكن أن يكون الاسم فارغاً';

  @override
  String get profileSaveChanges => 'حفظ التغييرات';

  @override
  String get profileAccountStorage => 'الحساب والتخزين';

  @override
  String get profileTransactions => 'المعاملات';

  @override
  String get profileBudgets => 'الميزانيات';

  @override
  String get profileStorage => 'التخزين';

  @override
  String get profileStorageLocalHive => 'محلي / Hive';

  @override
  String get profilePhotoSheetTitle => 'صورة الملف الشخصي';

  @override
  String get profileTakePhoto => 'التقاط صورة';

  @override
  String get profileChooseGallery => 'الاختيار من المعرض';

  @override
  String get profileRemovePhoto => 'إزالة الصورة';

  @override
  String get profilePickImageError =>
      'تعذر اختيار الصورة. يُرجى التحقق من الأذونات.';

  @override
  String get profileEnterNameError => 'يُرجى إدخال اسمك';

  @override
  String get profileSaveError =>
      'تعذر حفظ الملف الشخصي. يُرجى المحاولة مرة أخرى.';

  @override
  String get txLoadError => 'تعذر تحميل المعاملات، يُرجى المحاولة مرة أخرى';

  @override
  String get txAddError => 'تعذر إضافة المعاملة، يُرجى المحاولة مرة أخرى';

  @override
  String get txDeleteEnvError =>
      'لا يمكن حذف معاملات البيئات مباشرة. قم بتسوية البيئة أو إدارتها بدلاً من ذلك.';

  @override
  String get txDeleteError => 'تعذر حذف المعاملة، يُرجى المحاولة مرة أخرى';

  @override
  String get txEditEnvError =>
      'لا يمكن تعديل معاملات البيئات مباشرة. قم بإدارة البيئة بدلاً من ذلك.';

  @override
  String get txEditError => 'تعذر تعديل المعاملة، يُرجى المحاولة مرة أخرى';

  @override
  String get txDeleteAllError =>
      'تعذر حذف جميع المعاملات، يُرجى المحاولة مرة أخرى';

  @override
  String get catAddNewTitle => 'إضافة فئة جديدة';

  @override
  String get catEditTitle => 'تعديل الفئة';

  @override
  String get catDefaultCannotEdit => 'لا يمكن تعديل الفئات الافتراضية';

  @override
  String get catNameLabel => 'اسم الفئة: ';

  @override
  String get catTypeLabel => 'نوع الفئة: ';

  @override
  String get catTypeHint => 'نوع الفئة';

  @override
  String get catIconLabel => 'الأيقونة: ';

  @override
  String get catColorLabel => 'اللون: ';

  @override
  String get catSearchIconsHint => 'ابحث عن أيقونة';

  @override
  String get commonUse => 'استخدام';

  @override
  String get commonCreate => 'إنشاء';

  @override
  String get commonLoading => 'جاري التحميل...';

  @override
  String get catChooseColor => 'اختر لوناً';

  @override
  String get catUpdatedToast => 'تم تحديث الفئة بنجاح';

  @override
  String get catDeleteConfirmMessage =>
      'هل أنت متأكد أنك تريد حذف هذه الفئة؟ هذا الإجراء نهائي ولا يمكن التراجع عنه.';

  @override
  String get catEnterNameError => 'يُرجى إدخال اسم الفئة';

  @override
  String get catSelectIconError => 'يُرجى اختيار أيقونة';

  @override
  String get catSelectColorError => 'يُرجى اختيار لون';

  @override
  String get catSelectTypeError => 'يُرجى اختيار النوع';

  @override
  String get catLoadError => 'تعذر تحميل الفئات';

  @override
  String get catDuplicateNameError => 'توجد فئة بهذا الاسم بالفعل.';

  @override
  String get catDefaultModifyError => 'لا يمكن تعديل الفئات الافتراضية';

  @override
  String get catUpdateError => 'تعذر تحديث الفئة';

  @override
  String get catDefaultDeleteError => 'لا يمكن حذف الفئات الافتراضية';

  @override
  String get catDeleteError => 'تعذر حذف الفئة';

  @override
  String get catSaveError => 'تعذر حفظ الفئة';

  @override
  String get budgetAddTitle => 'إضافة ميزانية';

  @override
  String get budgetEditTitle => 'تعديل الميزانية';

  @override
  String get budgetHistoryTitle => 'سجل الميزانية';

  @override
  String get budgetAddedToast => 'تمت إضافة الميزانية بنجاح';

  @override
  String get budgetUpdatedToast => 'تم تحديث الميزانية بنجاح';

  @override
  String get budgetPeriodLabel => 'الفترة';

  @override
  String get budgetLimitAmountLabel => 'حد الإنفاق';

  @override
  String get budgetCategoryLabel => 'الفئة';

  @override
  String get budgetDeleteTitle => 'حذف الميزانية';

  @override
  String budgetDeleteConfirmDesc(String title) {
    return 'هل أنت متأكد أنك تريد حذف ميزانية \"$title\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get budgetHistoryEmptyAll =>
      'لا توجد ميزانيات بعد.\nأنشئ ميزانية أولاً لتتبع سجل إنفاقك.';

  @override
  String get budgetHistoryEmptyMonthly =>
      'لا توجد ميزانيات شهرية.\nبدّل الفترة أو أضف ميزانية شهرية.';

  @override
  String get budgetHistoryEmptyWeekly =>
      'لا توجد ميزانيات أسبوعية.\nبدّل الفترة أو أضف ميزانية أسبوعية.';

  @override
  String budgetHistoryCategoryTitle(String title) {
    return 'ميزانية $title';
  }

  @override
  String get budgetHistoryAllBudgets => 'كل الميزانيات';

  @override
  String budgetHistoryMonthUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أشهر',
      one: 'شهر',
    );
    return '$_temp0';
  }

  @override
  String budgetHistoryWeekUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أسابيع',
      one: 'أسبوع',
    );
    return '$_temp0';
  }

  @override
  String budgetHistoryMonthsTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أشهر متتبعة',
      one: 'شهر متتبع',
    );
    return '$count $_temp0';
  }

  @override
  String budgetHistoryWeeksTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أسابيع متتبعة',
      one: 'أسبوع متتبع',
    );
    return '$count $_temp0';
  }

  @override
  String budgetHistoryWithinBudget(int onTrack, int total) {
    return '$onTrack/$total ضمن الميزانية';
  }

  @override
  String budgetHistoryAvgSpent(int percentage) {
    return 'متوسط الإنفاق ($percentage%)';
  }

  @override
  String get budgetHistoryNetUnderLimit => 'صافي التوفير';

  @override
  String get budgetHistoryNetOverLimit => 'صافي التجاوز';

  @override
  String get budgetHistorySpentVsLimit => 'المنفق مقابل حد الميزانية';

  @override
  String get budgetHistoryLegendLimit => 'حد الميزانية';

  @override
  String get budgetHistoryLegendOnTrack => 'ضمن الحد';

  @override
  String get budgetHistoryLegendNearOver => 'قريب / متجاوز';

  @override
  String get budgetHistoryTooltipLimit => 'الحد';

  @override
  String budgetHistoryTooltipSpent(int percentage) {
    return 'المنفق ($percentage%)';
  }

  @override
  String get budgetHistoryStatusOver => 'تجاوز الميزانية';

  @override
  String get budgetHistoryStatusNear => 'قريب من الحد';

  @override
  String get budgetHistoryStatusOnTrack => 'ضمن الحد';

  @override
  String get budgetHistoryCurrentBadge => 'الحالي';

  @override
  String get budgetHistoryTapInspect => 'اضغط لعرض المصروفات';

  @override
  String get budgetHistoryNoExpenses =>
      'لا توجد مصروفات مسجلة لهذه الفئة في هذه الفترة.';

  @override
  String get budgetLoadError =>
      'تعذر تحميل الميزانيات، يُرجى المحاولة مرة أخرى';

  @override
  String get budgetHistoryLoadError =>
      'تعذر تحميل سجل الميزانية. يُرجى المحاولة مرة أخرى.';

  @override
  String get budgetSelectCategoryError => 'يُرجى اختيار فئة';

  @override
  String get budgetInvalidLimitError => 'يُرجى إدخال حد إنفاق صالح';

  @override
  String get budgetDuplicateError => 'توجد ميزانية لهذه الفئة بالفعل';

  @override
  String get budgetUpdateError =>
      'تعذر تحديث الميزانية، يُرجى المحاولة مرة أخرى';

  @override
  String get budgetDeleteError => 'تعذر حذف الميزانية، يُرجى المحاولة مرة أخرى';

  @override
  String get budgetSaveError => 'تعذر حفظ الميزانية، يُرجى المحاولة مرة أخرى';

  @override
  String get reportsCategoryNetsTitle => 'صافي الفئات';

  @override
  String get reportsNoCategoriesFilter => 'لا توجد فئات لهذا الفلتر';

  @override
  String get reportsNetExpenses => 'صافي المصروفات';

  @override
  String get reportsCategoryNetsLoadError => 'تعذر تحميل صافي الفئات';

  @override
  String get reportsLoadError => 'تعذر تحميل التقارير، يُرجى المحاولة مرة أخرى';

  @override
  String get currencyViewTitle => 'العملة';

  @override
  String get currencySearchHint => 'ابحث عن العملة';

  @override
  String get pinnedCategoriesTitle => 'الفئات المثبتة';

  @override
  String get pinnedModeLabel => 'مثبتة';

  @override
  String get mostUsedModeLabel => 'الأكثر استخداماً';

  @override
  String get pinnedQuickSelectionMode => 'وضع الاختيار السريع';

  @override
  String get pinnedModeMostUsedDesc =>
      'يعرض تلقائياً أكثر 4 فئات استخداماً عند إضافة معاملة.';

  @override
  String get pinnedModeManualDesc =>
      'اختر يدوياً حتى 4 فئات لتثبيتها أسفل حقل الفئة عند إضافة معاملة.';

  @override
  String get pinnedChooseCategories => 'اختر الفئات';

  @override
  String get pinnedMaxFourToast => 'يمكنك تثبيت 4 فئات كحد أقصى';

  @override
  String get pinnedSelectedCategories => 'الفئات المحددة';

  @override
  String get pinnedSlashFourLabel => '/ 4 مثبتة';

  @override
  String get pinnedClearAll => 'مسح الكل';

  @override
  String get pinnedTapToPinHint =>
      'اضغط على أي فئة أدناه لتثبيتها (حتى 4 فئات).';

  @override
  String get pinnedNoMostUsedTitle => 'لا توجد فئات أكثر استخداماً بعد';

  @override
  String get pinnedNoMostUsedDesc =>
      'أضف معاملات أولاً وستظهر هنا تلقائياً أكثر 4 فئات استخداماً.';

  @override
  String pinnedTopMostUsedTitle(int count) {
    return 'أكثر $count فئات استخداماً';
  }

  @override
  String get catTypeExpenseSingle => 'مصروف';

  @override
  String get catTypeIncomeSingle => 'دخل';

  @override
  String get widgetAddModeLabel => 'إضافة (+)';

  @override
  String get widgetSetModeLabel => 'تعيين';

  @override
  String widgetQuickAmountTitle(int number) {
    return 'مبلغ سريع #$number';
  }

  @override
  String widgetEnterAmountHint(String currency) {
    return 'أدخل المبلغ ($currency)';
  }

  @override
  String get widgetAmountPositiveWarning => 'أدخل مبلغاً أكبر من 0';

  @override
  String widgetAddCategoryAction(String category) {
    return 'إضافة $category';
  }

  @override
  String get widgetOpenAppAction => 'فتح ماني فلو';

  @override
  String get widgetQuickAmountChips => 'شرائح المبالغ السريعة';

  @override
  String get widgetCustomizeAmountHint =>
      'اضغط على أي شريحة أدناه لتخصيص مبلغها';

  @override
  String get widgetAmountTapBehavior => 'سلوك الضغط على المبلغ';

  @override
  String get widgetAdditiveDesc =>
      'الضغط على شريحة يضيف قيمتها إلى المبلغ الحالي في الأداة (مثلاً +100 ثم +50 = 150).';

  @override
  String get widgetExactDesc =>
      'الضغط على شريحة يضبط مبلغ الأداة مباشرة إلى تلك القيمة.';

  @override
  String get widgetManualPinLabel => 'تثبيت يدوي';

  @override
  String get widgetCustomizeCategoriesTitle => 'تخصيص 4 فئات';

  @override
  String get widgetCategoriesSharedNote =>
      'يستخدم نفس الفئات الـ 4 المثبتة أو الأكثر استخداماً التي تظهر في شاشة إضافة معاملة.';

  @override
  String get widgetLivePreviewTitle => 'معاينة الأداة مباشرة';

  @override
  String get widgetAddToHomeScreen =>
      'إضافة أداة الإضافة السريعة للشاشة الرئيسية';

  @override
  String get widgetPinConfirmToast =>
      'أكّد من مشغّل التطبيقات لوضع أداة الإضافة السريعة.';

  @override
  String get widgetPinFallbackToast =>
      'اضغط مطولاً على الشاشة الرئيسية واختر الإضافة السريعة لماني فلو من التطبيقات المصغرة.';

  @override
  String get reminderPauseModeOff => 'إيقاف';

  @override
  String get reminderPauseModeCooldown => 'تهدئة';

  @override
  String get reminderPauseModeAllDay => 'بقية اليوم';

  @override
  String get reminderPauseOffDesc =>
      'تعمل جميع التذكيرات المجدولة بشكل طبيعي حتى بعد تسجيل معاملة.';

  @override
  String get reminderPauseCooldownDesc =>
      'يتخطى التذكيرات المجدولة خلال 3 ساعات بعد تسجيل معاملة.';

  @override
  String get reminderPauseAllDayDesc =>
      'يتخطى جميع التذكيرات المتبقية لبقية اليوم بمجرد التسجيل.';

  @override
  String get reminderPauseSectionTitle => 'إيقاف مؤقت بعد التسجيل';

  @override
  String get reminderModeAutoDesc =>
      'يوزّع عدد التذكيرات المختار تلقائياً على مدار اليوم.';

  @override
  String get reminderModeManualDesc =>
      'اختر العدد الدقيق للتذكيرات (1–5) والأوقات المخصصة.';

  @override
  String get reminderModeSectionTitle => 'وضع التذكير';

  @override
  String get reminderCustomSchedule => 'جدول مخصص';

  @override
  String get reminderAutoSchedule => 'جدول تلقائي';

  @override
  String get reminderPerDay => 'عدد التذكيرات يومياً';

  @override
  String get reminderTransactionReminders => 'تذكيرات المعاملات';

  @override
  String get reminderPermissionWarning =>
      'فعّل أذونات الإشعارات في إعدادات النظام لتلقي التذكيرات.';

  @override
  String get reminderDuplicateTimeInfo => 'وقت التذكير هذا مضبوط بالفعل.';

  @override
  String get reminderMorning1Title => 'صباح الخير! هل هناك مصروفات مبكرة؟';

  @override
  String get reminderMorning1Body =>
      'سجّل قهوتك أو فطورك أو مواصلاتك في ثوانٍ.';

  @override
  String get reminderMorning2Title => 'ابدأ يومك بانضباط مالي';

  @override
  String get reminderMorning2Body => 'أضف أي مصروفات صباحية قبل انشغال يومك.';

  @override
  String get reminderAfternoon1Title => 'مراجعة منتصف اليوم';

  @override
  String get reminderAfternoon1Body =>
      'استغرق 10 ثوانٍ لتسجيل غدائك أو مصروفاتك الصباحية.';

  @override
  String get reminderAfternoon2Title => 'حافظ على دقة رصيدك';

  @override
  String get reminderAfternoon2Body =>
      'هل لديك مشتريات أو فواتير بعد الظهر؟ أضفها إلى ماني فلو.';

  @override
  String get reminderEvening1Title => 'مراجعة مصروفات المساء';

  @override
  String get reminderEvening1Body => 'سجّل مصروفات اليوم قبل أن تنساها.';

  @override
  String get reminderEvening2Title => 'أوشك اليوم على الانتهاء';

  @override
  String get reminderEvening2Body =>
      'هل كانت لديك أي مصروفات أو دخل مسائي اليوم؟';

  @override
  String get reminderNight1Title => 'ملخص سريع ليومك';

  @override
  String get reminderNight1Body => 'هل سجّلت جميع معاملات اليوم في ماني فلو؟';

  @override
  String get reminderNight2Title => 'قبل أن تنهي يومك';

  @override
  String get reminderNight2Body =>
      'سجّل أي معاملات أخيرة للحفاظ على دقة تقاريرك.';

  @override
  String get recurringAddTitle => 'إضافة معاملة متكررة';

  @override
  String get recurringEditTitle => 'تعديل معاملة متكررة';

  @override
  String get recurringFreqDaily => 'يومي';

  @override
  String get recurringFreqWeekly => 'أسبوعي';

  @override
  String get recurringFreqMonthly => 'شهري';

  @override
  String get recurringFromPrefix => 'من: ';

  @override
  String get recurringUntilPrefix => 'حتى: ';

  @override
  String get recurringNoEndDate => 'بدون تاريخ انتهاء';

  @override
  String get recurringNone => 'لا يوجد';

  @override
  String get recurringRepeatLabel => 'التكرار: ';

  @override
  String get recurringRepeatHint => 'التكرار';

  @override
  String get recurringCategoryLabel => 'الفئة: ';

  @override
  String get recurringSelectPlaceholder => 'اختر';

  @override
  String get recurringAmountLabel => 'المبلغ: ';

  @override
  String get recurringStartDateLabel => 'تاريخ البدء: ';

  @override
  String get recurringEndDateLabel => 'تاريخ الانتهاء (اختياري): ';

  @override
  String get recurringInactiveStatus => 'غير نشط';

  @override
  String get recurringEmptyTitle => 'لا توجد معاملات متكررة';

  @override
  String get recurringEmptySubtitle =>
      'أضف الاشتراكات أو الإيجار أو الرواتب أو أي مصروفات ودخل متكرر بانتظام.';

  @override
  String get recurringAddedToast => 'تمت إضافة المعاملة المتكررة بنجاح';

  @override
  String get recurringUpdatedToast => 'تم تحديث المعاملة المتكررة بنجاح';

  @override
  String get recurringCreateButton => 'إنشاء معاملة متكررة';

  @override
  String get recurringLoadError =>
      'تعذر تحميل المعاملات المتكررة، يُرجى المحاولة مرة أخرى';

  @override
  String get recurringStatusUpdateError =>
      'تعذر تحديث الحالة، يُرجى المحاولة مرة أخرى';

  @override
  String get recurringDeleteError =>
      'تعذر حذف المعاملة المتكررة، يُرجى المحاولة مرة أخرى';

  @override
  String get recurringInvalidAmountError => 'يُرجى إدخال مبلغ صالح';

  @override
  String get recurringSelectCategoryError => 'يُرجى اختيار فئة';

  @override
  String get recurringEndBeforeStartError =>
      'لا يمكن أن يكون تاريخ الانتهاء قبل تاريخ البدء';

  @override
  String get recurringSaveError =>
      'تعذر حفظ المعاملة المتكررة، يُرجى المحاولة مرة أخرى';

  @override
  String get recurringUpdateError =>
      'تعذر تحديث المعاملة المتكررة، يُرجى المحاولة مرة أخرى';

  @override
  String get envTitle => 'البيئات';

  @override
  String get envClosedTitle => 'البيئات المغلقة';

  @override
  String get envNewTitle => 'بيئة جديدة';

  @override
  String get envEditTitle => 'تعديل البيئة';

  @override
  String get envEditTooltip => 'تعديل البيئة';

  @override
  String get envNotFound => 'لم يتم العثور على البيئة';

  @override
  String get envLoadError => 'تعذر تحميل البيئات';

  @override
  String get envClosedLoadError => 'تعذر تحميل البيئات المغلقة';

  @override
  String get envCreateError => 'تعذر إنشاء البيئة';

  @override
  String get envCloseError => 'تعذر إغلاق البيئة';

  @override
  String get envDeleteError => 'تعذر حذف البيئة';

  @override
  String get envUpdateError => 'تعذر تحديث البيئة';

  @override
  String get envDetailsLoadError => 'تعذر تحميل تفاصيل البيئة';

  @override
  String get envAddExpenseError => 'تعذر إضافة المصروف';

  @override
  String get envDeleteExpenseError => 'تعذر حذف المصروف';

  @override
  String get envUpdateExpenseError => 'تعذر تحديث المصروف';

  @override
  String get envAddFundsError => 'تعذر إضافة الرصيد';

  @override
  String get envActiveListHeader => 'البيئات النشطة';

  @override
  String get envNoActiveCardDesc =>
      'جميع البيئات مغلقة. اضغط على \"+\" لإنشاء بيئة جديدة، أو اضغط على أيقونة السجل لعرض البيئات المغلقة.';

  @override
  String get envTotalIsolatedBalance => 'إجمالي الرصيد المعزول';

  @override
  String envActiveCountLabel(int count) {
    return '$count نشط';
  }

  @override
  String get envEmptyTitle => 'لا توجد بيئات بعد';

  @override
  String get envEmptySubtitle =>
      'اضغط على زر + أدناه لإنشاء مساحات معزولة لمصروفات محددة مثل التسوق المنزلي أو السفر أو المشاريع.';

  @override
  String get envNoClosedTitle => 'لا توجد بيئات مغلقة';

  @override
  String get envNoClosedSubtitle =>
      'البيئات التي تقوم بتسويتها أو إغلاقها ستظهر هنا.';

  @override
  String get envSettleCloseHeader => 'تسوية وإغلاق';

  @override
  String get envSettleButton => 'تسوية';

  @override
  String envSettleConfirmDesc(String name) {
    return 'هل أنت متأكد أنك تريد إنهاء \"$name\"؟ سيؤدي هذا إلى تحديد البيئة كمكتملة.';
  }

  @override
  String envReturnRemainingTitle(String currency, String amount) {
    return 'إرجاع المتبقي $amount $currency إلى الرصيد الرئيسي';
  }

  @override
  String get envReturnRemainingSubtitle =>
      'يسجّل معاملة دخل لإعادة الأموال إلى رصيدك الرئيسي';

  @override
  String get envTopUpHeader => 'إضافة رصيد إلى البيئة';

  @override
  String get envDeductMainTitle => 'خصم من الرصيد الرئيسي';

  @override
  String get envDeductMainTopUpSubtitle =>
      'يُسجّل كمصروف في المعاملات الرئيسية';

  @override
  String get envAddFundsButton => 'إضافة رصيد';

  @override
  String envTopUpAmountLabel(String currency) {
    return 'مبلغ الإضافة ($currency)';
  }

  @override
  String get envAmountGreaterZeroError => 'أدخل مبلغاً صالحاً أكبر من 0';

  @override
  String get envDeductedTitle => 'مخصوم من الرصيد الرئيسي';

  @override
  String get envNotDeductedTitle => 'غير مخصوم من الرصيد الرئيسي';

  @override
  String get envDeductedNoticeDesc =>
      'تم خصم الرصيد الأولي لهذه البيئة من رصيد دفترك الرئيسي.';

  @override
  String get envNotDeductedNoticeDesc =>
      'تم إنشاء هذه البيئة دون خصم الرصيد الأولي من رصيدك الرئيسي.';

  @override
  String get envDeductCreateOnDesc =>
      'يخصص هذا المبلغ عبر تسجيل معاملة مصروف رئيسية حتى لا يُنفق في مكان آخر.';

  @override
  String get envDeductCreateOffDesc =>
      'ينشئ البيئة مباشرة دون المساس برصيدك الرئيسي.';

  @override
  String get envNameLabel => 'اسم البيئة';

  @override
  String envMaxChars(int count) {
    return 'الحد الأقصى $count حرفاً';
  }

  @override
  String get envNameHint => 'مثال: التسوق المنزلي، إجازة';

  @override
  String get envEnterNameError => 'يُرجى إدخال اسم';

  @override
  String envMaxCharsError(int count) {
    return 'لا يمكن أن يتجاوز الاسم $count حرفاً';
  }

  @override
  String get envDescLabel => 'الوصف (اختياري)';

  @override
  String get envDescHint => 'مثال: ميزانية البقالة والأثاث';

  @override
  String envInitialAmountLabel(String currency) {
    return 'المبلغ الأولي ($currency)';
  }

  @override
  String get envEnterInitialAmountError => 'يُرجى إدخال مبلغ أولي';

  @override
  String get envValidPositiveNumberError => 'أدخل رقماً موجباً صالحاً';

  @override
  String envCreatedToast(String name) {
    return 'تم إنشاء البيئة \"$name\" بنجاح';
  }

  @override
  String envUpdatedToast(String name) {
    return 'تم تحديث البيئة \"$name\" بنجاح';
  }

  @override
  String get envRemainingLabel => 'المتبقي';

  @override
  String get envAllocatedLabel => 'المخصص';

  @override
  String get envSpentLabel => 'المنفق';

  @override
  String get envFinalBalanceClosed => 'الرصيد النهائي (مغلق)';

  @override
  String get envExpensesActivity => 'نشاط المصروفات';

  @override
  String envRecordsCount(int count) {
    return '$count سجلات';
  }

  @override
  String get envNoExpensesRecorded => 'لم تُسجّل أي مصروفات بعد';

  @override
  String get envSettleCloseAction => 'تسوية / إغلاق';

  @override
  String get envDeleteEnvironment => 'حذف البيئة';

  @override
  String envDeleteConfirmDesc(String name) {
    return 'هل أنت متأكد أنك تريد حذف \"$name\"؟ هذا الإجراء نهائي ولا يمكن التراجع عنه. سيتم فك قفل أي معاملات مرتبطة في الرصيد الرئيسي وإتاحتها للتعديل أو الحذف.';
  }

  @override
  String get envFundsAddedToast => 'تمت إضافة الرصيد إلى البيئة';

  @override
  String envCompletedToast(String name) {
    return 'تم إكمال البيئة \"$name\"';
  }

  @override
  String get envDeletedToast => 'تم حذف البيئة';

  @override
  String get envAddExpenseTitle => 'إضافة مصروف';

  @override
  String get envEditExpenseTitle => 'تعديل مصروف';

  @override
  String get envExceedsBalanceWarning =>
      'ملاحظة: المصروف يتجاوز رصيد البيئة الحالي.';

  @override
  String get envExpenseAddedToast => 'تمت إضافة المصروف بنجاح';

  @override
  String get envExpenseUpdatedToast => 'تم تحديث المصروف بنجاح';

  @override
  String secDigitsShort(int count) {
    return '$count أرقام';
  }

  @override
  String get secSetUpPinTitle => 'إعداد رمز PIN';

  @override
  String get secVerifyPinTitle => 'التحقق من رمز PIN';

  @override
  String get secBiometricReason => 'تحقق من هويتك للوصول إلى ماني فلو';

  @override
  String get secIncorrectPinError => 'رمز PIN غير صحيح';

  @override
  String get secCurrentPinIncorrectError => 'رمز PIN الحالي غير صحيح';

  @override
  String get secPinsDoNotMatchError => 'رمزا PIN غير متطابقين. حاول مرة أخرى.';

  @override
  String secCreatePinStepTitle(String lengthLabel) {
    return 'أنشئ رمز PIN من $lengthLabel';
  }

  @override
  String get secConfirmYourPinTitle => 'تأكيد رمز PIN';

  @override
  String get secEnterCurrentPinTitle => 'أدخل رمز PIN الحالي';

  @override
  String secEnterNewPinTitle(String lengthLabel) {
    return 'أدخل رمز PIN الجديد من $lengthLabel';
  }

  @override
  String get secConfirmNewPinTitle => 'تأكيد رمز PIN الجديد';

  @override
  String get secEnterYourPinTitle => 'أدخل رمز PIN الخاص بك';

  @override
  String secCreatePinStepSubtitle(String lengthLabel) {
    return 'عيّن رمز PIN من $lengthLabel لحماية بياناتك المالية';
  }

  @override
  String secConfirmPinStepSubtitle(String lengthLabel) {
    return 'أعد إدخال رمز PIN من $lengthLabel للتأكيد';
  }

  @override
  String secEnterCurrentPinSubtitle(String lengthLabel) {
    return 'أدخل رمز PIN الحالي من $lengthLabel للمتابعة';
  }

  @override
  String secEnterNewPinSubtitle(String lengthLabel) {
    return 'اختر رمز أمان PIN جديداً من $lengthLabel';
  }

  @override
  String secConfirmNewPinSubtitle(String lengthLabel) {
    return 'أعد إدخال رمز PIN الجديد من $lengthLabel للتأكيد';
  }

  @override
  String secVerifyPinSubtitle(String lengthLabel) {
    return 'أدخل رمز PIN من $lengthLabel لتفويض هذا الإجراء';
  }

  @override
  String get dmCautionBadge => 'تنبيه';

  @override
  String get dmNoRestorableDataError =>
      'ملف النسخة الاحتياطية هذا لا يحتوي على أي بيانات قابلة للاستعادة.';

  @override
  String get dmSelectAtLeastOneRestoreType =>
      'يُرجى تحديد نوع عنصر واحد على الأقل للاستعادة.';

  @override
  String get dmNoItemsForResetError => 'لم يتم تحديد أي عناصر لإعادة التعيين.';

  @override
  String get dmNoDataForBackupError => 'لم يتم تحديد أي بيانات للنسخ الاحتياطي';

  @override
  String get dmInvalidBackupFileError =>
      'هذا الملف ليس ملف نسخة احتياطية صالحاً لتطبيق ماني فلو.';

  @override
  String get dmInvalidJsonFileError => 'الملف المحدد ليس ملف JSON صالحاً.';

  @override
  String get dmInvalidBackupStructureError =>
      'بنية النسخة الاحتياطية غير صالحة.';

  @override
  String get dmSaveBackupDialogTitle => 'حفظ ملف النسخة الاحتياطية';

  @override
  String get commonDone => 'تم';

  @override
  String budgetHistoryOver(String amount) {
    return 'تجاوز $amount';
  }

  @override
  String budgetHistoryLeft(String amount) {
    return 'متبقي $amount';
  }

  @override
  String widgetAddedToast(String category, String amount) {
    return 'تمت إضافة $category $amount ✓';
  }

  @override
  String get widgetPinCategoriesToast =>
      'ثبّت الفئات من إعدادات ماني فلو أولاً.';

  @override
  String get widgetSelectAmountToast => 'اختر مبلغاً أولاً.';

  @override
  String get widgetResetSelectionDesc => 'إعادة تعيين التحديد';
}
