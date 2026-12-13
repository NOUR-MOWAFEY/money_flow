import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Money Flow'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get navCharts;

  /// No description provided for @navBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get navBudget;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsUserDefault.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get settingsUserDefault;

  /// No description provided for @settingsTapToEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit profile'**
  String get settingsTapToEditProfile;

  /// No description provided for @settingsPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsPreferences;

  /// No description provided for @settingsPersonalization.
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get settingsPersonalization;

  /// No description provided for @settingsSecurityAndData.
  ///
  /// In en, this message translates to:
  /// **'Security & Data'**
  String get settingsSecurityAndData;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageSubtitleSystem.
  ///
  /// In en, this message translates to:
  /// **'Follows your device language'**
  String get languageSubtitleSystem;

  /// No description provided for @languageSubtitleEnglish.
  ///
  /// In en, this message translates to:
  /// **'Use English interface'**
  String get languageSubtitleEnglish;

  /// No description provided for @languageSubtitleArabic.
  ///
  /// In en, this message translates to:
  /// **'استخدام الواجهة العربية'**
  String get languageSubtitleArabic;

  /// No description provided for @settingsThemes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get settingsThemes;

  /// No description provided for @settingsQuickCategories.
  ///
  /// In en, this message translates to:
  /// **'Quick Categories'**
  String get settingsQuickCategories;

  /// No description provided for @settingsQuickCategoriesMostUsedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Most used (no transactions yet)'**
  String get settingsQuickCategoriesMostUsedEmpty;

  /// No description provided for @settingsQuickCategoriesMostUsedActive.
  ///
  /// In en, this message translates to:
  /// **'Most used (top {count} active)'**
  String settingsQuickCategoriesMostUsedActive(int count);

  /// No description provided for @settingsQuickCategoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose up to 4 categories or use most used'**
  String get settingsQuickCategoriesEmpty;

  /// No description provided for @settingsQuickCategoriesPinned.
  ///
  /// In en, this message translates to:
  /// **'{count}/4 pinned: {names}'**
  String settingsQuickCategoriesPinned(int count, String names);

  /// No description provided for @settingsQuickAddWidget.
  ///
  /// In en, this message translates to:
  /// **'Quick Add Widget'**
  String get settingsQuickAddWidget;

  /// No description provided for @settingsQuickAddWidgetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Amounts: {amounts} {currency}'**
  String settingsQuickAddWidgetSubtitle(String amounts, String currency);

  /// No description provided for @settingsDefaultCurrency.
  ///
  /// In en, this message translates to:
  /// **'Default Currency'**
  String get settingsDefaultCurrency;

  /// No description provided for @settingsManageCategories.
  ///
  /// In en, this message translates to:
  /// **'Manage Categories'**
  String get settingsManageCategories;

  /// No description provided for @settingsManageCategoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organize your categories'**
  String get settingsManageCategoriesSubtitle;

  /// No description provided for @settingsRecurringTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recurring Transactions'**
  String get settingsRecurringTransactions;

  /// No description provided for @settingsRecurringTransactionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View and edit repeating items'**
  String get settingsRecurringTransactionsSubtitle;

  /// No description provided for @settingsAutoShowKeyboard.
  ///
  /// In en, this message translates to:
  /// **'Auto Show Keyboard'**
  String get settingsAutoShowKeyboard;

  /// No description provided for @settingsAutoShowKeyboardOn.
  ///
  /// In en, this message translates to:
  /// **'Focus amount in Add Transaction'**
  String get settingsAutoShowKeyboardOn;

  /// No description provided for @settingsAutoShowKeyboardOff.
  ///
  /// In en, this message translates to:
  /// **'Tap amount field manually'**
  String get settingsAutoShowKeyboardOff;

  /// No description provided for @settingsDailyReminders.
  ///
  /// In en, this message translates to:
  /// **'Daily Reminders'**
  String get settingsDailyReminders;

  /// No description provided for @settingsFingerprintPin.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint / PIN'**
  String get settingsFingerprintPin;

  /// No description provided for @settingsFingerprintPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App lock, biometric and PIN settings'**
  String get settingsFingerprintPinSubtitle;

  /// No description provided for @settingsBackupData.
  ///
  /// In en, this message translates to:
  /// **'Backup Data'**
  String get settingsBackupData;

  /// No description provided for @settingsBackupDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Export JSON backup of your data'**
  String get settingsBackupDataSubtitle;

  /// No description provided for @settingsRestoreData.
  ///
  /// In en, this message translates to:
  /// **'Restore Data'**
  String get settingsRestoreData;

  /// No description provided for @settingsRestoreDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from a JSON backup file'**
  String get settingsRestoreDataSubtitle;

  /// No description provided for @settingsResetData.
  ///
  /// In en, this message translates to:
  /// **'Reset Data'**
  String get settingsResetData;

  /// No description provided for @settingsResetDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete all data'**
  String get settingsResetDataSubtitle;

  /// No description provided for @reminderSummaryOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderSummaryOff;

  /// No description provided for @reminderModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get reminderModeAuto;

  /// No description provided for @reminderModeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get reminderModeManual;

  /// No description provided for @reminderSummaryActive.
  ///
  /// In en, this message translates to:
  /// **'{mode} · {count} {count, plural, =1{reminder} other{reminders}} daily'**
  String reminderSummaryActive(String mode, int count);

  /// No description provided for @themeStyleLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeStyleLight;

  /// No description provided for @themeStyleLightSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Crisp bright surfaces'**
  String get themeStyleLightSubtitle;

  /// No description provided for @themeStyleDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeStyleDark;

  /// No description provided for @themeStyleDarkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Balanced dark surfaces'**
  String get themeStyleDarkSubtitle;

  /// No description provided for @themeStylePureDark.
  ///
  /// In en, this message translates to:
  /// **'Pure Dark'**
  String get themeStylePureDark;

  /// No description provided for @themeStylePureDarkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'True black for OLED'**
  String get themeStylePureDarkSubtitle;

  /// No description provided for @themeStyleTinted.
  ///
  /// In en, this message translates to:
  /// **'Tinted'**
  String get themeStyleTinted;

  /// No description provided for @themeStyleTintedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accent-infused dark'**
  String get themeStyleTintedSubtitle;

  /// No description provided for @themeAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeAppearance;

  /// No description provided for @themePrimaryColor.
  ///
  /// In en, this message translates to:
  /// **'Primary Color'**
  String get themePrimaryColor;

  /// No description provided for @themePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get themePreview;

  /// No description provided for @themePrimaryButton.
  ///
  /// In en, this message translates to:
  /// **'Primary Button'**
  String get themePrimaryButton;

  /// No description provided for @themeDefaultTag.
  ///
  /// In en, this message translates to:
  /// **'• Default'**
  String get themeDefaultTag;

  /// No description provided for @themeDefaultWord.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get themeDefaultWord;

  /// No description provided for @themeCustomColor.
  ///
  /// In en, this message translates to:
  /// **'Custom Color'**
  String get themeCustomColor;

  /// No description provided for @themeCustomColorActive.
  ///
  /// In en, this message translates to:
  /// **'Custom color active'**
  String get themeCustomColorActive;

  /// No description provided for @themeCustomColorPick.
  ///
  /// In en, this message translates to:
  /// **'Pick any primary color from the wheel'**
  String get themeCustomColorPick;

  /// No description provided for @themePickCustomColor.
  ///
  /// In en, this message translates to:
  /// **'Pick Custom Color'**
  String get themePickCustomColor;

  /// No description provided for @themeDarkenedContrast.
  ///
  /// In en, this message translates to:
  /// **'Darkened for button contrast'**
  String get themeDarkenedContrast;

  /// No description provided for @themeApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get themeApply;

  /// No description provided for @themeResetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get themeResetToDefault;

  /// No description provided for @themeColorOceanBlue.
  ///
  /// In en, this message translates to:
  /// **'Ocean Blue'**
  String get themeColorOceanBlue;

  /// No description provided for @themeColorRoyalIndigo.
  ///
  /// In en, this message translates to:
  /// **'Royal Indigo'**
  String get themeColorRoyalIndigo;

  /// No description provided for @themeColorViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get themeColorViolet;

  /// No description provided for @themeColorFuchsia.
  ///
  /// In en, this message translates to:
  /// **'Fuchsia'**
  String get themeColorFuchsia;

  /// No description provided for @themeColorRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get themeColorRose;

  /// No description provided for @themeColorCrimson.
  ///
  /// In en, this message translates to:
  /// **'Crimson'**
  String get themeColorCrimson;

  /// No description provided for @themeColorSunsetOrange.
  ///
  /// In en, this message translates to:
  /// **'Sunset Orange'**
  String get themeColorSunsetOrange;

  /// No description provided for @themeColorAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get themeColorAmber;

  /// No description provided for @themeColorEmerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get themeColorEmerald;

  /// No description provided for @themeColorTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get themeColorTeal;

  /// No description provided for @themeColorCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get themeColorCustom;

  /// No description provided for @themeColorWithDefault.
  ///
  /// In en, this message translates to:
  /// **'{name} (Default)'**
  String themeColorWithDefault(String name);

  /// No description provided for @homeHello.
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get homeHello;

  /// No description provided for @homeShowBalance.
  ///
  /// In en, this message translates to:
  /// **'Show balance'**
  String get homeShowBalance;

  /// No description provided for @homeHideBalance.
  ///
  /// In en, this message translates to:
  /// **'Hide balance'**
  String get homeHideBalance;

  /// No description provided for @homeEnvironments.
  ///
  /// In en, this message translates to:
  /// **'Environments'**
  String get homeEnvironments;

  /// No description provided for @homeManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get homeManage;

  /// No description provided for @homeNoActiveEnvironments.
  ///
  /// In en, this message translates to:
  /// **'No Active Environments'**
  String get homeNoActiveEnvironments;

  /// No description provided for @homeNoActiveEnvironmentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set aside and isolate money for trips, events, or specific budgets.'**
  String get homeNoActiveEnvironmentsSubtitle;

  /// No description provided for @homeCreateEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Create Environment'**
  String get homeCreateEnvironment;

  /// No description provided for @homeClosedEnvironments.
  ///
  /// In en, this message translates to:
  /// **'Closed Environments ({count})'**
  String homeClosedEnvironments(int count);

  /// No description provided for @homeCurrentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get homeCurrentBalance;

  /// No description provided for @homeViewTotalBalanceTooltip.
  ///
  /// In en, this message translates to:
  /// **'View total balance details'**
  String get homeViewTotalBalanceTooltip;

  /// No description provided for @homeLoadingBalance.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get homeLoadingBalance;

  /// No description provided for @homeFailedLoadBalance.
  ///
  /// In en, this message translates to:
  /// **'Failed to load balance'**
  String get homeFailedLoadBalance;

  /// No description provided for @homeLatestTransactions.
  ///
  /// In en, this message translates to:
  /// **'Latest transactions'**
  String get homeLatestTransactions;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @envDeductedFromMain.
  ///
  /// In en, this message translates to:
  /// **'Deducted from Main'**
  String get envDeductedFromMain;

  /// No description provided for @envNotDeductedFromMain.
  ///
  /// In en, this message translates to:
  /// **'Not deducted from Main'**
  String get envNotDeductedFromMain;

  /// No description provided for @envClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get envClosed;

  /// No description provided for @envOfAmount.
  ///
  /// In en, this message translates to:
  /// **'of {amount}'**
  String envOfAmount(String amount);

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Transactions History'**
  String get historyTitle;

  /// No description provided for @historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search, filter, and review all your transactions'**
  String get historySubtitle;

  /// No description provided for @historySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title or amount...'**
  String get historySearchHint;

  /// No description provided for @historyScrollToTop.
  ///
  /// In en, this message translates to:
  /// **'Scroll to top'**
  String get historyScrollToTop;

  /// No description provided for @historyAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get historyAll;

  /// No description provided for @historyExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get historyExpenses;

  /// No description provided for @historyIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get historyIncome;

  /// No description provided for @historyDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get historyDate;

  /// No description provided for @historyCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get historyCategory;

  /// No description provided for @historyAllTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get historyAllTime;

  /// No description provided for @historyThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get historyThisWeek;

  /// No description provided for @historyThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get historyThisMonth;

  /// No description provided for @historyCustomRange.
  ///
  /// In en, this message translates to:
  /// **'Custom Range'**
  String get historyCustomRange;

  /// No description provided for @historyNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest First'**
  String get historyNewestFirst;

  /// No description provided for @historyOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest First'**
  String get historyOldestFirst;

  /// No description provided for @historyHighestAmount.
  ///
  /// In en, this message translates to:
  /// **'Highest Amount'**
  String get historyHighestAmount;

  /// No description provided for @historyLowestAmount.
  ///
  /// In en, this message translates to:
  /// **'Lowest Amount'**
  String get historyLowestAmount;

  /// No description provided for @historySelectDateRange.
  ///
  /// In en, this message translates to:
  /// **'Select Date Range'**
  String get historySelectDateRange;

  /// No description provided for @historyFilterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get historyFilterByCategory;

  /// No description provided for @historyAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get historyAllCategories;

  /// No description provided for @historySortTransactions.
  ///
  /// In en, this message translates to:
  /// **'Sort Transactions'**
  String get historySortTransactions;

  /// No description provided for @historyResetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All'**
  String get historyResetAll;

  /// No description provided for @historyTransactionsFound.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{transaction} other{transactions}} found'**
  String historyTransactionsFound(int count);

  /// No description provided for @historyNet.
  ///
  /// In en, this message translates to:
  /// **'Net: '**
  String get historyNet;

  /// No description provided for @historyNoMatching.
  ///
  /// In en, this message translates to:
  /// **'No matching transactions'**
  String get historyNoMatching;

  /// No description provided for @historyNoMatchingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try changing your filters or search keywords'**
  String get historyNoMatchingSubtitle;

  /// No description provided for @historyNoTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get historyNoTransactions;

  /// No description provided for @historyNoTransactionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first transaction to see your history here'**
  String get historyNoTransactionsSubtitle;

  /// No description provided for @historyResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get historyResetFilters;

  /// No description provided for @txAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get txAddTitle;

  /// No description provided for @txEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get txEditTitle;

  /// No description provided for @txAddButton.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get txAddButton;

  /// No description provided for @txEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get txEditButton;

  /// No description provided for @txSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get txSaveButton;

  /// No description provided for @selectCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategoryTitle;

  /// No description provided for @txExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get txExpenses;

  /// No description provided for @txIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get txIncome;

  /// No description provided for @budgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budgetTitle;

  /// No description provided for @budgetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set spending limits and track your progress'**
  String get budgetSubtitle;

  /// No description provided for @budgetHistoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Budget History'**
  String get budgetHistoryTooltip;

  /// No description provided for @budgetEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No budgets yet.\nTap + to add your first limit.'**
  String get budgetEmptyMessage;

  /// No description provided for @budgetPeriodWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get budgetPeriodWeekly;

  /// No description provided for @budgetPeriodMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get budgetPeriodMonthly;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @reportsPeriodDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get reportsPeriodDaily;

  /// No description provided for @reportsPeriodWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get reportsPeriodWeekly;

  /// No description provided for @reportsPeriodMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get reportsPeriodMonthly;

  /// No description provided for @reportsAvgDailySpend.
  ///
  /// In en, this message translates to:
  /// **'Avg Daily Spend'**
  String get reportsAvgDailySpend;

  /// No description provided for @reportsOverDays.
  ///
  /// In en, this message translates to:
  /// **'Over {days} days'**
  String reportsOverDays(int days);

  /// No description provided for @reportsVsPrev.
  ///
  /// In en, this message translates to:
  /// **'{arrow} {percent}% vs prev'**
  String reportsVsPrev(String arrow, String percent);

  /// No description provided for @reportsNetCashFlow.
  ///
  /// In en, this message translates to:
  /// **'Net Cash Flow'**
  String get reportsNetCashFlow;

  /// No description provided for @reportsNoIncomeLogged.
  ///
  /// In en, this message translates to:
  /// **'No income logged'**
  String get reportsNoIncomeLogged;

  /// No description provided for @reportsSavingsPercent.
  ///
  /// In en, this message translates to:
  /// **'Savings: {percent}%'**
  String reportsSavingsPercent(String percent);

  /// No description provided for @reportsTopCategory.
  ///
  /// In en, this message translates to:
  /// **'Top Category'**
  String get reportsTopCategory;

  /// No description provided for @reportsNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get reportsNone;

  /// No description provided for @reportsNoExpensesYet.
  ///
  /// In en, this message translates to:
  /// **'No expenses yet'**
  String get reportsNoExpensesYet;

  /// No description provided for @reportsAvgExpense.
  ///
  /// In en, this message translates to:
  /// **'Avg Expense'**
  String get reportsAvgExpense;

  /// No description provided for @reportsTransactionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} transactions'**
  String reportsTransactionsCount(int count);

  /// No description provided for @reportsPeriodHighlights.
  ///
  /// In en, this message translates to:
  /// **'Period Highlights'**
  String get reportsPeriodHighlights;

  /// No description provided for @reportsHighestSpendDay.
  ///
  /// In en, this message translates to:
  /// **'Highest Spend Day'**
  String get reportsHighestSpendDay;

  /// No description provided for @reportsLargestExpense.
  ///
  /// In en, this message translates to:
  /// **'Largest Expense'**
  String get reportsLargestExpense;

  /// No description provided for @reportsNoSpendDays.
  ///
  /// In en, this message translates to:
  /// **'No-Spend Days'**
  String get reportsNoSpendDays;

  /// No description provided for @reportsNoExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses'**
  String get reportsNoExpenses;

  /// No description provided for @reportsDaysRatio.
  ///
  /// In en, this message translates to:
  /// **'{noSpend} / {total} days'**
  String reportsDaysRatio(int noSpend, int total);

  /// No description provided for @reportsCategoryNets.
  ///
  /// In en, this message translates to:
  /// **'Category Nets'**
  String get reportsCategoryNets;

  /// No description provided for @reportsSeeAllCount.
  ///
  /// In en, this message translates to:
  /// **'See all ({count})'**
  String reportsSeeAllCount(int count);

  /// No description provided for @reportsNoCategoryActivity.
  ///
  /// In en, this message translates to:
  /// **'No category activity for this period'**
  String get reportsNoCategoryActivity;

  /// No description provided for @reportsIncomeAndExpenses.
  ///
  /// In en, this message translates to:
  /// **'Income & Expenses'**
  String get reportsIncomeAndExpenses;

  /// No description provided for @reportsSpendingBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Spending Breakdown'**
  String get reportsSpendingBreakdown;

  /// No description provided for @reportsNoExpensesPeriod.
  ///
  /// In en, this message translates to:
  /// **'No expenses for this period'**
  String get reportsNoExpensesPeriod;

  /// No description provided for @reportsNetIncome.
  ///
  /// In en, this message translates to:
  /// **'Net Income'**
  String get reportsNetIncome;

  /// No description provided for @reportsNetExpense.
  ///
  /// In en, this message translates to:
  /// **'Net Expense'**
  String get reportsNetExpense;

  /// No description provided for @reportsTransactionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}}'**
  String reportsTransactionCount(int count);

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get commonReset;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @commonAreYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure ?'**
  String get commonAreYouSure;

  /// No description provided for @commonProceedPrompt.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to proceed?'**
  String get commonProceedPrompt;

  /// No description provided for @valEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount'**
  String get valEnterAmount;

  /// No description provided for @valChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Please choose a category'**
  String get valChooseCategory;

  /// No description provided for @valCategoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Selected category is no longer available. Please select another category'**
  String get valCategoryUnavailable;

  /// No description provided for @valRequiredField.
  ///
  /// In en, this message translates to:
  /// **'Required Field'**
  String get valRequiredField;

  /// No description provided for @valMaxTwoLines.
  ///
  /// In en, this message translates to:
  /// **'Enter at most 2 lines'**
  String get valMaxTwoLines;

  /// No description provided for @valMaxTenLetters.
  ///
  /// In en, this message translates to:
  /// **'Each line must be at most 10 letters'**
  String get valMaxTenLetters;

  /// No description provided for @txMostUsedCategories.
  ///
  /// In en, this message translates to:
  /// **'Most Used Categories'**
  String get txMostUsedCategories;

  /// No description provided for @txPinnedCategories.
  ///
  /// In en, this message translates to:
  /// **'Pinned Categories'**
  String get txPinnedCategories;

  /// No description provided for @txEnvTransactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Environment Transaction'**
  String get txEnvTransactionTitle;

  /// No description provided for @txEnvTransactionBody.
  ///
  /// In en, this message translates to:
  /// **'This transaction is linked to an environment (\"{title}\").\n\nTo preserve budget and balance consistency, it cannot be modified or deleted directly from transactions. You can manage, top up, or settle it in the Environments section.'**
  String txEnvTransactionBody(String title);

  /// No description provided for @txUnderstood.
  ///
  /// In en, this message translates to:
  /// **'Understood'**
  String get txUnderstood;

  /// No description provided for @calcTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calcTitle;

  /// No description provided for @catSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for Category'**
  String get catSearchHint;

  /// No description provided for @totalBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get totalBalanceTitle;

  /// No description provided for @totalBalanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Main Ledger + Environments'**
  String get totalBalanceSubtitle;

  /// No description provided for @totalBalanceMainLedger.
  ///
  /// In en, this message translates to:
  /// **'Main Ledger'**
  String get totalBalanceMainLedger;

  /// No description provided for @totalBalanceMainLedgerBalance.
  ///
  /// In en, this message translates to:
  /// **'Main Ledger Balance'**
  String get totalBalanceMainLedgerBalance;

  /// No description provided for @totalBalanceMainLedgerDesc.
  ///
  /// In en, this message translates to:
  /// **'Primary account and cash transactions'**
  String get totalBalanceMainLedgerDesc;

  /// No description provided for @totalBalanceTotalInflow.
  ///
  /// In en, this message translates to:
  /// **'Total Inflow'**
  String get totalBalanceTotalInflow;

  /// No description provided for @totalBalanceTotalOutflow.
  ///
  /// In en, this message translates to:
  /// **'Total Outflow'**
  String get totalBalanceTotalOutflow;

  /// No description provided for @totalBalanceRecorded.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{transaction} other{transactions}} recorded'**
  String totalBalanceRecorded(int count);

  /// No description provided for @totalBalanceViewHistory.
  ///
  /// In en, this message translates to:
  /// **'View History'**
  String get totalBalanceViewHistory;

  /// No description provided for @secTitle.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get secTitle;

  /// No description provided for @secAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get secAuthentication;

  /// No description provided for @secPinManagement.
  ///
  /// In en, this message translates to:
  /// **'PIN Management'**
  String get secPinManagement;

  /// No description provided for @secAppLock.
  ///
  /// In en, this message translates to:
  /// **'App Lock'**
  String get secAppLock;

  /// No description provided for @secAppLockActive.
  ///
  /// In en, this message translates to:
  /// **'App is protected with {lengthLabel} PIN'**
  String secAppLockActive(String lengthLabel);

  /// No description provided for @secAppLockInactive.
  ///
  /// In en, this message translates to:
  /// **'Enable {lengthLabel} PIN to secure the app'**
  String secAppLockInactive(String lengthLabel);

  /// No description provided for @secBiometrics.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint / Biometrics'**
  String get secBiometrics;

  /// No description provided for @secBiometricsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Biometrics not supported on this device'**
  String get secBiometricsUnsupported;

  /// No description provided for @secBiometricsEnableLockFirst.
  ///
  /// In en, this message translates to:
  /// **'Enable App Lock first'**
  String get secBiometricsEnableLockFirst;

  /// No description provided for @secBiometricsUnlockDesc.
  ///
  /// In en, this message translates to:
  /// **'Unlock using Fingerprint or Face ID'**
  String get secBiometricsUnlockDesc;

  /// No description provided for @secPinLength.
  ///
  /// In en, this message translates to:
  /// **'PIN Length'**
  String get secPinLength;

  /// No description provided for @secPinLengthActive.
  ///
  /// In en, this message translates to:
  /// **'Using {lengthLabel} PIN (verifies current PIN to switch)'**
  String secPinLengthActive(String lengthLabel);

  /// No description provided for @secPinLengthInactive.
  ///
  /// In en, this message translates to:
  /// **'Choose 4 or 6 digits for your PIN'**
  String get secPinLengthInactive;

  /// No description provided for @secDigitsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Digits'**
  String secDigitsCount(int count);

  /// No description provided for @secChangePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get secChangePin;

  /// No description provided for @secChangePinActive.
  ///
  /// In en, this message translates to:
  /// **'Update your current {lengthLabel} PIN'**
  String secChangePinActive(String lengthLabel);

  /// No description provided for @secChangePinInactive.
  ///
  /// In en, this message translates to:
  /// **'Enable App Lock to set a PIN'**
  String get secChangePinInactive;

  /// No description provided for @secLocalSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'End-to-End Local Security'**
  String get secLocalSecurityTitle;

  /// No description provided for @secLocalSecurityDesc.
  ///
  /// In en, this message translates to:
  /// **'Your {lengthLabel} PIN is cryptographically hashed with SHA-256 and stored exclusively inside your device secure enclave/keychain.'**
  String secLocalSecurityDesc(String lengthLabel);

  /// No description provided for @secWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get secWelcomeBack;

  /// No description provided for @secEnterPinAccess.
  ///
  /// In en, this message translates to:
  /// **'Enter your {lengthLabel} PIN to access Money Flow'**
  String secEnterPinAccess(String lengthLabel);

  /// No description provided for @secClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get secClear;

  /// No description provided for @secAppLockEnabledToast.
  ///
  /// In en, this message translates to:
  /// **'App Lock enabled successfully'**
  String get secAppLockEnabledToast;

  /// No description provided for @secConfirmPinToDisable.
  ///
  /// In en, this message translates to:
  /// **'Confirm PIN to Disable'**
  String get secConfirmPinToDisable;

  /// No description provided for @secAppLockDisabledToast.
  ///
  /// In en, this message translates to:
  /// **'App Lock disabled'**
  String get secAppLockDisabledToast;

  /// No description provided for @secBiometricEnabledToast.
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock enabled'**
  String get secBiometricEnabledToast;

  /// No description provided for @secBiometricDisabledToast.
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock disabled'**
  String get secBiometricDisabledToast;

  /// No description provided for @secBiometricFailedToast.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication cancelled or unavailable'**
  String get secBiometricFailedToast;

  /// No description provided for @secPinChangedToast.
  ///
  /// In en, this message translates to:
  /// **'PIN changed successfully'**
  String get secPinChangedToast;

  /// No description provided for @secSwitchPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to {length}-Digit PIN'**
  String secSwitchPinTitle(int length);

  /// No description provided for @secPinUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'PIN updated to {length} digits'**
  String secPinUpdatedToast(int length);

  /// No description provided for @dmBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get dmBackupTitle;

  /// No description provided for @dmBackupSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Backup saved to device successfully!'**
  String get dmBackupSavedToast;

  /// No description provided for @dmBackupSharedToast.
  ///
  /// In en, this message translates to:
  /// **'Backup file shared successfully!'**
  String get dmBackupSharedToast;

  /// No description provided for @dmWhatToBackup.
  ///
  /// In en, this message translates to:
  /// **'What do you want to backup?'**
  String get dmWhatToBackup;

  /// No description provided for @dmSafeOffline.
  ///
  /// In en, this message translates to:
  /// **'Safe & Offline'**
  String get dmSafeOffline;

  /// No description provided for @dmBackupSafeDesc.
  ///
  /// In en, this message translates to:
  /// **'Your backup is generated directly on your device as a JSON file. No data is sent to external servers.'**
  String get dmBackupSafeDesc;

  /// No description provided for @dmSelectAtLeastOneBackup.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one item to back up.'**
  String get dmSelectAtLeastOneBackup;

  /// No description provided for @dmExportJsonFile.
  ///
  /// In en, this message translates to:
  /// **'Export JSON File'**
  String get dmExportJsonFile;

  /// No description provided for @dmExportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get dmExportBackup;

  /// No description provided for @dmExportChooseHow.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to export your backup JSON file'**
  String get dmExportChooseHow;

  /// No description provided for @dmSaveToDevice.
  ///
  /// In en, this message translates to:
  /// **'Save to Device'**
  String get dmSaveToDevice;

  /// No description provided for @dmSaveToDeviceDesc.
  ///
  /// In en, this message translates to:
  /// **'Select a folder on your device to save the file'**
  String get dmSaveToDeviceDesc;

  /// No description provided for @dmShareBackup.
  ///
  /// In en, this message translates to:
  /// **'Share Backup'**
  String get dmShareBackup;

  /// No description provided for @dmShareBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'Send via WhatsApp, Google Drive, Email, etc.'**
  String get dmShareBackupDesc;

  /// No description provided for @dmSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get dmSelectAll;

  /// No description provided for @dmRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Data'**
  String get dmRestoreTitle;

  /// No description provided for @dmRestoredSuccessToast.
  ///
  /// In en, this message translates to:
  /// **'Successfully restored {count} items!'**
  String dmRestoredSuccessToast(int count);

  /// No description provided for @dmRestoreFromBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore from Backup'**
  String get dmRestoreFromBackup;

  /// No description provided for @dmRestoreIntro.
  ///
  /// In en, this message translates to:
  /// **'Import transactions, categories, budgets, and settings from a previously saved JSON file.'**
  String get dmRestoreIntro;

  /// No description provided for @dmRestoreSafeDesc.
  ///
  /// In en, this message translates to:
  /// **'Restoring data processes your JSON backup file completely on your device. No data is uploaded or transmitted externally.'**
  String get dmRestoreSafeDesc;

  /// No description provided for @dmRestoreFlexibleTitle.
  ///
  /// In en, this message translates to:
  /// **'Flexible Options'**
  String get dmRestoreFlexibleTitle;

  /// No description provided for @dmRestoreFlexibleDesc.
  ///
  /// In en, this message translates to:
  /// **'Once a backup file is chosen, you can preview all records, select specific items, and choose between merging or replacing existing data.'**
  String get dmRestoreFlexibleDesc;

  /// No description provided for @dmReadingFile.
  ///
  /// In en, this message translates to:
  /// **'Reading backup file...'**
  String get dmReadingFile;

  /// No description provided for @dmSelectBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Select Backup File'**
  String get dmSelectBackupFile;

  /// No description provided for @dmSelectBackupFileDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap to browse your device for a Money Flow JSON backup file (.json)'**
  String get dmSelectBackupFileDesc;

  /// No description provided for @dmBrowseFiles.
  ///
  /// In en, this message translates to:
  /// **'Browse Files'**
  String get dmBrowseFiles;

  /// No description provided for @dmUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown Date'**
  String get dmUnknownDate;

  /// No description provided for @dmExportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Exported: {date}'**
  String dmExportedLabel(String date);

  /// No description provided for @dmChangeFile.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get dmChangeFile;

  /// No description provided for @dmTotalItemsFound.
  ///
  /// In en, this message translates to:
  /// **'{count} total items found in backup'**
  String dmTotalItemsFound(int count);

  /// No description provided for @dmWhatToRestore.
  ///
  /// In en, this message translates to:
  /// **'What do you want to restore?'**
  String get dmWhatToRestore;

  /// No description provided for @dmSelectAtLeastOneRestore.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one item to restore.'**
  String get dmSelectAtLeastOneRestore;

  /// No description provided for @dmRestoreSelectedData.
  ///
  /// In en, this message translates to:
  /// **'Restore Selected Data'**
  String get dmRestoreSelectedData;

  /// No description provided for @dmRestoreMode.
  ///
  /// In en, this message translates to:
  /// **'Restore Mode'**
  String get dmRestoreMode;

  /// No description provided for @dmRestoreMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge with Existing Data'**
  String get dmRestoreMergeTitle;

  /// No description provided for @dmRestoreMergeDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep current data and add records from backup without deleting anything.'**
  String get dmRestoreMergeDesc;

  /// No description provided for @dmRestoreReplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace Existing Data'**
  String get dmRestoreReplaceTitle;

  /// No description provided for @dmRestoreReplaceDesc.
  ///
  /// In en, this message translates to:
  /// **'Erase current records for selected types and replace them with backup items.'**
  String get dmRestoreReplaceDesc;

  /// No description provided for @dmConfirmRestore.
  ///
  /// In en, this message translates to:
  /// **'Confirm Restore'**
  String get dmConfirmRestore;

  /// No description provided for @dmConfirmRestoreReplaceDesc.
  ///
  /// In en, this message translates to:
  /// **'Warning: You selected \"Replace Existing Data\". Current data for the selected types will be erased and replaced with {count} records from this backup.'**
  String dmConfirmRestoreReplaceDesc(int count);

  /// No description provided for @dmConfirmRestoreMergeDesc.
  ///
  /// In en, this message translates to:
  /// **'Selected data ({count} items) will be merged into your current data without deleting anything.'**
  String dmConfirmRestoreMergeDesc(int count);

  /// No description provided for @dmCannotUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get dmCannotUndone;

  /// No description provided for @dmRestoreNow.
  ///
  /// In en, this message translates to:
  /// **'Restore Now'**
  String get dmRestoreNow;

  /// No description provided for @dmResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Data'**
  String get dmResetTitle;

  /// No description provided for @dmResetSuccessToast.
  ///
  /// In en, this message translates to:
  /// **'Successfully deleted {count} records.'**
  String dmResetSuccessToast(int count);

  /// No description provided for @dmWhatToReset.
  ///
  /// In en, this message translates to:
  /// **'What do you want to reset?'**
  String get dmWhatToReset;

  /// No description provided for @dmPermanentAction.
  ///
  /// In en, this message translates to:
  /// **'Permanent Action'**
  String get dmPermanentAction;

  /// No description provided for @dmPermanentActionDesc.
  ///
  /// In en, this message translates to:
  /// **'Deleted data cannot be recovered. We strongly recommend exporting a backup before resetting.'**
  String get dmPermanentActionDesc;

  /// No description provided for @dmSelectAtLeastOneReset.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one item to reset.'**
  String get dmSelectAtLeastOneReset;

  /// No description provided for @dmResetSelectedData.
  ///
  /// In en, this message translates to:
  /// **'Reset Selected Data'**
  String get dmResetSelectedData;

  /// No description provided for @dmPermanentlyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete?'**
  String get dmPermanentlyDeleteTitle;

  /// No description provided for @dmPermanentlyDeleteDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} selected records? This will permanently erase your data from this device.'**
  String dmPermanentlyDeleteDesc(int count);

  /// No description provided for @dmResetWarning.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. Consider exporting a backup first.'**
  String get dmResetWarning;

  /// No description provided for @dmTypeTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get dmTypeTransactions;

  /// No description provided for @dmTypeCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get dmTypeCategories;

  /// No description provided for @dmTypePinnedCategories.
  ///
  /// In en, this message translates to:
  /// **'Pinned Categories'**
  String get dmTypePinnedCategories;

  /// No description provided for @dmTypeBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get dmTypeBudgets;

  /// No description provided for @dmTypeRecurringTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recurring Transactions'**
  String get dmTypeRecurringTransactions;

  /// No description provided for @dmTypeEnvironments.
  ///
  /// In en, this message translates to:
  /// **'Environments'**
  String get dmTypeEnvironments;

  /// No description provided for @dmTypeUserProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile & Settings'**
  String get dmTypeUserProfile;

  /// No description provided for @catFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get catFood;

  /// No description provided for @catTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get catTransport;

  /// No description provided for @catShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get catShopping;

  /// No description provided for @catBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get catBills;

  /// No description provided for @catRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get catRent;

  /// No description provided for @catHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get catHealth;

  /// No description provided for @catEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get catEducation;

  /// No description provided for @catEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get catEntertainment;

  /// No description provided for @catTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get catTravel;

  /// No description provided for @catGroceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get catGroceries;

  /// No description provided for @catSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get catSubscriptions;

  /// No description provided for @catCoffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get catCoffee;

  /// No description provided for @catFitness.
  ///
  /// In en, this message translates to:
  /// **'Fitness'**
  String get catFitness;

  /// No description provided for @catBeauty.
  ///
  /// In en, this message translates to:
  /// **'Beauty'**
  String get catBeauty;

  /// No description provided for @catClothing.
  ///
  /// In en, this message translates to:
  /// **'Clothing'**
  String get catClothing;

  /// No description provided for @catElectronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get catElectronics;

  /// No description provided for @catFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get catFuel;

  /// No description provided for @catInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get catInsurance;

  /// No description provided for @catRepairs.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get catRepairs;

  /// No description provided for @catPets.
  ///
  /// In en, this message translates to:
  /// **'Pets'**
  String get catPets;

  /// No description provided for @catKids.
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get catKids;

  /// No description provided for @catBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get catBooks;

  /// No description provided for @catCharity.
  ///
  /// In en, this message translates to:
  /// **'Charity'**
  String get catCharity;

  /// No description provided for @catGifts.
  ///
  /// In en, this message translates to:
  /// **'Gifts'**
  String get catGifts;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @catSalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get catSalary;

  /// No description provided for @catFreelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get catFreelance;

  /// No description provided for @catBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get catBusiness;

  /// No description provided for @catInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get catInvestment;

  /// No description provided for @catGift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get catGift;

  /// No description provided for @catBonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get catBonus;

  /// No description provided for @catCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission'**
  String get catCommission;

  /// No description provided for @catSideHustle.
  ///
  /// In en, this message translates to:
  /// **'Side Hustle'**
  String get catSideHustle;

  /// No description provided for @catSelling.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get catSelling;

  /// No description provided for @catRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get catRefund;

  /// No description provided for @catDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted Category'**
  String get catDeleted;

  /// No description provided for @catDefault.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get catDefault;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @envStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get envStatusActive;

  /// No description provided for @notifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Daily Transaction Reminders'**
  String get notifChannelName;

  /// No description provided for @notifChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to log your daily income and expenses'**
  String get notifChannelDescription;

  /// No description provided for @onboardingBrandName.
  ///
  /// In en, this message translates to:
  /// **'MoneyFlow'**
  String get onboardingBrandName;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Track Every Penny'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Desc.
  ///
  /// In en, this message translates to:
  /// **'Effortlessly log income and daily expenses with categories, notes, and instant real-time balance calculations.'**
  String get onboardingSlide1Desc;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Set Smart Budgets'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Desc.
  ///
  /// In en, this message translates to:
  /// **'Establish monthly or weekly spending limits for categories to stay disciplined and save more money.'**
  String get onboardingSlide2Desc;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Visual Insights & Charts'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Desc.
  ///
  /// In en, this message translates to:
  /// **'Gain complete visibility over your financial habits with rich interactive trend charts and spending breakdowns.'**
  String get onboardingSlide3Desc;

  /// No description provided for @onboardingSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalize Your App'**
  String get onboardingSetupTitle;

  /// No description provided for @onboardingSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure your profile and primary currency'**
  String get onboardingSetupSubtitle;

  /// No description provided for @onboardingPhotoOptional.
  ///
  /// In en, this message translates to:
  /// **'Photo (Optional)'**
  String get onboardingPhotoOptional;

  /// No description provided for @onboardingYourName.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get onboardingYourName;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Nour Mowafey'**
  String get onboardingNameHint;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingPickImageError.
  ///
  /// In en, this message translates to:
  /// **'Failed to select image. Please try again.'**
  String get onboardingPickImageError;

  /// No description provided for @onboardingEmptyNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name to get started'**
  String get onboardingEmptyNameError;

  /// No description provided for @onboardingCompleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to finish setup. Please try again.'**
  String get onboardingCompleteError;

  /// No description provided for @profileEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get profileEditTitle;

  /// No description provided for @profileUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdatedToast;

  /// No description provided for @profileDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get profileDisplayName;

  /// No description provided for @profileNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get profileNameHint;

  /// No description provided for @profileNameEmptyError.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get profileNameEmptyError;

  /// No description provided for @profileSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get profileSaveChanges;

  /// No description provided for @profileAccountStorage.
  ///
  /// In en, this message translates to:
  /// **'Account & Storage'**
  String get profileAccountStorage;

  /// No description provided for @profileTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get profileTransactions;

  /// No description provided for @profileBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get profileBudgets;

  /// No description provided for @profileStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get profileStorage;

  /// No description provided for @profileStorageLocalHive.
  ///
  /// In en, this message translates to:
  /// **'Local / Hive'**
  String get profileStorageLocalHive;

  /// No description provided for @profilePhotoSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile Photo'**
  String get profilePhotoSheetTitle;

  /// No description provided for @profileTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get profileTakePhoto;

  /// No description provided for @profileChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get profileChooseGallery;

  /// No description provided for @profileRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get profileRemovePhoto;

  /// No description provided for @profilePickImageError.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image. Please check permissions.'**
  String get profilePickImageError;

  /// No description provided for @profileEnterNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get profileEnterNameError;

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'Failed to save profile. Please try again.'**
  String get profileSaveError;

  /// No description provided for @txLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load transactions, Please try again'**
  String get txLoadError;

  /// No description provided for @txAddError.
  ///
  /// In en, this message translates to:
  /// **'Failed to add transaction, Please try again'**
  String get txAddError;

  /// No description provided for @txDeleteEnvError.
  ///
  /// In en, this message translates to:
  /// **'Environment transactions cannot be deleted directly. Settle or manage the environment instead.'**
  String get txDeleteEnvError;

  /// No description provided for @txDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete transaction, Please try again'**
  String get txDeleteError;

  /// No description provided for @txEditEnvError.
  ///
  /// In en, this message translates to:
  /// **'Environment transactions cannot be modified directly. Manage the environment instead.'**
  String get txEditEnvError;

  /// No description provided for @txEditError.
  ///
  /// In en, this message translates to:
  /// **'Failed to edit transaction, Please try again'**
  String get txEditError;

  /// No description provided for @txDeleteAllError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete all transactions, Please try again'**
  String get txDeleteAllError;

  /// No description provided for @catAddNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Category'**
  String get catAddNewTitle;

  /// No description provided for @catEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get catEditTitle;

  /// No description provided for @catDefaultCannotEdit.
  ///
  /// In en, this message translates to:
  /// **'Default categories cannot be edited'**
  String get catDefaultCannotEdit;

  /// No description provided for @catNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category Name: '**
  String get catNameLabel;

  /// No description provided for @catTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Category Type: '**
  String get catTypeLabel;

  /// No description provided for @catTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Category type'**
  String get catTypeHint;

  /// No description provided for @catIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon: '**
  String get catIconLabel;

  /// No description provided for @catColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color: '**
  String get catColorLabel;

  /// No description provided for @catSearchIconsHint.
  ///
  /// In en, this message translates to:
  /// **'Search for icons'**
  String get catSearchIconsHint;

  /// No description provided for @commonUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get commonUse;

  /// No description provided for @commonCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get commonCreate;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get commonLoading;

  /// No description provided for @catChooseColor.
  ///
  /// In en, this message translates to:
  /// **'Choose a color'**
  String get catChooseColor;

  /// No description provided for @catUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Category updated successfully'**
  String get catUpdatedToast;

  /// No description provided for @catDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this category? This action is permanent and cannot be undone.'**
  String get catDeleteConfirmMessage;

  /// No description provided for @catEnterNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a category name'**
  String get catEnterNameError;

  /// No description provided for @catSelectIconError.
  ///
  /// In en, this message translates to:
  /// **'Please select an icon'**
  String get catSelectIconError;

  /// No description provided for @catSelectColorError.
  ///
  /// In en, this message translates to:
  /// **'Please select a color'**
  String get catSelectColorError;

  /// No description provided for @catSelectTypeError.
  ///
  /// In en, this message translates to:
  /// **'Please select a type'**
  String get catSelectTypeError;

  /// No description provided for @catLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load categories'**
  String get catLoadError;

  /// No description provided for @catDuplicateNameError.
  ///
  /// In en, this message translates to:
  /// **'A category with this name already exists.'**
  String get catDuplicateNameError;

  /// No description provided for @catDefaultModifyError.
  ///
  /// In en, this message translates to:
  /// **'Default categories cannot be modified'**
  String get catDefaultModifyError;

  /// No description provided for @catUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update category'**
  String get catUpdateError;

  /// No description provided for @catDefaultDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Default categories cannot be deleted'**
  String get catDefaultDeleteError;

  /// No description provided for @catDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete category'**
  String get catDeleteError;

  /// No description provided for @catSaveError.
  ///
  /// In en, this message translates to:
  /// **'Failed to save category'**
  String get catSaveError;

  /// No description provided for @budgetAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Budget'**
  String get budgetAddTitle;

  /// No description provided for @budgetEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget'**
  String get budgetEditTitle;

  /// No description provided for @budgetHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget History'**
  String get budgetHistoryTitle;

  /// No description provided for @budgetAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Budget added successfully'**
  String get budgetAddedToast;

  /// No description provided for @budgetUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Budget updated successfully'**
  String get budgetUpdatedToast;

  /// No description provided for @budgetPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get budgetPeriodLabel;

  /// No description provided for @budgetLimitAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Limit Amount'**
  String get budgetLimitAmountLabel;

  /// No description provided for @budgetCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get budgetCategoryLabel;

  /// No description provided for @budgetDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Budget'**
  String get budgetDeleteTitle;

  /// No description provided for @budgetDeleteConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the \"{title}\" budget? This action cannot be undone.'**
  String budgetDeleteConfirmDesc(String title);

  /// No description provided for @budgetHistoryEmptyAll.
  ///
  /// In en, this message translates to:
  /// **'No budgets yet.\nCreate a budget first to track your spending history.'**
  String get budgetHistoryEmptyAll;

  /// No description provided for @budgetHistoryEmptyMonthly.
  ///
  /// In en, this message translates to:
  /// **'No monthly budgets found.\nSwitch period or add a monthly budget.'**
  String get budgetHistoryEmptyMonthly;

  /// No description provided for @budgetHistoryEmptyWeekly.
  ///
  /// In en, this message translates to:
  /// **'No weekly budgets found.\nSwitch period or add a weekly budget.'**
  String get budgetHistoryEmptyWeekly;

  /// No description provided for @budgetHistoryCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} Budget'**
  String budgetHistoryCategoryTitle(String title);

  /// No description provided for @budgetHistoryAllBudgets.
  ///
  /// In en, this message translates to:
  /// **'All Budgets'**
  String get budgetHistoryAllBudgets;

  /// No description provided for @budgetHistoryMonthUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Month} other{Months}}'**
  String budgetHistoryMonthUnit(int count);

  /// No description provided for @budgetHistoryWeekUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Week} other{Weeks}}'**
  String budgetHistoryWeekUnit(int count);

  /// No description provided for @budgetHistoryMonthsTracked.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{month} other{months}} tracked'**
  String budgetHistoryMonthsTracked(int count);

  /// No description provided for @budgetHistoryWeeksTracked.
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{week} other{weeks}} tracked'**
  String budgetHistoryWeeksTracked(int count);

  /// No description provided for @budgetHistoryWithinBudget.
  ///
  /// In en, this message translates to:
  /// **'{onTrack}/{total} within budget'**
  String budgetHistoryWithinBudget(int onTrack, int total);

  /// No description provided for @budgetHistoryAvgSpent.
  ///
  /// In en, this message translates to:
  /// **'Avg. Spent ({percentage}%)'**
  String budgetHistoryAvgSpent(int percentage);

  /// No description provided for @budgetHistoryNetUnderLimit.
  ///
  /// In en, this message translates to:
  /// **'Net Under Limit'**
  String get budgetHistoryNetUnderLimit;

  /// No description provided for @budgetHistoryNetOverLimit.
  ///
  /// In en, this message translates to:
  /// **'Net Over Limit'**
  String get budgetHistoryNetOverLimit;

  /// No description provided for @budgetHistorySpentVsLimit.
  ///
  /// In en, this message translates to:
  /// **'Spent vs Budget Limit'**
  String get budgetHistorySpentVsLimit;

  /// No description provided for @budgetHistoryLegendLimit.
  ///
  /// In en, this message translates to:
  /// **'Budget Limit'**
  String get budgetHistoryLegendLimit;

  /// No description provided for @budgetHistoryLegendOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On Track'**
  String get budgetHistoryLegendOnTrack;

  /// No description provided for @budgetHistoryLegendNearOver.
  ///
  /// In en, this message translates to:
  /// **'Near / Over'**
  String get budgetHistoryLegendNearOver;

  /// No description provided for @budgetHistoryTooltipLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get budgetHistoryTooltipLimit;

  /// No description provided for @budgetHistoryTooltipSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent ({percentage}%)'**
  String budgetHistoryTooltipSpent(int percentage);

  /// No description provided for @budgetHistoryStatusOver.
  ///
  /// In en, this message translates to:
  /// **'Over Budget'**
  String get budgetHistoryStatusOver;

  /// No description provided for @budgetHistoryStatusNear.
  ///
  /// In en, this message translates to:
  /// **'Near Limit'**
  String get budgetHistoryStatusNear;

  /// No description provided for @budgetHistoryStatusOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On Track'**
  String get budgetHistoryStatusOnTrack;

  /// No description provided for @budgetHistoryCurrentBadge.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get budgetHistoryCurrentBadge;

  /// No description provided for @budgetHistoryTapInspect.
  ///
  /// In en, this message translates to:
  /// **'Tap to inspect expenses'**
  String get budgetHistoryTapInspect;

  /// No description provided for @budgetHistoryNoExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded for this category in this period.'**
  String get budgetHistoryNoExpenses;

  /// No description provided for @budgetLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load budgets, Please try again'**
  String get budgetLoadError;

  /// No description provided for @budgetHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load budget history. Please try again.'**
  String get budgetHistoryLoadError;

  /// No description provided for @budgetSelectCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get budgetSelectCategoryError;

  /// No description provided for @budgetInvalidLimitError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid limit amount'**
  String get budgetInvalidLimitError;

  /// No description provided for @budgetDuplicateError.
  ///
  /// In en, this message translates to:
  /// **'A budget already exists for this category'**
  String get budgetDuplicateError;

  /// No description provided for @budgetUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update budget, Please try again'**
  String get budgetUpdateError;

  /// No description provided for @budgetDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete budget, Please try again'**
  String get budgetDeleteError;

  /// No description provided for @budgetSaveError.
  ///
  /// In en, this message translates to:
  /// **'Failed to save budget, Please try again'**
  String get budgetSaveError;

  /// No description provided for @reportsCategoryNetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Category Nets'**
  String get reportsCategoryNetsTitle;

  /// No description provided for @reportsNoCategoriesFilter.
  ///
  /// In en, this message translates to:
  /// **'No categories found for this filter'**
  String get reportsNoCategoriesFilter;

  /// No description provided for @reportsNetExpenses.
  ///
  /// In en, this message translates to:
  /// **'Net Expenses'**
  String get reportsNetExpenses;

  /// No description provided for @reportsCategoryNetsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load category nets'**
  String get reportsCategoryNetsLoadError;

  /// No description provided for @reportsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load reports, Please try again'**
  String get reportsLoadError;

  /// No description provided for @currencyViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyViewTitle;

  /// No description provided for @currencySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for currency'**
  String get currencySearchHint;

  /// No description provided for @pinnedCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pinned Categories'**
  String get pinnedCategoriesTitle;

  /// No description provided for @pinnedModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinnedModeLabel;

  /// No description provided for @mostUsedModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Most Used'**
  String get mostUsedModeLabel;

  /// No description provided for @pinnedQuickSelectionMode.
  ///
  /// In en, this message translates to:
  /// **'Quick Selection Mode'**
  String get pinnedQuickSelectionMode;

  /// No description provided for @pinnedModeMostUsedDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically shows your top 4 most frequently used categories when adding a transaction.'**
  String get pinnedModeMostUsedDesc;

  /// No description provided for @pinnedModeManualDesc.
  ///
  /// In en, this message translates to:
  /// **'Manually pick up to 4 categories to pin under the category field when adding a transaction.'**
  String get pinnedModeManualDesc;

  /// No description provided for @pinnedChooseCategories.
  ///
  /// In en, this message translates to:
  /// **'Choose Categories'**
  String get pinnedChooseCategories;

  /// No description provided for @pinnedMaxFourToast.
  ///
  /// In en, this message translates to:
  /// **'You can pin at most 4 categories'**
  String get pinnedMaxFourToast;

  /// No description provided for @pinnedSelectedCategories.
  ///
  /// In en, this message translates to:
  /// **'Selected Categories'**
  String get pinnedSelectedCategories;

  /// No description provided for @pinnedSlashFourLabel.
  ///
  /// In en, this message translates to:
  /// **'/ 4 pinned'**
  String get pinnedSlashFourLabel;

  /// No description provided for @pinnedClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get pinnedClearAll;

  /// No description provided for @pinnedTapToPinHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any category below to pin it (up to 4).'**
  String get pinnedTapToPinHint;

  /// No description provided for @pinnedNoMostUsedTitle.
  ///
  /// In en, this message translates to:
  /// **'No Most Used Categories Yet'**
  String get pinnedNoMostUsedTitle;

  /// No description provided for @pinnedNoMostUsedDesc.
  ///
  /// In en, this message translates to:
  /// **'Add transactions first and your top 4 most used categories will appear here automatically.'**
  String get pinnedNoMostUsedDesc;

  /// No description provided for @pinnedTopMostUsedTitle.
  ///
  /// In en, this message translates to:
  /// **'Top {count} Most Used'**
  String pinnedTopMostUsedTitle(int count);

  /// No description provided for @catTypeExpenseSingle.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get catTypeExpenseSingle;

  /// No description provided for @catTypeIncomeSingle.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get catTypeIncomeSingle;

  /// No description provided for @widgetAddModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Add (+)'**
  String get widgetAddModeLabel;

  /// No description provided for @widgetSetModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get widgetSetModeLabel;

  /// No description provided for @widgetQuickAmountTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Amount #{number}'**
  String widgetQuickAmountTitle(int number);

  /// No description provided for @widgetEnterAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Enter amount ({currency})'**
  String widgetEnterAmountHint(String currency);

  /// No description provided for @widgetAmountPositiveWarning.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than 0'**
  String get widgetAmountPositiveWarning;

  /// No description provided for @widgetAddCategoryAction.
  ///
  /// In en, this message translates to:
  /// **'Add {category}'**
  String widgetAddCategoryAction(String category);

  /// No description provided for @widgetOpenAppAction.
  ///
  /// In en, this message translates to:
  /// **'Open Money Flow'**
  String get widgetOpenAppAction;

  /// No description provided for @widgetQuickAmountChips.
  ///
  /// In en, this message translates to:
  /// **'Quick Amount Chips'**
  String get widgetQuickAmountChips;

  /// No description provided for @widgetCustomizeAmountHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any chip below to customize its amount'**
  String get widgetCustomizeAmountHint;

  /// No description provided for @widgetAmountTapBehavior.
  ///
  /// In en, this message translates to:
  /// **'Amount Tap Behavior'**
  String get widgetAmountTapBehavior;

  /// No description provided for @widgetAdditiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Tapping a chip adds to the current widget amount (e.g. +100 then +50 = 150).'**
  String get widgetAdditiveDesc;

  /// No description provided for @widgetExactDesc.
  ///
  /// In en, this message translates to:
  /// **'Tapping a chip sets the widget amount directly to that value.'**
  String get widgetExactDesc;

  /// No description provided for @widgetManualPinLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual Pin'**
  String get widgetManualPinLabel;

  /// No description provided for @widgetCustomizeCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize 4 Categories'**
  String get widgetCustomizeCategoriesTitle;

  /// No description provided for @widgetCategoriesSharedNote.
  ///
  /// In en, this message translates to:
  /// **'Uses the same 4 pinned or most-used categories shown in Add Transaction.'**
  String get widgetCategoriesSharedNote;

  /// No description provided for @widgetLivePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Widget Preview'**
  String get widgetLivePreviewTitle;

  /// No description provided for @widgetAddToHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Add Quick Add Widget to Home Screen'**
  String get widgetAddToHomeScreen;

  /// No description provided for @widgetPinConfirmToast.
  ///
  /// In en, this message translates to:
  /// **'Confirm on your launcher to place the Quick Add widget.'**
  String get widgetPinConfirmToast;

  /// No description provided for @widgetPinFallbackToast.
  ///
  /// In en, this message translates to:
  /// **'Long-press your home screen and pick Money Flow Quick Add from Widgets.'**
  String get widgetPinFallbackToast;

  /// No description provided for @reminderPauseModeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderPauseModeOff;

  /// No description provided for @reminderPauseModeCooldown.
  ///
  /// In en, this message translates to:
  /// **'Cooldown'**
  String get reminderPauseModeCooldown;

  /// No description provided for @reminderPauseModeAllDay.
  ///
  /// In en, this message translates to:
  /// **'All Day'**
  String get reminderPauseModeAllDay;

  /// No description provided for @reminderPauseOffDesc.
  ///
  /// In en, this message translates to:
  /// **'All scheduled reminders fire normally even after you log a transaction.'**
  String get reminderPauseOffDesc;

  /// No description provided for @reminderPauseCooldownDesc.
  ///
  /// In en, this message translates to:
  /// **'Skips reminders scheduled within 3 hours after you log a transaction.'**
  String get reminderPauseCooldownDesc;

  /// No description provided for @reminderPauseAllDayDesc.
  ///
  /// In en, this message translates to:
  /// **'Skips all remaining reminders for the rest of today once you log.'**
  String get reminderPauseAllDayDesc;

  /// No description provided for @reminderPauseSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause After Logging'**
  String get reminderPauseSectionTitle;

  /// No description provided for @reminderModeAutoDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically spaces your chosen number of reminders across the day.'**
  String get reminderModeAutoDesc;

  /// No description provided for @reminderModeManualDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick the exact reminder count (1–5) and custom times.'**
  String get reminderModeManualDesc;

  /// No description provided for @reminderModeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder Mode'**
  String get reminderModeSectionTitle;

  /// No description provided for @reminderCustomSchedule.
  ///
  /// In en, this message translates to:
  /// **'Custom Schedule'**
  String get reminderCustomSchedule;

  /// No description provided for @reminderAutoSchedule.
  ///
  /// In en, this message translates to:
  /// **'Auto Schedule'**
  String get reminderAutoSchedule;

  /// No description provided for @reminderPerDay.
  ///
  /// In en, this message translates to:
  /// **'Reminders per day'**
  String get reminderPerDay;

  /// No description provided for @reminderTransactionReminders.
  ///
  /// In en, this message translates to:
  /// **'Transaction Reminders'**
  String get reminderTransactionReminders;

  /// No description provided for @reminderPermissionWarning.
  ///
  /// In en, this message translates to:
  /// **'Enable notification permissions in system settings to receive reminders.'**
  String get reminderPermissionWarning;

  /// No description provided for @reminderDuplicateTimeInfo.
  ///
  /// In en, this message translates to:
  /// **'This reminder time is already set.'**
  String get reminderDuplicateTimeInfo;

  /// No description provided for @reminderMorning1Title.
  ///
  /// In en, this message translates to:
  /// **'Good morning! Any early spending?'**
  String get reminderMorning1Title;

  /// No description provided for @reminderMorning1Body.
  ///
  /// In en, this message translates to:
  /// **'Log your coffee, breakfast, or commute in seconds.'**
  String get reminderMorning1Body;

  /// No description provided for @reminderMorning2Title.
  ///
  /// In en, this message translates to:
  /// **'Start your day on track'**
  String get reminderMorning2Title;

  /// No description provided for @reminderMorning2Body.
  ///
  /// In en, this message translates to:
  /// **'Add any morning expenses before the day gets busy.'**
  String get reminderMorning2Body;

  /// No description provided for @reminderAfternoon1Title.
  ///
  /// In en, this message translates to:
  /// **'Midday check-in'**
  String get reminderAfternoon1Title;

  /// No description provided for @reminderAfternoon1Body.
  ///
  /// In en, this message translates to:
  /// **'Take 10 seconds to record your lunch or morning expenses.'**
  String get reminderAfternoon1Body;

  /// No description provided for @reminderAfternoon2Title.
  ///
  /// In en, this message translates to:
  /// **'Keep your balance accurate'**
  String get reminderAfternoon2Title;

  /// No description provided for @reminderAfternoon2Body.
  ///
  /// In en, this message translates to:
  /// **'Any afternoon purchases or bills? Add them to Money Flow.'**
  String get reminderAfternoon2Body;

  /// No description provided for @reminderEvening1Title.
  ///
  /// In en, this message translates to:
  /// **'Evening expense check'**
  String get reminderEvening1Title;

  /// No description provided for @reminderEvening1Body.
  ///
  /// In en, this message translates to:
  /// **'Log today\'s spending while it\'s still fresh in mind.'**
  String get reminderEvening1Body;

  /// No description provided for @reminderEvening2Title.
  ///
  /// In en, this message translates to:
  /// **'Almost done for the day'**
  String get reminderEvening2Title;

  /// No description provided for @reminderEvening2Body.
  ///
  /// In en, this message translates to:
  /// **'Did you have any evening expenses or income today?'**
  String get reminderEvening2Body;

  /// No description provided for @reminderNight1Title.
  ///
  /// In en, this message translates to:
  /// **'Quick daily wrap-up'**
  String get reminderNight1Title;

  /// No description provided for @reminderNight1Body.
  ///
  /// In en, this message translates to:
  /// **'Did you log all of today\'s transactions in Money Flow?'**
  String get reminderNight1Body;

  /// No description provided for @reminderNight2Title.
  ///
  /// In en, this message translates to:
  /// **'Before you call it a night'**
  String get reminderNight2Title;

  /// No description provided for @reminderNight2Body.
  ///
  /// In en, this message translates to:
  /// **'Record any last transactions to keep your reports accurate.'**
  String get reminderNight2Body;

  /// No description provided for @recurringAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Recurring Transaction'**
  String get recurringAddTitle;

  /// No description provided for @recurringEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Recurring Transaction'**
  String get recurringEditTitle;

  /// No description provided for @recurringFreqDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get recurringFreqDaily;

  /// No description provided for @recurringFreqWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get recurringFreqWeekly;

  /// No description provided for @recurringFreqMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get recurringFreqMonthly;

  /// No description provided for @recurringFromPrefix.
  ///
  /// In en, this message translates to:
  /// **'From: '**
  String get recurringFromPrefix;

  /// No description provided for @recurringUntilPrefix.
  ///
  /// In en, this message translates to:
  /// **'Until: '**
  String get recurringUntilPrefix;

  /// No description provided for @recurringNoEndDate.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get recurringNoEndDate;

  /// No description provided for @recurringNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get recurringNone;

  /// No description provided for @recurringRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat: '**
  String get recurringRepeatLabel;

  /// No description provided for @recurringRepeatHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get recurringRepeatHint;

  /// No description provided for @recurringCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category: '**
  String get recurringCategoryLabel;

  /// No description provided for @recurringSelectPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get recurringSelectPlaceholder;

  /// No description provided for @recurringAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount: '**
  String get recurringAmountLabel;

  /// No description provided for @recurringStartDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Date: '**
  String get recurringStartDateLabel;

  /// No description provided for @recurringEndDateLabel.
  ///
  /// In en, this message translates to:
  /// **'End Date (Optional): '**
  String get recurringEndDateLabel;

  /// No description provided for @recurringInactiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get recurringInactiveStatus;

  /// No description provided for @recurringEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Recurring Transactions'**
  String get recurringEmptyTitle;

  /// No description provided for @recurringEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add subscriptions, rent, salaries, or any regular repeating expenses and income.'**
  String get recurringEmptySubtitle;

  /// No description provided for @recurringAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Recurring transaction added successfully'**
  String get recurringAddedToast;

  /// No description provided for @recurringUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Recurring transaction updated successfully'**
  String get recurringUpdatedToast;

  /// No description provided for @recurringCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create Recurring'**
  String get recurringCreateButton;

  /// No description provided for @recurringLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load recurring transactions, Please try again'**
  String get recurringLoadError;

  /// No description provided for @recurringStatusUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update status, Please try again'**
  String get recurringStatusUpdateError;

  /// No description provided for @recurringDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete recurring transaction, Please try again'**
  String get recurringDeleteError;

  /// No description provided for @recurringInvalidAmountError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get recurringInvalidAmountError;

  /// No description provided for @recurringSelectCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get recurringSelectCategoryError;

  /// No description provided for @recurringEndBeforeStartError.
  ///
  /// In en, this message translates to:
  /// **'End date cannot be before start date'**
  String get recurringEndBeforeStartError;

  /// No description provided for @recurringSaveError.
  ///
  /// In en, this message translates to:
  /// **'Failed to save recurring transaction, Please try again'**
  String get recurringSaveError;

  /// No description provided for @recurringUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update recurring transaction, Please try again'**
  String get recurringUpdateError;

  /// No description provided for @envTitle.
  ///
  /// In en, this message translates to:
  /// **'Environments'**
  String get envTitle;

  /// No description provided for @envClosedTitle.
  ///
  /// In en, this message translates to:
  /// **'Closed Environments'**
  String get envClosedTitle;

  /// No description provided for @envNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New Environment'**
  String get envNewTitle;

  /// No description provided for @envEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Environment'**
  String get envEditTitle;

  /// No description provided for @envEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Environment'**
  String get envEditTooltip;

  /// No description provided for @envNotFound.
  ///
  /// In en, this message translates to:
  /// **'Environment not found'**
  String get envNotFound;

  /// No description provided for @envLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load environments'**
  String get envLoadError;

  /// No description provided for @envClosedLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load closed environments'**
  String get envClosedLoadError;

  /// No description provided for @envCreateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to create environment'**
  String get envCreateError;

  /// No description provided for @envCloseError.
  ///
  /// In en, this message translates to:
  /// **'Failed to close environment'**
  String get envCloseError;

  /// No description provided for @envDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete environment'**
  String get envDeleteError;

  /// No description provided for @envUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update environment'**
  String get envUpdateError;

  /// No description provided for @envDetailsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load environment details'**
  String get envDetailsLoadError;

  /// No description provided for @envAddExpenseError.
  ///
  /// In en, this message translates to:
  /// **'Failed to add expense'**
  String get envAddExpenseError;

  /// No description provided for @envDeleteExpenseError.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete expense'**
  String get envDeleteExpenseError;

  /// No description provided for @envUpdateExpenseError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update expense'**
  String get envUpdateExpenseError;

  /// No description provided for @envAddFundsError.
  ///
  /// In en, this message translates to:
  /// **'Failed to add funds'**
  String get envAddFundsError;

  /// No description provided for @envActiveListHeader.
  ///
  /// In en, this message translates to:
  /// **'Active Environments'**
  String get envActiveListHeader;

  /// No description provided for @envNoActiveCardDesc.
  ///
  /// In en, this message translates to:
  /// **'All environments are closed. Tap \"+\" to create a new one, or tap the history icon in the app bar to view closed environments.'**
  String get envNoActiveCardDesc;

  /// No description provided for @envTotalIsolatedBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Isolated Balance'**
  String get envTotalIsolatedBalance;

  /// No description provided for @envActiveCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} Active'**
  String envActiveCountLabel(int count);

  /// No description provided for @envEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Environments Yet'**
  String get envEmptyTitle;

  /// No description provided for @envEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button below to create isolated spaces for specific spending like home shopping, vacations, or projects.'**
  String get envEmptySubtitle;

  /// No description provided for @envNoClosedTitle.
  ///
  /// In en, this message translates to:
  /// **'No Closed Environments'**
  String get envNoClosedTitle;

  /// No description provided for @envNoClosedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Environments you settle or close will appear here.'**
  String get envNoClosedSubtitle;

  /// No description provided for @envSettleCloseHeader.
  ///
  /// In en, this message translates to:
  /// **'Settle & Close'**
  String get envSettleCloseHeader;

  /// No description provided for @envSettleButton.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get envSettleButton;

  /// No description provided for @envSettleConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to complete \"{name}\"? This marks the environment as finished.'**
  String envSettleConfirmDesc(String name);

  /// No description provided for @envReturnRemainingTitle.
  ///
  /// In en, this message translates to:
  /// **'Return remaining {currency} {amount} to Main Balance'**
  String envReturnRemainingTitle(String currency, String amount);

  /// No description provided for @envReturnRemainingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Records an Income transaction so funds return to your balance'**
  String get envReturnRemainingSubtitle;

  /// No description provided for @envTopUpHeader.
  ///
  /// In en, this message translates to:
  /// **'Add Funds to Environment'**
  String get envTopUpHeader;

  /// No description provided for @envDeductMainTitle.
  ///
  /// In en, this message translates to:
  /// **'Deduct from Main Balance'**
  String get envDeductMainTitle;

  /// No description provided for @envDeductMainTopUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Records as an expense in main transactions'**
  String get envDeductMainTopUpSubtitle;

  /// No description provided for @envAddFundsButton.
  ///
  /// In en, this message translates to:
  /// **'Add Funds'**
  String get envAddFundsButton;

  /// No description provided for @envTopUpAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Top-Up Amount ({currency})'**
  String envTopUpAmountLabel(String currency);

  /// No description provided for @envAmountGreaterZeroError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount greater than 0'**
  String get envAmountGreaterZeroError;

  /// No description provided for @envDeductedTitle.
  ///
  /// In en, this message translates to:
  /// **'Deducted from Main Balance'**
  String get envDeductedTitle;

  /// No description provided for @envNotDeductedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not Deducted from Main Balance'**
  String get envNotDeductedTitle;

  /// No description provided for @envDeductedNoticeDesc.
  ///
  /// In en, this message translates to:
  /// **'The initial funds for this environment were deducted from your main ledger balance.'**
  String get envDeductedNoticeDesc;

  /// No description provided for @envNotDeductedNoticeDesc.
  ///
  /// In en, this message translates to:
  /// **'This environment was created without deducting initial funds from your main balance.'**
  String get envNotDeductedNoticeDesc;

  /// No description provided for @envDeductCreateOnDesc.
  ///
  /// In en, this message translates to:
  /// **'Allocates this amount by recording a main transaction expense so it cannot be spent elsewhere.'**
  String get envDeductCreateOnDesc;

  /// No description provided for @envDeductCreateOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Initializes the environment directly without touching your main balance.'**
  String get envDeductCreateOffDesc;

  /// No description provided for @envNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Environment Name'**
  String get envNameLabel;

  /// No description provided for @envMaxChars.
  ///
  /// In en, this message translates to:
  /// **'Max {count} chars'**
  String envMaxChars(int count);

  /// No description provided for @envNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Home Shopping, Vacation'**
  String get envNameHint;

  /// No description provided for @envEnterNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get envEnterNameError;

  /// No description provided for @envMaxCharsError.
  ///
  /// In en, this message translates to:
  /// **'Name cannot exceed {count} characters'**
  String envMaxCharsError(int count);

  /// No description provided for @envDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get envDescLabel;

  /// No description provided for @envDescHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Groceries and furniture budget'**
  String get envDescHint;

  /// No description provided for @envInitialAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Initial Amount ({currency})'**
  String envInitialAmountLabel(String currency);

  /// No description provided for @envEnterInitialAmountError.
  ///
  /// In en, this message translates to:
  /// **'Please enter an initial amount'**
  String get envEnterInitialAmountError;

  /// No description provided for @envValidPositiveNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive number'**
  String get envValidPositiveNumberError;

  /// No description provided for @envCreatedToast.
  ///
  /// In en, this message translates to:
  /// **'Environment \"{name}\" created successfully'**
  String envCreatedToast(String name);

  /// No description provided for @envUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Environment \"{name}\" updated successfully'**
  String envUpdatedToast(String name);

  /// No description provided for @envRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get envRemainingLabel;

  /// No description provided for @envAllocatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Allocated'**
  String get envAllocatedLabel;

  /// No description provided for @envSpentLabel.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get envSpentLabel;

  /// No description provided for @envFinalBalanceClosed.
  ///
  /// In en, this message translates to:
  /// **'Final Balance (Closed)'**
  String get envFinalBalanceClosed;

  /// No description provided for @envExpensesActivity.
  ///
  /// In en, this message translates to:
  /// **'Expenses Activity'**
  String get envExpensesActivity;

  /// No description provided for @envRecordsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} records'**
  String envRecordsCount(int count);

  /// No description provided for @envNoExpensesRecorded.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded yet'**
  String get envNoExpensesRecorded;

  /// No description provided for @envSettleCloseAction.
  ///
  /// In en, this message translates to:
  /// **'Settle / Close'**
  String get envSettleCloseAction;

  /// No description provided for @envDeleteEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Delete Environment'**
  String get envDeleteEnvironment;

  /// No description provided for @envDeleteConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"? This action is permanent and cannot be undone. Any related transactions in the main balance will be unlocked and can be managed or deleted directly.'**
  String envDeleteConfirmDesc(String name);

  /// No description provided for @envFundsAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Funds added to environment'**
  String get envFundsAddedToast;

  /// No description provided for @envCompletedToast.
  ///
  /// In en, this message translates to:
  /// **'Environment \"{name}\" completed'**
  String envCompletedToast(String name);

  /// No description provided for @envDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'Environment deleted'**
  String get envDeletedToast;

  /// No description provided for @envAddExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get envAddExpenseTitle;

  /// No description provided for @envEditExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get envEditExpenseTitle;

  /// No description provided for @envExceedsBalanceWarning.
  ///
  /// In en, this message translates to:
  /// **'Note: Expense exceeds current environment balance.'**
  String get envExceedsBalanceWarning;

  /// No description provided for @envExpenseAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Expense added successfully'**
  String get envExpenseAddedToast;

  /// No description provided for @envExpenseUpdatedToast.
  ///
  /// In en, this message translates to:
  /// **'Expense updated successfully'**
  String get envExpenseUpdatedToast;

  /// No description provided for @secDigitsShort.
  ///
  /// In en, this message translates to:
  /// **'{count}-digit'**
  String secDigitsShort(int count);

  /// No description provided for @secSetUpPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Up PIN'**
  String get secSetUpPinTitle;

  /// No description provided for @secVerifyPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify PIN'**
  String get secVerifyPinTitle;

  /// No description provided for @secBiometricReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to access Money Flow'**
  String get secBiometricReason;

  /// No description provided for @secIncorrectPinError.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN'**
  String get secIncorrectPinError;

  /// No description provided for @secCurrentPinIncorrectError.
  ///
  /// In en, this message translates to:
  /// **'Current PIN is incorrect'**
  String get secCurrentPinIncorrectError;

  /// No description provided for @secPinsDoNotMatchError.
  ///
  /// In en, this message translates to:
  /// **'PINs do not match. Try again.'**
  String get secPinsDoNotMatchError;

  /// No description provided for @secCreatePinStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Create {lengthLabel} PIN'**
  String secCreatePinStepTitle(String lengthLabel);

  /// No description provided for @secConfirmYourPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Your PIN'**
  String get secConfirmYourPinTitle;

  /// No description provided for @secEnterCurrentPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Current PIN'**
  String get secEnterCurrentPinTitle;

  /// No description provided for @secEnterNewPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter New {lengthLabel} PIN'**
  String secEnterNewPinTitle(String lengthLabel);

  /// No description provided for @secConfirmNewPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm New PIN'**
  String get secConfirmNewPinTitle;

  /// No description provided for @secEnterYourPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Your PIN'**
  String get secEnterYourPinTitle;

  /// No description provided for @secCreatePinStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set a {lengthLabel} PIN to secure your financial data'**
  String secCreatePinStepSubtitle(String lengthLabel);

  /// No description provided for @secConfirmPinStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your {lengthLabel} PIN to confirm'**
  String secConfirmPinStepSubtitle(String lengthLabel);

  /// No description provided for @secEnterCurrentPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your existing {lengthLabel} PIN to continue'**
  String secEnterCurrentPinSubtitle(String lengthLabel);

  /// No description provided for @secEnterNewPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new {lengthLabel} security PIN'**
  String secEnterNewPinSubtitle(String lengthLabel);

  /// No description provided for @secConfirmNewPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your new {lengthLabel} PIN to confirm'**
  String secConfirmNewPinSubtitle(String lengthLabel);

  /// No description provided for @secVerifyPinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your {lengthLabel} PIN to authorize this action'**
  String secVerifyPinSubtitle(String lengthLabel);

  /// No description provided for @dmCautionBadge.
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get dmCautionBadge;

  /// No description provided for @dmNoRestorableDataError.
  ///
  /// In en, this message translates to:
  /// **'This backup file does not contain any restorable data.'**
  String get dmNoRestorableDataError;

  /// No description provided for @dmSelectAtLeastOneRestoreType.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one item type to restore.'**
  String get dmSelectAtLeastOneRestoreType;

  /// No description provided for @dmNoItemsForResetError.
  ///
  /// In en, this message translates to:
  /// **'No items selected for reset.'**
  String get dmNoItemsForResetError;

  /// No description provided for @dmNoDataForBackupError.
  ///
  /// In en, this message translates to:
  /// **'No data selected for backup'**
  String get dmNoDataForBackupError;

  /// No description provided for @dmInvalidBackupFileError.
  ///
  /// In en, this message translates to:
  /// **'This file is not a valid Money Flow backup file.'**
  String get dmInvalidBackupFileError;

  /// No description provided for @dmInvalidJsonFileError.
  ///
  /// In en, this message translates to:
  /// **'Selected file is not valid JSON.'**
  String get dmInvalidJsonFileError;

  /// No description provided for @dmInvalidBackupStructureError.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup structure.'**
  String get dmInvalidBackupStructureError;

  /// No description provided for @dmSaveBackupDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Backup File'**
  String get dmSaveBackupDialogTitle;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @budgetHistoryOver.
  ///
  /// In en, this message translates to:
  /// **'{amount} over'**
  String budgetHistoryOver(String amount);

  /// No description provided for @budgetHistoryLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String budgetHistoryLeft(String amount);

  /// No description provided for @widgetAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Added {category} {amount} ✓'**
  String widgetAddedToast(String category, String amount);

  /// No description provided for @widgetPinCategoriesToast.
  ///
  /// In en, this message translates to:
  /// **'Pin categories in Money Flow Settings first.'**
  String get widgetPinCategoriesToast;

  /// No description provided for @widgetSelectAmountToast.
  ///
  /// In en, this message translates to:
  /// **'Select an amount first.'**
  String get widgetSelectAmountToast;

  /// No description provided for @widgetResetSelectionDesc.
  ///
  /// In en, this message translates to:
  /// **'Reset selection'**
  String get widgetResetSelectionDesc;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
