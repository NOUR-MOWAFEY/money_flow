// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Money Flow';

  @override
  String get navHome => 'Home';

  @override
  String get navCharts => 'Charts';

  @override
  String get navBudget => 'Budget';

  @override
  String get navHistory => 'History';

  @override
  String get navSettings => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsUserDefault => 'User';

  @override
  String get settingsTapToEditProfile => 'Tap to edit profile';

  @override
  String get settingsPreferences => 'Preferences';

  @override
  String get settingsPersonalization => 'Personalization';

  @override
  String get settingsSecurityAndData => 'Security & Data';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System Default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageSubtitleSystem => 'Follows your device language';

  @override
  String get languageSubtitleEnglish => 'Use English interface';

  @override
  String get languageSubtitleArabic => 'استخدام الواجهة العربية';

  @override
  String get settingsThemes => 'Themes';

  @override
  String get settingsQuickCategories => 'Quick Categories';

  @override
  String get settingsQuickCategoriesMostUsedEmpty =>
      'Most used (no transactions yet)';

  @override
  String settingsQuickCategoriesMostUsedActive(int count) {
    return 'Most used (top $count active)';
  }

  @override
  String get settingsQuickCategoriesEmpty =>
      'Choose up to 4 categories or use most used';

  @override
  String settingsQuickCategoriesPinned(int count, String names) {
    return '$count/4 pinned: $names';
  }

  @override
  String get settingsQuickAddWidget => 'Quick Add Widget';

  @override
  String settingsQuickAddWidgetSubtitle(String amounts, String currency) {
    return 'Amounts: $amounts $currency';
  }

  @override
  String get settingsDefaultCurrency => 'Default Currency';

  @override
  String get settingsManageCategories => 'Manage Categories';

  @override
  String get settingsManageCategoriesSubtitle => 'Organize your categories';

  @override
  String get settingsRecurringTransactions => 'Recurring Transactions';

  @override
  String get settingsRecurringTransactionsSubtitle =>
      'View and edit repeating items';

  @override
  String get settingsAutoShowKeyboard => 'Auto Show Keyboard';

  @override
  String get settingsAutoShowKeyboardOn => 'Focus amount in Add Transaction';

  @override
  String get settingsAutoShowKeyboardOff => 'Tap amount field manually';

  @override
  String get settingsDailyReminders => 'Daily Reminders';

  @override
  String get settingsFingerprintPin => 'Fingerprint / PIN';

  @override
  String get settingsFingerprintPinSubtitle =>
      'App lock, biometric and PIN settings';

  @override
  String get settingsBackupData => 'Backup Data';

  @override
  String get settingsBackupDataSubtitle => 'Export JSON backup of your data';

  @override
  String get settingsRestoreData => 'Restore Data';

  @override
  String get settingsRestoreDataSubtitle => 'Restore from a JSON backup file';

  @override
  String get settingsResetData => 'Reset Data';

  @override
  String get settingsResetDataSubtitle => 'Permanently delete all data';

  @override
  String get reminderSummaryOff => 'Off';

  @override
  String get reminderModeAuto => 'Auto';

  @override
  String get reminderModeManual => 'Manual';

  @override
  String reminderSummaryActive(String mode, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'reminders',
      one: 'reminder',
    );
    return '$mode · $count $_temp0 daily';
  }

  @override
  String get themeStyleLight => 'Light';

  @override
  String get themeStyleLightSubtitle => 'Crisp bright surfaces';

  @override
  String get themeStyleDark => 'Dark';

  @override
  String get themeStyleDarkSubtitle => 'Balanced dark surfaces';

  @override
  String get themeStylePureDark => 'Pure Dark';

  @override
  String get themeStylePureDarkSubtitle => 'True black for OLED';

  @override
  String get themeStyleTinted => 'Tinted';

  @override
  String get themeStyleTintedSubtitle => 'Accent-infused dark';

  @override
  String get themeAppearance => 'Appearance';

  @override
  String get themePrimaryColor => 'Primary Color';

  @override
  String get themePreview => 'Preview';

  @override
  String get themePrimaryButton => 'Primary Button';

  @override
  String get themeDefaultTag => '• Default';

  @override
  String get themeDefaultWord => 'Default';

  @override
  String get themeCustomColor => 'Custom Color';

  @override
  String get themeCustomColorActive => 'Custom color active';

  @override
  String get themeCustomColorPick => 'Pick any primary color from the wheel';

  @override
  String get themePickCustomColor => 'Pick Custom Color';

  @override
  String get themeDarkenedContrast => 'Darkened for button contrast';

  @override
  String get themeApply => 'Apply';

  @override
  String get themeResetToDefault => 'Reset to Default';

  @override
  String get themeColorOceanBlue => 'Ocean Blue';

  @override
  String get themeColorRoyalIndigo => 'Royal Indigo';

  @override
  String get themeColorViolet => 'Violet';

  @override
  String get themeColorFuchsia => 'Fuchsia';

  @override
  String get themeColorRose => 'Rose';

  @override
  String get themeColorCrimson => 'Crimson';

  @override
  String get themeColorSunsetOrange => 'Sunset Orange';

  @override
  String get themeColorAmber => 'Amber';

  @override
  String get themeColorEmerald => 'Emerald';

  @override
  String get themeColorTeal => 'Teal';

  @override
  String get themeColorCustom => 'Custom';

  @override
  String themeColorWithDefault(String name) {
    return '$name (Default)';
  }

  @override
  String get homeHello => 'Hello,';

  @override
  String get homeShowBalance => 'Show balance';

  @override
  String get homeHideBalance => 'Hide balance';

  @override
  String get homeEnvironments => 'Environments';

  @override
  String get homeManage => 'Manage';

  @override
  String get homeNoActiveEnvironments => 'No Active Environments';

  @override
  String get homeNoActiveEnvironmentsSubtitle =>
      'Set aside and isolate money for trips, events, or specific budgets.';

  @override
  String get homeCreateEnvironment => 'Create Environment';

  @override
  String homeClosedEnvironments(int count) {
    return 'Closed Environments ($count)';
  }

  @override
  String get homeCurrentBalance => 'Current Balance';

  @override
  String get homeViewTotalBalanceTooltip => 'View total balance details';

  @override
  String get homeLoadingBalance => 'Loading...';

  @override
  String get homeFailedLoadBalance => 'Failed to load balance';

  @override
  String get homeLatestTransactions => 'Latest transactions';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get envDeductedFromMain => 'Deducted from Main';

  @override
  String get envNotDeductedFromMain => 'Not deducted from Main';

  @override
  String get envClosed => 'Closed';

  @override
  String envOfAmount(String amount) {
    return 'of $amount';
  }

  @override
  String get historyTitle => 'Transactions History';

  @override
  String get historySubtitle =>
      'Search, filter, and review all your transactions';

  @override
  String get historySearchHint => 'Search by title or amount...';

  @override
  String get historyScrollToTop => 'Scroll to top';

  @override
  String get historyAll => 'All';

  @override
  String get historyExpenses => 'Expenses';

  @override
  String get historyIncome => 'Income';

  @override
  String get historyDate => 'Date';

  @override
  String get historyCategory => 'Category';

  @override
  String get historyAllTime => 'All Time';

  @override
  String get historyThisWeek => 'This Week';

  @override
  String get historyThisMonth => 'This Month';

  @override
  String get historyCustomRange => 'Custom Range';

  @override
  String get historyNewestFirst => 'Newest First';

  @override
  String get historyOldestFirst => 'Oldest First';

  @override
  String get historyHighestAmount => 'Highest Amount';

  @override
  String get historyLowestAmount => 'Lowest Amount';

  @override
  String get historySelectDateRange => 'Select Date Range';

  @override
  String get historyFilterByCategory => 'Filter by Category';

  @override
  String get historyAllCategories => 'All Categories';

  @override
  String get historySortTransactions => 'Sort Transactions';

  @override
  String get historyResetAll => 'Reset All';

  @override
  String historyTransactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'transactions',
      one: 'transaction',
    );
    return '$count $_temp0 found';
  }

  @override
  String get historyNet => 'Net: ';

  @override
  String get historyNoMatching => 'No matching transactions';

  @override
  String get historyNoMatchingSubtitle =>
      'Try changing your filters or search keywords';

  @override
  String get historyNoTransactions => 'No transactions yet';

  @override
  String get historyNoTransactionsSubtitle =>
      'Add your first transaction to see your history here';

  @override
  String get historyResetFilters => 'Reset Filters';

  @override
  String get txAddTitle => 'Add Transaction';

  @override
  String get txEditTitle => 'Edit Transaction';

  @override
  String get txAddButton => 'Add';

  @override
  String get txEditButton => 'Edit';

  @override
  String get txSaveButton => 'Save';

  @override
  String get selectCategoryTitle => 'Select Category';

  @override
  String get txExpenses => 'Expenses';

  @override
  String get txIncome => 'Income';

  @override
  String get budgetTitle => 'Budget';

  @override
  String get budgetSubtitle => 'Set spending limits and track your progress';

  @override
  String get budgetHistoryTooltip => 'Budget History';

  @override
  String get budgetEmptyMessage =>
      'No budgets yet.\nTap + to add your first limit.';

  @override
  String get budgetPeriodWeekly => 'Weekly';

  @override
  String get budgetPeriodMonthly => 'Monthly';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsPeriodDaily => 'Daily';

  @override
  String get reportsPeriodWeekly => 'Weekly';

  @override
  String get reportsPeriodMonthly => 'Monthly';

  @override
  String get reportsAvgDailySpend => 'Avg Daily Spend';

  @override
  String reportsOverDays(int days) {
    return 'Over $days days';
  }

  @override
  String reportsVsPrev(String arrow, String percent) {
    return '$arrow $percent% vs prev';
  }

  @override
  String get reportsNetCashFlow => 'Net Cash Flow';

  @override
  String get reportsNoIncomeLogged => 'No income logged';

  @override
  String reportsSavingsPercent(String percent) {
    return 'Savings: $percent%';
  }

  @override
  String get reportsTopCategory => 'Top Category';

  @override
  String get reportsNone => 'None';

  @override
  String get reportsNoExpensesYet => 'No expenses yet';

  @override
  String get reportsAvgExpense => 'Avg Expense';

  @override
  String reportsTransactionsCount(int count) {
    return '$count transactions';
  }

  @override
  String get reportsPeriodHighlights => 'Period Highlights';

  @override
  String get reportsHighestSpendDay => 'Highest Spend Day';

  @override
  String get reportsLargestExpense => 'Largest Expense';

  @override
  String get reportsNoSpendDays => 'No-Spend Days';

  @override
  String get reportsNoExpenses => 'No expenses';

  @override
  String reportsDaysRatio(int noSpend, int total) {
    return '$noSpend / $total days';
  }

  @override
  String get reportsCategoryNets => 'Category Nets';

  @override
  String reportsSeeAllCount(int count) {
    return 'See all ($count)';
  }

  @override
  String get reportsNoCategoryActivity =>
      'No category activity for this period';

  @override
  String get reportsIncomeAndExpenses => 'Income & Expenses';

  @override
  String get reportsSpendingBreakdown => 'Spending Breakdown';

  @override
  String get reportsNoExpensesPeriod => 'No expenses for this period';

  @override
  String get reportsNetIncome => 'Net Income';

  @override
  String get reportsNetExpense => 'Net Expense';

  @override
  String reportsTransactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonReset => 'Reset';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get commonAreYouSure => 'Are you sure ?';

  @override
  String get commonProceedPrompt => 'Do you really want to proceed?';

  @override
  String get valEnterAmount => 'Please enter an amount';

  @override
  String get valChooseCategory => 'Please choose a category';

  @override
  String get valCategoryUnavailable =>
      'Selected category is no longer available. Please select another category';

  @override
  String get valRequiredField => 'Required Field';

  @override
  String get valMaxTwoLines => 'Enter at most 2 lines';

  @override
  String get valMaxTenLetters => 'Each line must be at most 10 letters';

  @override
  String get txMostUsedCategories => 'Most Used Categories';

  @override
  String get txPinnedCategories => 'Pinned Categories';

  @override
  String get txEnvTransactionTitle => 'Environment Transaction';

  @override
  String txEnvTransactionBody(String title) {
    return 'This transaction is linked to an environment (\"$title\").\n\nTo preserve budget and balance consistency, it cannot be modified or deleted directly from transactions. You can manage, top up, or settle it in the Environments section.';
  }

  @override
  String get txUnderstood => 'Understood';

  @override
  String get calcTitle => 'Calculator';

  @override
  String get catSearchHint => 'Search for Category';

  @override
  String get totalBalanceTitle => 'Total Balance';

  @override
  String get totalBalanceSubtitle => 'Main Ledger + Environments';

  @override
  String get totalBalanceMainLedger => 'Main Ledger';

  @override
  String get totalBalanceMainLedgerBalance => 'Main Ledger Balance';

  @override
  String get totalBalanceMainLedgerDesc =>
      'Primary account and cash transactions';

  @override
  String get totalBalanceTotalInflow => 'Total Inflow';

  @override
  String get totalBalanceTotalOutflow => 'Total Outflow';

  @override
  String totalBalanceRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'transactions',
      one: 'transaction',
    );
    return '$count $_temp0 recorded';
  }

  @override
  String get totalBalanceViewHistory => 'View History';

  @override
  String get secTitle => 'Security';

  @override
  String get secAuthentication => 'Authentication';

  @override
  String get secPinManagement => 'PIN Management';

  @override
  String get secAppLock => 'App Lock';

  @override
  String secAppLockActive(String lengthLabel) {
    return 'App is protected with $lengthLabel PIN';
  }

  @override
  String secAppLockInactive(String lengthLabel) {
    return 'Enable $lengthLabel PIN to secure the app';
  }

  @override
  String get secBiometrics => 'Fingerprint / Biometrics';

  @override
  String get secBiometricsUnsupported =>
      'Biometrics not supported on this device';

  @override
  String get secBiometricsEnableLockFirst => 'Enable App Lock first';

  @override
  String get secBiometricsUnlockDesc => 'Unlock using Fingerprint or Face ID';

  @override
  String get secPinLength => 'PIN Length';

  @override
  String secPinLengthActive(String lengthLabel) {
    return 'Using $lengthLabel PIN (verifies current PIN to switch)';
  }

  @override
  String get secPinLengthInactive => 'Choose 4 or 6 digits for your PIN';

  @override
  String secDigitsCount(int count) {
    return '$count Digits';
  }

  @override
  String get secChangePin => 'Change PIN';

  @override
  String secChangePinActive(String lengthLabel) {
    return 'Update your current $lengthLabel PIN';
  }

  @override
  String get secChangePinInactive => 'Enable App Lock to set a PIN';

  @override
  String get secLocalSecurityTitle => 'End-to-End Local Security';

  @override
  String secLocalSecurityDesc(String lengthLabel) {
    return 'Your $lengthLabel PIN is cryptographically hashed with SHA-256 and stored exclusively inside your device secure enclave/keychain.';
  }

  @override
  String get secWelcomeBack => 'Welcome Back';

  @override
  String secEnterPinAccess(String lengthLabel) {
    return 'Enter your $lengthLabel PIN to access Money Flow';
  }

  @override
  String get secClear => 'Clear';

  @override
  String get secAppLockEnabledToast => 'App Lock enabled successfully';

  @override
  String get secConfirmPinToDisable => 'Confirm PIN to Disable';

  @override
  String get secAppLockDisabledToast => 'App Lock disabled';

  @override
  String get secBiometricEnabledToast => 'Biometric unlock enabled';

  @override
  String get secBiometricDisabledToast => 'Biometric unlock disabled';

  @override
  String get secBiometricFailedToast =>
      'Biometric authentication cancelled or unavailable';

  @override
  String get secPinChangedToast => 'PIN changed successfully';

  @override
  String secSwitchPinTitle(int length) {
    return 'Switch to $length-Digit PIN';
  }

  @override
  String secPinUpdatedToast(int length) {
    return 'PIN updated to $length digits';
  }

  @override
  String get dmBackupTitle => 'Backup';

  @override
  String get dmBackupSavedToast => 'Backup saved to device successfully!';

  @override
  String get dmBackupSharedToast => 'Backup file shared successfully!';

  @override
  String get dmWhatToBackup => 'What do you want to backup?';

  @override
  String get dmSafeOffline => 'Safe & Offline';

  @override
  String get dmBackupSafeDesc =>
      'Your backup is generated directly on your device as a JSON file. No data is sent to external servers.';

  @override
  String get dmSelectAtLeastOneBackup =>
      'Please select at least one item to back up.';

  @override
  String get dmExportJsonFile => 'Export JSON File';

  @override
  String get dmExportBackup => 'Export Backup';

  @override
  String get dmExportChooseHow =>
      'Choose how you want to export your backup JSON file';

  @override
  String get dmSaveToDevice => 'Save to Device';

  @override
  String get dmSaveToDeviceDesc =>
      'Select a folder on your device to save the file';

  @override
  String get dmShareBackup => 'Share Backup';

  @override
  String get dmShareBackupDesc =>
      'Send via WhatsApp, Google Drive, Email, etc.';

  @override
  String get dmSelectAll => 'Select all';

  @override
  String get dmRestoreTitle => 'Restore Data';

  @override
  String dmRestoredSuccessToast(int count) {
    return 'Successfully restored $count items!';
  }

  @override
  String get dmRestoreFromBackup => 'Restore from Backup';

  @override
  String get dmRestoreIntro =>
      'Import transactions, categories, budgets, and settings from a previously saved JSON file.';

  @override
  String get dmRestoreSafeDesc =>
      'Restoring data processes your JSON backup file completely on your device. No data is uploaded or transmitted externally.';

  @override
  String get dmRestoreFlexibleTitle => 'Flexible Options';

  @override
  String get dmRestoreFlexibleDesc =>
      'Once a backup file is chosen, you can preview all records, select specific items, and choose between merging or replacing existing data.';

  @override
  String get dmReadingFile => 'Reading backup file...';

  @override
  String get dmSelectBackupFile => 'Select Backup File';

  @override
  String get dmSelectBackupFileDesc =>
      'Tap to browse your device for a Money Flow JSON backup file (.json)';

  @override
  String get dmBrowseFiles => 'Browse Files';

  @override
  String get dmUnknownDate => 'Unknown Date';

  @override
  String dmExportedLabel(String date) {
    return 'Exported: $date';
  }

  @override
  String get dmChangeFile => 'Change';

  @override
  String dmTotalItemsFound(int count) {
    return '$count total items found in backup';
  }

  @override
  String get dmWhatToRestore => 'What do you want to restore?';

  @override
  String get dmSelectAtLeastOneRestore =>
      'Please select at least one item to restore.';

  @override
  String get dmRestoreSelectedData => 'Restore Selected Data';

  @override
  String get dmRestoreMode => 'Restore Mode';

  @override
  String get dmRestoreMergeTitle => 'Merge with Existing Data';

  @override
  String get dmRestoreMergeDesc =>
      'Keep current data and add records from backup without deleting anything.';

  @override
  String get dmRestoreReplaceTitle => 'Replace Existing Data';

  @override
  String get dmRestoreReplaceDesc =>
      'Erase current records for selected types and replace them with backup items.';

  @override
  String get dmConfirmRestore => 'Confirm Restore';

  @override
  String dmConfirmRestoreReplaceDesc(int count) {
    return 'Warning: You selected \"Replace Existing Data\". Current data for the selected types will be erased and replaced with $count records from this backup.';
  }

  @override
  String dmConfirmRestoreMergeDesc(int count) {
    return 'Selected data ($count items) will be merged into your current data without deleting anything.';
  }

  @override
  String get dmCannotUndone => 'This action cannot be undone.';

  @override
  String get dmRestoreNow => 'Restore Now';

  @override
  String get dmResetTitle => 'Reset Data';

  @override
  String dmResetSuccessToast(int count) {
    return 'Successfully deleted $count records.';
  }

  @override
  String get dmWhatToReset => 'What do you want to reset?';

  @override
  String get dmPermanentAction => 'Permanent Action';

  @override
  String get dmPermanentActionDesc =>
      'Deleted data cannot be recovered. We strongly recommend exporting a backup before resetting.';

  @override
  String get dmSelectAtLeastOneReset =>
      'Please select at least one item to reset.';

  @override
  String get dmResetSelectedData => 'Reset Selected Data';

  @override
  String get dmPermanentlyDeleteTitle => 'Permanently Delete?';

  @override
  String dmPermanentlyDeleteDesc(int count) {
    return 'Are you sure you want to delete $count selected records? This will permanently erase your data from this device.';
  }

  @override
  String get dmResetWarning =>
      'This action cannot be undone. Consider exporting a backup first.';

  @override
  String get dmTypeTransactions => 'Transactions';

  @override
  String get dmTypeCategories => 'Categories';

  @override
  String get dmTypePinnedCategories => 'Pinned Categories';

  @override
  String get dmTypeBudgets => 'Budgets';

  @override
  String get dmTypeRecurringTransactions => 'Recurring Transactions';

  @override
  String get dmTypeEnvironments => 'Environments';

  @override
  String get dmTypeUserProfile => 'Profile & Settings';

  @override
  String get catFood => 'Food';

  @override
  String get catTransport => 'Transport';

  @override
  String get catShopping => 'Shopping';

  @override
  String get catBills => 'Bills';

  @override
  String get catRent => 'Rent';

  @override
  String get catHealth => 'Health';

  @override
  String get catEducation => 'Education';

  @override
  String get catEntertainment => 'Entertainment';

  @override
  String get catTravel => 'Travel';

  @override
  String get catGroceries => 'Groceries';

  @override
  String get catSubscriptions => 'Subscriptions';

  @override
  String get catCoffee => 'Coffee';

  @override
  String get catFitness => 'Fitness';

  @override
  String get catBeauty => 'Beauty';

  @override
  String get catClothing => 'Clothing';

  @override
  String get catElectronics => 'Electronics';

  @override
  String get catFuel => 'Fuel';

  @override
  String get catInsurance => 'Insurance';

  @override
  String get catRepairs => 'Repairs';

  @override
  String get catPets => 'Pets';

  @override
  String get catKids => 'Kids';

  @override
  String get catBooks => 'Books';

  @override
  String get catCharity => 'Charity';

  @override
  String get catGifts => 'Gifts';

  @override
  String get catOther => 'Other';

  @override
  String get catSalary => 'Salary';

  @override
  String get catFreelance => 'Freelance';

  @override
  String get catBusiness => 'Business';

  @override
  String get catInvestment => 'Investment';

  @override
  String get catGift => 'Gift';

  @override
  String get catBonus => 'Bonus';

  @override
  String get catCommission => 'Commission';

  @override
  String get catSideHustle => 'Side Hustle';

  @override
  String get catSelling => 'Selling';

  @override
  String get catRefund => 'Refund';

  @override
  String get catDeleted => 'Deleted Category';

  @override
  String get catDefault => 'Category';

  @override
  String get commonRetry => 'Retry';

  @override
  String get envStatusActive => 'Active';

  @override
  String get notifChannelName => 'Daily Transaction Reminders';

  @override
  String get notifChannelDescription =>
      'Reminders to log your daily income and expenses';

  @override
  String get onboardingBrandName => 'MoneyFlow';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSlide1Title => 'Track Every Penny';

  @override
  String get onboardingSlide1Desc =>
      'Effortlessly log income and daily expenses with categories, notes, and instant real-time balance calculations.';

  @override
  String get onboardingSlide2Title => 'Set Smart Budgets';

  @override
  String get onboardingSlide2Desc =>
      'Establish monthly or weekly spending limits for categories to stay disciplined and save more money.';

  @override
  String get onboardingSlide3Title => 'Visual Insights & Charts';

  @override
  String get onboardingSlide3Desc =>
      'Gain complete visibility over your financial habits with rich interactive trend charts and spending breakdowns.';

  @override
  String get onboardingSetupTitle => 'Personalize Your App';

  @override
  String get onboardingSetupSubtitle =>
      'Configure your profile and primary currency';

  @override
  String get onboardingPhotoOptional => 'Photo (Optional)';

  @override
  String get onboardingYourName => 'Your Name';

  @override
  String get onboardingNameHint => 'e.g. Nour Mowafey';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get onboardingPickImageError =>
      'Failed to select image. Please try again.';

  @override
  String get onboardingEmptyNameError =>
      'Please enter your name to get started';

  @override
  String get onboardingCompleteError =>
      'Failed to finish setup. Please try again.';

  @override
  String get profileEditTitle => 'Edit Profile';

  @override
  String get profileUpdatedToast => 'Profile updated successfully!';

  @override
  String get profileDisplayName => 'Display Name';

  @override
  String get profileNameHint => 'Enter your name';

  @override
  String get profileNameEmptyError => 'Name cannot be empty';

  @override
  String get profileSaveChanges => 'Save Changes';

  @override
  String get profileAccountStorage => 'Account & Storage';

  @override
  String get profileTransactions => 'Transactions';

  @override
  String get profileBudgets => 'Budgets';

  @override
  String get profileStorage => 'Storage';

  @override
  String get profileStorageLocalHive => 'Local / Hive';

  @override
  String get profilePhotoSheetTitle => 'Profile Photo';

  @override
  String get profileTakePhoto => 'Take Photo';

  @override
  String get profileChooseGallery => 'Choose from Gallery';

  @override
  String get profileRemovePhoto => 'Remove Photo';

  @override
  String get profilePickImageError =>
      'Failed to pick image. Please check permissions.';

  @override
  String get profileEnterNameError => 'Please enter your name';

  @override
  String get profileSaveError => 'Failed to save profile. Please try again.';

  @override
  String get txLoadError => 'Failed to load transactions, Please try again';

  @override
  String get txAddError => 'Failed to add transaction, Please try again';

  @override
  String get txDeleteEnvError =>
      'Environment transactions cannot be deleted directly. Settle or manage the environment instead.';

  @override
  String get txDeleteError => 'Failed to delete transaction, Please try again';

  @override
  String get txEditEnvError =>
      'Environment transactions cannot be modified directly. Manage the environment instead.';

  @override
  String get txEditError => 'Failed to edit transaction, Please try again';

  @override
  String get txDeleteAllError =>
      'Failed to delete all transactions, Please try again';

  @override
  String get catAddNewTitle => 'Add New Category';

  @override
  String get catEditTitle => 'Edit Category';

  @override
  String get catDefaultCannotEdit => 'Default categories cannot be edited';

  @override
  String get catNameLabel => 'Category Name: ';

  @override
  String get catTypeLabel => 'Category Type: ';

  @override
  String get catTypeHint => 'Category type';

  @override
  String get catIconLabel => 'Icon: ';

  @override
  String get catColorLabel => 'Color: ';

  @override
  String get catSearchIconsHint => 'Search for icons';

  @override
  String get commonUse => 'Use';

  @override
  String get commonCreate => 'Create';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get catChooseColor => 'Choose a color';

  @override
  String get catUpdatedToast => 'Category updated successfully';

  @override
  String get catDeleteConfirmMessage =>
      'Are you sure you want to delete this category? This action is permanent and cannot be undone.';

  @override
  String get catEnterNameError => 'Please enter a category name';

  @override
  String get catSelectIconError => 'Please select an icon';

  @override
  String get catSelectColorError => 'Please select a color';

  @override
  String get catSelectTypeError => 'Please select a type';

  @override
  String get catLoadError => 'Failed to load categories';

  @override
  String get catDuplicateNameError =>
      'A category with this name already exists.';

  @override
  String get catDefaultModifyError => 'Default categories cannot be modified';

  @override
  String get catUpdateError => 'Failed to update category';

  @override
  String get catDefaultDeleteError => 'Default categories cannot be deleted';

  @override
  String get catDeleteError => 'Failed to delete category';

  @override
  String get catSaveError => 'Failed to save category';

  @override
  String get budgetAddTitle => 'Add Budget';

  @override
  String get budgetEditTitle => 'Edit Budget';

  @override
  String get budgetHistoryTitle => 'Budget History';

  @override
  String get budgetAddedToast => 'Budget added successfully';

  @override
  String get budgetUpdatedToast => 'Budget updated successfully';

  @override
  String get budgetPeriodLabel => 'Period';

  @override
  String get budgetLimitAmountLabel => 'Limit Amount';

  @override
  String get budgetCategoryLabel => 'Category';

  @override
  String get budgetDeleteTitle => 'Delete Budget';

  @override
  String budgetDeleteConfirmDesc(String title) {
    return 'Are you sure you want to delete the \"$title\" budget? This action cannot be undone.';
  }

  @override
  String get budgetHistoryEmptyAll =>
      'No budgets yet.\nCreate a budget first to track your spending history.';

  @override
  String get budgetHistoryEmptyMonthly =>
      'No monthly budgets found.\nSwitch period or add a monthly budget.';

  @override
  String get budgetHistoryEmptyWeekly =>
      'No weekly budgets found.\nSwitch period or add a weekly budget.';

  @override
  String budgetHistoryCategoryTitle(String title) {
    return '$title Budget';
  }

  @override
  String get budgetHistoryAllBudgets => 'All Budgets';

  @override
  String budgetHistoryMonthUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Months',
      one: 'Month',
    );
    return '$_temp0';
  }

  @override
  String budgetHistoryWeekUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Weeks',
      one: 'Week',
    );
    return '$_temp0';
  }

  @override
  String budgetHistoryMonthsTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'months',
      one: 'month',
    );
    return '$count $_temp0 tracked';
  }

  @override
  String budgetHistoryWeeksTracked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'weeks',
      one: 'week',
    );
    return '$count $_temp0 tracked';
  }

  @override
  String budgetHistoryWithinBudget(int onTrack, int total) {
    return '$onTrack/$total within budget';
  }

  @override
  String budgetHistoryAvgSpent(int percentage) {
    return 'Avg. Spent ($percentage%)';
  }

  @override
  String get budgetHistoryNetUnderLimit => 'Net Under Limit';

  @override
  String get budgetHistoryNetOverLimit => 'Net Over Limit';

  @override
  String get budgetHistorySpentVsLimit => 'Spent vs Budget Limit';

  @override
  String get budgetHistoryLegendLimit => 'Budget Limit';

  @override
  String get budgetHistoryLegendOnTrack => 'On Track';

  @override
  String get budgetHistoryLegendNearOver => 'Near / Over';

  @override
  String get budgetHistoryTooltipLimit => 'Limit';

  @override
  String budgetHistoryTooltipSpent(int percentage) {
    return 'Spent ($percentage%)';
  }

  @override
  String get budgetHistoryStatusOver => 'Over Budget';

  @override
  String get budgetHistoryStatusNear => 'Near Limit';

  @override
  String get budgetHistoryStatusOnTrack => 'On Track';

  @override
  String get budgetHistoryCurrentBadge => 'Current';

  @override
  String get budgetHistoryTapInspect => 'Tap to inspect expenses';

  @override
  String get budgetHistoryNoExpenses =>
      'No expenses recorded for this category in this period.';

  @override
  String get budgetLoadError => 'Failed to load budgets, Please try again';

  @override
  String get budgetHistoryLoadError =>
      'Failed to load budget history. Please try again.';

  @override
  String get budgetSelectCategoryError => 'Please select a category';

  @override
  String get budgetInvalidLimitError => 'Please enter a valid limit amount';

  @override
  String get budgetDuplicateError =>
      'A budget already exists for this category';

  @override
  String get budgetUpdateError => 'Failed to update budget, Please try again';

  @override
  String get budgetDeleteError => 'Failed to delete budget, Please try again';

  @override
  String get budgetSaveError => 'Failed to save budget, Please try again';

  @override
  String get reportsCategoryNetsTitle => 'Category Nets';

  @override
  String get reportsNoCategoriesFilter => 'No categories found for this filter';

  @override
  String get reportsNetExpenses => 'Net Expenses';

  @override
  String get reportsCategoryNetsLoadError => 'Failed to load category nets';

  @override
  String get reportsLoadError => 'Failed to load reports, Please try again';

  @override
  String get currencyViewTitle => 'Currency';

  @override
  String get currencySearchHint => 'Search for currency';

  @override
  String get pinnedCategoriesTitle => 'Pinned Categories';

  @override
  String get pinnedModeLabel => 'Pinned';

  @override
  String get mostUsedModeLabel => 'Most Used';

  @override
  String get pinnedQuickSelectionMode => 'Quick Selection Mode';

  @override
  String get pinnedModeMostUsedDesc =>
      'Automatically shows your top 4 most frequently used categories when adding a transaction.';

  @override
  String get pinnedModeManualDesc =>
      'Manually pick up to 4 categories to pin under the category field when adding a transaction.';

  @override
  String get pinnedChooseCategories => 'Choose Categories';

  @override
  String get pinnedMaxFourToast => 'You can pin at most 4 categories';

  @override
  String get pinnedSelectedCategories => 'Selected Categories';

  @override
  String get pinnedSlashFourLabel => '/ 4 pinned';

  @override
  String get pinnedClearAll => 'Clear all';

  @override
  String get pinnedTapToPinHint =>
      'Tap any category below to pin it (up to 4).';

  @override
  String get pinnedNoMostUsedTitle => 'No Most Used Categories Yet';

  @override
  String get pinnedNoMostUsedDesc =>
      'Add transactions first and your top 4 most used categories will appear here automatically.';

  @override
  String pinnedTopMostUsedTitle(int count) {
    return 'Top $count Most Used';
  }

  @override
  String get catTypeExpenseSingle => 'Expense';

  @override
  String get catTypeIncomeSingle => 'Income';

  @override
  String get widgetAddModeLabel => 'Add (+)';

  @override
  String get widgetSetModeLabel => 'Set';

  @override
  String widgetQuickAmountTitle(int number) {
    return 'Quick Amount #$number';
  }

  @override
  String widgetEnterAmountHint(String currency) {
    return 'Enter amount ($currency)';
  }

  @override
  String get widgetAmountPositiveWarning => 'Enter an amount greater than 0';

  @override
  String widgetAddCategoryAction(String category) {
    return 'Add $category';
  }

  @override
  String get widgetOpenAppAction => 'Open Money Flow';

  @override
  String get widgetQuickAmountChips => 'Quick Amount Chips';

  @override
  String get widgetCustomizeAmountHint =>
      'Tap any chip below to customize its amount';

  @override
  String get widgetAmountTapBehavior => 'Amount Tap Behavior';

  @override
  String get widgetAdditiveDesc =>
      'Tapping a chip adds to the current widget amount (e.g. +100 then +50 = 150).';

  @override
  String get widgetExactDesc =>
      'Tapping a chip sets the widget amount directly to that value.';

  @override
  String get widgetManualPinLabel => 'Manual Pin';

  @override
  String get widgetCustomizeCategoriesTitle => 'Customize 4 Categories';

  @override
  String get widgetCategoriesSharedNote =>
      'Uses the same 4 pinned or most-used categories shown in Add Transaction.';

  @override
  String get widgetLivePreviewTitle => 'Live Widget Preview';

  @override
  String get widgetAddToHomeScreen => 'Add Quick Add Widget to Home Screen';

  @override
  String get widgetPinConfirmToast =>
      'Confirm on your launcher to place the Quick Add widget.';

  @override
  String get widgetPinFallbackToast =>
      'Long-press your home screen and pick Money Flow Quick Add from Widgets.';

  @override
  String get reminderPauseModeOff => 'Off';

  @override
  String get reminderPauseModeCooldown => 'Cooldown';

  @override
  String get reminderPauseModeAllDay => 'All Day';

  @override
  String get reminderPauseOffDesc =>
      'All scheduled reminders fire normally even after you log a transaction.';

  @override
  String get reminderPauseCooldownDesc =>
      'Skips reminders scheduled within 3 hours after you log a transaction.';

  @override
  String get reminderPauseAllDayDesc =>
      'Skips all remaining reminders for the rest of today once you log.';

  @override
  String get reminderPauseSectionTitle => 'Pause After Logging';

  @override
  String get reminderModeAutoDesc =>
      'Automatically spaces your chosen number of reminders across the day.';

  @override
  String get reminderModeManualDesc =>
      'Pick the exact reminder count (1–5) and custom times.';

  @override
  String get reminderModeSectionTitle => 'Reminder Mode';

  @override
  String get reminderCustomSchedule => 'Custom Schedule';

  @override
  String get reminderAutoSchedule => 'Auto Schedule';

  @override
  String get reminderPerDay => 'Reminders per day';

  @override
  String get reminderTransactionReminders => 'Transaction Reminders';

  @override
  String get reminderPermissionWarning =>
      'Enable notification permissions in system settings to receive reminders.';

  @override
  String get reminderDuplicateTimeInfo => 'This reminder time is already set.';

  @override
  String get reminderMorning1Title => 'Good morning! Any early spending?';

  @override
  String get reminderMorning1Body =>
      'Log your coffee, breakfast, or commute in seconds.';

  @override
  String get reminderMorning2Title => 'Start your day on track';

  @override
  String get reminderMorning2Body =>
      'Add any morning expenses before the day gets busy.';

  @override
  String get reminderAfternoon1Title => 'Midday check-in';

  @override
  String get reminderAfternoon1Body =>
      'Take 10 seconds to record your lunch or morning expenses.';

  @override
  String get reminderAfternoon2Title => 'Keep your balance accurate';

  @override
  String get reminderAfternoon2Body =>
      'Any afternoon purchases or bills? Add them to Money Flow.';

  @override
  String get reminderEvening1Title => 'Evening expense check';

  @override
  String get reminderEvening1Body =>
      'Log today\'s spending while it\'s still fresh in mind.';

  @override
  String get reminderEvening2Title => 'Almost done for the day';

  @override
  String get reminderEvening2Body =>
      'Did you have any evening expenses or income today?';

  @override
  String get reminderNight1Title => 'Quick daily wrap-up';

  @override
  String get reminderNight1Body =>
      'Did you log all of today\'s transactions in Money Flow?';

  @override
  String get reminderNight2Title => 'Before you call it a night';

  @override
  String get reminderNight2Body =>
      'Record any last transactions to keep your reports accurate.';

  @override
  String get recurringAddTitle => 'Add Recurring Transaction';

  @override
  String get recurringEditTitle => 'Edit Recurring Transaction';

  @override
  String get recurringFreqDaily => 'Daily';

  @override
  String get recurringFreqWeekly => 'Weekly';

  @override
  String get recurringFreqMonthly => 'Monthly';

  @override
  String get recurringFromPrefix => 'From: ';

  @override
  String get recurringUntilPrefix => 'Until: ';

  @override
  String get recurringNoEndDate => 'No end date';

  @override
  String get recurringNone => 'None';

  @override
  String get recurringRepeatLabel => 'Repeat: ';

  @override
  String get recurringRepeatHint => 'Repeat';

  @override
  String get recurringCategoryLabel => 'Category: ';

  @override
  String get recurringSelectPlaceholder => 'Select';

  @override
  String get recurringAmountLabel => 'Amount: ';

  @override
  String get recurringStartDateLabel => 'Start Date: ';

  @override
  String get recurringEndDateLabel => 'End Date (Optional): ';

  @override
  String get recurringInactiveStatus => 'Inactive';

  @override
  String get recurringEmptyTitle => 'No Recurring Transactions';

  @override
  String get recurringEmptySubtitle =>
      'Add subscriptions, rent, salaries, or any regular repeating expenses and income.';

  @override
  String get recurringAddedToast => 'Recurring transaction added successfully';

  @override
  String get recurringUpdatedToast =>
      'Recurring transaction updated successfully';

  @override
  String get recurringCreateButton => 'Create Recurring';

  @override
  String get recurringLoadError =>
      'Failed to load recurring transactions, Please try again';

  @override
  String get recurringStatusUpdateError =>
      'Failed to update status, Please try again';

  @override
  String get recurringDeleteError =>
      'Failed to delete recurring transaction, Please try again';

  @override
  String get recurringInvalidAmountError => 'Please enter a valid amount';

  @override
  String get recurringSelectCategoryError => 'Please select a category';

  @override
  String get recurringEndBeforeStartError =>
      'End date cannot be before start date';

  @override
  String get recurringSaveError =>
      'Failed to save recurring transaction, Please try again';

  @override
  String get recurringUpdateError =>
      'Failed to update recurring transaction, Please try again';

  @override
  String get envTitle => 'Environments';

  @override
  String get envClosedTitle => 'Closed Environments';

  @override
  String get envNewTitle => 'New Environment';

  @override
  String get envEditTitle => 'Edit Environment';

  @override
  String get envEditTooltip => 'Edit Environment';

  @override
  String get envNotFound => 'Environment not found';

  @override
  String get envLoadError => 'Failed to load environments';

  @override
  String get envClosedLoadError => 'Failed to load closed environments';

  @override
  String get envCreateError => 'Failed to create environment';

  @override
  String get envCloseError => 'Failed to close environment';

  @override
  String get envDeleteError => 'Failed to delete environment';

  @override
  String get envUpdateError => 'Failed to update environment';

  @override
  String get envDetailsLoadError => 'Failed to load environment details';

  @override
  String get envAddExpenseError => 'Failed to add expense';

  @override
  String get envDeleteExpenseError => 'Failed to delete expense';

  @override
  String get envUpdateExpenseError => 'Failed to update expense';

  @override
  String get envAddFundsError => 'Failed to add funds';

  @override
  String get envActiveListHeader => 'Active Environments';

  @override
  String get envNoActiveCardDesc =>
      'All environments are closed. Tap \"+\" to create a new one, or tap the history icon in the app bar to view closed environments.';

  @override
  String get envTotalIsolatedBalance => 'Total Isolated Balance';

  @override
  String envActiveCountLabel(int count) {
    return '$count Active';
  }

  @override
  String get envEmptyTitle => 'No Environments Yet';

  @override
  String get envEmptySubtitle =>
      'Tap the + button below to create isolated spaces for specific spending like home shopping, vacations, or projects.';

  @override
  String get envNoClosedTitle => 'No Closed Environments';

  @override
  String get envNoClosedSubtitle =>
      'Environments you settle or close will appear here.';

  @override
  String get envSettleCloseHeader => 'Settle & Close';

  @override
  String get envSettleButton => 'Settle';

  @override
  String envSettleConfirmDesc(String name) {
    return 'Are you sure you want to complete \"$name\"? This marks the environment as finished.';
  }

  @override
  String envReturnRemainingTitle(String currency, String amount) {
    return 'Return remaining $currency $amount to Main Balance';
  }

  @override
  String get envReturnRemainingSubtitle =>
      'Records an Income transaction so funds return to your balance';

  @override
  String get envTopUpHeader => 'Add Funds to Environment';

  @override
  String get envDeductMainTitle => 'Deduct from Main Balance';

  @override
  String get envDeductMainTopUpSubtitle =>
      'Records as an expense in main transactions';

  @override
  String get envAddFundsButton => 'Add Funds';

  @override
  String envTopUpAmountLabel(String currency) {
    return 'Top-Up Amount ($currency)';
  }

  @override
  String get envAmountGreaterZeroError => 'Enter a valid amount greater than 0';

  @override
  String get envDeductedTitle => 'Deducted from Main Balance';

  @override
  String get envNotDeductedTitle => 'Not Deducted from Main Balance';

  @override
  String get envDeductedNoticeDesc =>
      'The initial funds for this environment were deducted from your main ledger balance.';

  @override
  String get envNotDeductedNoticeDesc =>
      'This environment was created without deducting initial funds from your main balance.';

  @override
  String get envDeductCreateOnDesc =>
      'Allocates this amount by recording a main transaction expense so it cannot be spent elsewhere.';

  @override
  String get envDeductCreateOffDesc =>
      'Initializes the environment directly without touching your main balance.';

  @override
  String get envNameLabel => 'Environment Name';

  @override
  String envMaxChars(int count) {
    return 'Max $count chars';
  }

  @override
  String get envNameHint => 'e.g. Home Shopping, Vacation';

  @override
  String get envEnterNameError => 'Please enter a name';

  @override
  String envMaxCharsError(int count) {
    return 'Name cannot exceed $count characters';
  }

  @override
  String get envDescLabel => 'Description (Optional)';

  @override
  String get envDescHint => 'e.g. Groceries and furniture budget';

  @override
  String envInitialAmountLabel(String currency) {
    return 'Initial Amount ($currency)';
  }

  @override
  String get envEnterInitialAmountError => 'Please enter an initial amount';

  @override
  String get envValidPositiveNumberError => 'Enter a valid positive number';

  @override
  String envCreatedToast(String name) {
    return 'Environment \"$name\" created successfully';
  }

  @override
  String envUpdatedToast(String name) {
    return 'Environment \"$name\" updated successfully';
  }

  @override
  String get envRemainingLabel => 'Remaining';

  @override
  String get envAllocatedLabel => 'Allocated';

  @override
  String get envSpentLabel => 'Spent';

  @override
  String get envFinalBalanceClosed => 'Final Balance (Closed)';

  @override
  String get envExpensesActivity => 'Expenses Activity';

  @override
  String envRecordsCount(int count) {
    return '$count records';
  }

  @override
  String get envNoExpensesRecorded => 'No expenses recorded yet';

  @override
  String get envSettleCloseAction => 'Settle / Close';

  @override
  String get envDeleteEnvironment => 'Delete Environment';

  @override
  String envDeleteConfirmDesc(String name) {
    return 'Are you sure you want to delete \"$name\"? This action is permanent and cannot be undone. Any related transactions in the main balance will be unlocked and can be managed or deleted directly.';
  }

  @override
  String get envFundsAddedToast => 'Funds added to environment';

  @override
  String envCompletedToast(String name) {
    return 'Environment \"$name\" completed';
  }

  @override
  String get envDeletedToast => 'Environment deleted';

  @override
  String get envAddExpenseTitle => 'Add Expense';

  @override
  String get envEditExpenseTitle => 'Edit Expense';

  @override
  String get envExceedsBalanceWarning =>
      'Note: Expense exceeds current environment balance.';

  @override
  String get envExpenseAddedToast => 'Expense added successfully';

  @override
  String get envExpenseUpdatedToast => 'Expense updated successfully';

  @override
  String secDigitsShort(int count) {
    return '$count-digit';
  }

  @override
  String get secSetUpPinTitle => 'Set Up PIN';

  @override
  String get secVerifyPinTitle => 'Verify PIN';

  @override
  String get secBiometricReason => 'Authenticate to access Money Flow';

  @override
  String get secIncorrectPinError => 'Incorrect PIN';

  @override
  String get secCurrentPinIncorrectError => 'Current PIN is incorrect';

  @override
  String get secPinsDoNotMatchError => 'PINs do not match. Try again.';

  @override
  String secCreatePinStepTitle(String lengthLabel) {
    return 'Create $lengthLabel PIN';
  }

  @override
  String get secConfirmYourPinTitle => 'Confirm Your PIN';

  @override
  String get secEnterCurrentPinTitle => 'Enter Current PIN';

  @override
  String secEnterNewPinTitle(String lengthLabel) {
    return 'Enter New $lengthLabel PIN';
  }

  @override
  String get secConfirmNewPinTitle => 'Confirm New PIN';

  @override
  String get secEnterYourPinTitle => 'Enter Your PIN';

  @override
  String secCreatePinStepSubtitle(String lengthLabel) {
    return 'Set a $lengthLabel PIN to secure your financial data';
  }

  @override
  String secConfirmPinStepSubtitle(String lengthLabel) {
    return 'Re-enter your $lengthLabel PIN to confirm';
  }

  @override
  String secEnterCurrentPinSubtitle(String lengthLabel) {
    return 'Enter your existing $lengthLabel PIN to continue';
  }

  @override
  String secEnterNewPinSubtitle(String lengthLabel) {
    return 'Choose a new $lengthLabel security PIN';
  }

  @override
  String secConfirmNewPinSubtitle(String lengthLabel) {
    return 'Re-enter your new $lengthLabel PIN to confirm';
  }

  @override
  String secVerifyPinSubtitle(String lengthLabel) {
    return 'Enter your $lengthLabel PIN to authorize this action';
  }

  @override
  String get dmCautionBadge => 'Caution';

  @override
  String get dmNoRestorableDataError =>
      'This backup file does not contain any restorable data.';

  @override
  String get dmSelectAtLeastOneRestoreType =>
      'Please select at least one item type to restore.';

  @override
  String get dmNoItemsForResetError => 'No items selected for reset.';

  @override
  String get dmNoDataForBackupError => 'No data selected for backup';

  @override
  String get dmInvalidBackupFileError =>
      'This file is not a valid Money Flow backup file.';

  @override
  String get dmInvalidJsonFileError => 'Selected file is not valid JSON.';

  @override
  String get dmInvalidBackupStructureError => 'Invalid backup structure.';

  @override
  String get dmSaveBackupDialogTitle => 'Save Backup File';

  @override
  String get commonDone => 'Done';

  @override
  String budgetHistoryOver(String amount) {
    return '$amount over';
  }

  @override
  String budgetHistoryLeft(String amount) {
    return '$amount left';
  }

  @override
  String widgetAddedToast(String category, String amount) {
    return 'Added $category $amount ✓';
  }

  @override
  String get widgetPinCategoriesToast =>
      'Pin categories in Money Flow Settings first.';

  @override
  String get widgetSelectAmountToast => 'Select an amount first.';

  @override
  String get widgetResetSelectionDesc => 'Reset selection';
}
