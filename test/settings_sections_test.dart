import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/views/widgets/personalization_section.dart';
import 'package:money_flow/features/settings/views/widgets/preferences_section.dart';
import 'package:money_flow/features/settings/views/widgets/security_and_data_section.dart';
import 'package:money_flow/features/settings/views/widgets/settings_view_body.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';

void main() {
  late Directory tempDir;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp(
      'money_flow_settings_test_',
    );
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  testWidgets('SettingsViewBody groups settings into 3 sections', (
    tester,
  ) async {
    final themeCubit = ThemeCubit();
    addTearDown(themeCubit.close);

    await tester.pumpWidget(
      BlocProvider<ThemeCubit>.value(
        value: themeCubit,
        child: const MaterialApp(home: Scaffold(body: SettingsViewBody())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(PreferencesSection), findsOneWidget);
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('Default Currency'), findsOneWidget);
    expect(find.text('Manage Categories'), findsOneWidget);
    expect(find.text('Recurring Transactions'), findsOneWidget);
    expect(find.text('Auto Show Keyboard'), findsOneWidget);
    expect(find.text('Daily Reminders'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Quick Add Widget'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.byType(PersonalizationSection), findsOneWidget);
    expect(find.text('Personalization'), findsOneWidget);
    expect(find.text('Themes'), findsOneWidget);
    expect(find.text('Quick Categories'), findsOneWidget);
    expect(find.text('Quick Add Widget'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Reset Data'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.byType(SecurityAndDataSection), findsOneWidget);
    expect(find.text('Security & Data'), findsOneWidget);
    expect(find.text('Fingerprint / PIN'), findsOneWidget);
    expect(find.text('Backup Data'), findsOneWidget);
    expect(find.text('Restore Data'), findsOneWidget);
    expect(find.text('Reset Data'), findsOneWidget);
  });
}
