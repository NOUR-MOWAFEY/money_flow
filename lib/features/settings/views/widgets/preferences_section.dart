import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_currencies.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_divider.dart';
import 'package:money_flow/features/categories/views/manage_categories_view.dart';
import 'package:money_flow/features/settings/views/currency_view.dart';
import 'package:money_flow/features/settings/views/recurring_transactions_view.dart';
import 'package:money_flow/features/settings/views/widgets/auto_keyboard_preference_item.dart';
import 'package:money_flow/features/settings/views/widgets/reminder_preference_item.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section_item.dart';

class PreferencesSection extends StatefulWidget {
  const PreferencesSection({super.key});

  @override
  State<PreferencesSection> createState() => _PreferencesSectionState();
}

class _PreferencesSectionState extends State<PreferencesSection> {
  late final Stream<BoxEvent> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = HiveService.watchUserModel();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SettingsSection(
      title: l10n.settingsPreferences,

      child: Column(
        children: [
          StreamBuilder<BoxEvent>(
            stream: _userStream,
            builder: (context, _) {
              final currencyCode =
                  HiveService.getUserModel()?.defaultCurrency ?? 'EGP';
              final currency = AppCurrencies.findByCode(currencyCode);
              return SettingsSectionItem(
                icon: FontAwesomeIcons.moneyBills,
                title: l10n.settingsDefaultCurrency,
                subtitle:
                    '${currency.localizedSymbol(l10n)} · ${currency.localizedName(l10n)}',
                onTap: () => Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute(builder: (context) => const CurrencyView()),
                ),
              );
            },
          ),

          const CustomDivider(),

          SettingsSectionItem(
            icon: FontAwesomeIcons.shapes,
            title: l10n.settingsManageCategories,
            subtitle: l10n.settingsManageCategoriesSubtitle,
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(
                builder: (context) => const ManageCategoriesView(),
              ),
            ),
          ),

          const CustomDivider(),

          SettingsSectionItem(
            icon: FontAwesomeIcons.rotate,
            title: l10n.settingsRecurringTransactions,
            subtitle: l10n.settingsRecurringTransactionsSubtitle,
            onTap: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(
                builder: (context) => const RecurringTransactionsView(),
              ),
            ),
          ),

          const CustomDivider(),

          const AutoKeyboardPreferenceItem(),

          const CustomDivider(),

          const ReminderPreferenceItem(),
        ],
      ),
    );
  }
}
