import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_flow/features/security/data/models/pin_screen_mode.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/security/view_model/pin_input_controller.dart';
import 'package:money_flow/features/security/view_model/pin_screen_controller.dart';
import 'package:money_flow/features/security/views/app_lock_gate.dart';
import 'package:money_flow/features/security/views/lock_view.dart';
import 'package:money_flow/features/security/views/pin_view.dart';
import 'package:money_flow/features/security/views/security_settings_view.dart';

class _FakePinService extends PinService {
  _FakePinService([this._pin]);
  String? _pin;

  @override
  Future<void> setPin(String pin) async => _pin = pin;

  @override
  Future<bool> hasPin() async => _pin != null;

  @override
  Future<bool> verifyPin(String pin) async => _pin == pin;

  @override
  Future<void> clearPin() async => _pin = null;
}

class _FakeBiometricService extends BiometricService {
  bool isSupported = true;
  bool authSuccess = true;

  @override
  Future<bool> isDeviceSupported() async => isSupported;

  @override
  Future<bool> authenticate() async => authSuccess;
}

class _FakeAppLockSettingsService extends AppLockSettingsService {
  _FakeAppLockSettingsService({
    bool appLockEnabled = false,
    bool biometricEnabled = false,
    int pinLength = 6,
  }) : _lock = appLockEnabled,
       _bio = biometricEnabled {
    _pinLength = pinLength;
  }

  bool _lock;
  bool _bio;
  late int _pinLength;

  @override
  bool isAppLockEnabled() => _lock;

  @override
  Future<void> setAppLockEnabled(bool value) async => _lock = value;

  @override
  bool isBiometricEnabled() => _bio;

  @override
  Future<void> setBiometricEnabled(bool value) async => _bio = value;

  @override
  int getPinLength() => _pinLength;

  @override
  Future<void> setPinLength(int length) async => _pinLength = length;
}

void main() {
  group('AppLockCubit', () {
    test('starts unlocked when app lock is disabled', () {
      final cubit = AppLockCubit(
        pinService: _FakePinService(),
        biometricService: _FakeBiometricService(),
        settingsService: _FakeAppLockSettingsService(appLockEnabled: false),
      );

      expect(cubit.state, isA<AppLockUnlocked>());
      cubit.close();
    });

    test('starts locked and unlocks with valid PIN', () async {
      final cubit = AppLockCubit(
        pinService: _FakePinService('123456'),
        biometricService: _FakeBiometricService(),
        settingsService: _FakeAppLockSettingsService(appLockEnabled: true),
      );

      expect(cubit.state, isA<AppLockLocked>());

      final emitted = <AppLockState>[];
      final sub = cubit.stream.listen(emitted.add);

      await cubit.unlockWithPin('000000');
      await Future<void>.delayed(Duration.zero);
      expect(emitted.whereType<AppLockError>().single.message, 'Incorrect PIN');
      expect(cubit.state, isA<AppLockLocked>());

      await cubit.unlockWithPin('123456');
      expect(cubit.state, isA<AppLockUnlocked>());

      await sub.cancel();
      await cubit.close();
    });

    test('unlocks with biometrics when authentication succeeds', () async {
      final bio = _FakeBiometricService()..authSuccess = true;
      final cubit = AppLockCubit(
        pinService: _FakePinService('123456'),
        biometricService: bio,
        settingsService: _FakeAppLockSettingsService(
          appLockEnabled: true,
          biometricEnabled: true,
        ),
      );

      expect(cubit.isBiometricEnabled, isTrue);
      await cubit.unlockWithBiometrics();
      expect(cubit.state, isA<AppLockUnlocked>());
      await cubit.close();
    });
  });

  group('PinInputController & PinScreenController', () {
    testWidgets('PinInputController manages digits, backspace, clear, and submit', (
      tester,
    ) async {
      String? completedPin;
      final controller = PinInputController(
        vsync: tester,
        pinLength: 4,
        onPinCompleted: (pin) => completedPin = pin,
      );

      controller.onDigit('1');
      controller.onDigit('2');
      expect(controller.pin, '12');

      controller.onBackspace();
      expect(controller.pin, '1');

      controller.onClear();
      expect(controller.pin, isEmpty);

      for (final d in ['4', '5', '6', '7']) {
        controller.onDigit(d);
      }
      await tester.pump();

      expect(completedPin, '4567');
      controller.dispose();
    });

    testWidgets('PinInputController safely ignores post-dispose error completion', (
      tester,
    ) async {
      final controller = PinInputController(vsync: tester, pinLength: 4);
      controller.triggerError('Incorrect PIN');
      await tester.pump(const Duration(milliseconds: 200));
      controller.dispose();
      await tester.pump(const Duration(milliseconds: 600));
    });

    testWidgets('PinScreenController createPin confirms matching PIN', (
      tester,
    ) async {
      String? createdPin;
      final controller = PinScreenController(
        vsync: tester,
        mode: PinScreenMode.createPin,
        pinLength: 4,
        pinService: _FakePinService(),
        onSuccessCallback: (pin) => createdPin = pin,
      );

      expect(controller.currentStep, 0);
      for (final d in ['1', '2', '3', '4']) {
        controller.onDigit(d);
      }
      await tester.pump();
      expect(controller.currentStep, 1);

      for (final d in ['1', '2', '3', '4']) {
        controller.onDigit(d);
      }
      await tester.pump();
      expect(createdPin, '1234');
      controller.dispose();
    });

    testWidgets('PinScreenController createPin keeps step during mismatch error then resets', (
      tester,
    ) async {
      String? createdPin;
      final controller = PinScreenController(
        vsync: tester,
        mode: PinScreenMode.createPin,
        pinLength: 4,
        pinService: _FakePinService(),
        onSuccessCallback: (pin) => createdPin = pin,
      );

      for (final d in ['1', '2', '3', '4']) {
        controller.onDigit(d);
      }
      await tester.pump();
      expect(controller.currentStep, 1);

      for (final d in ['9', '9', '9', '9']) {
        controller.onDigit(d);
      }
      await tester.pump();

      expect(createdPin, isNull);
      expect(controller.errorMessage, 'PINs do not match. Try again.');
      expect(controller.currentStep, 1);

      await tester.pump(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 350));
      expect(controller.currentStep, 0);
      expect(controller.errorMessage, isEmpty);
      expect(controller.pin, isEmpty);
      controller.dispose();
    });

    testWidgets(
      'PinScreenController changePin switches from 6-digit verify to 4-digit new PIN',
      (tester) async {
        String? updatedPin;
        final controller = PinScreenController(
          vsync: tester,
          mode: PinScreenMode.changePin,
          pinLength: 6,
          targetPinLength: 4,
          pinService: _FakePinService('123456'),
          onSuccessCallback: (pin) => updatedPin = pin,
        );

        expect(controller.pinLength, 6);
        for (final d in ['1', '2', '3', '4', '5', '6']) {
          controller.onDigit(d);
        }
        await tester.pump();

        expect(controller.currentStep, 1);
        expect(controller.pinLength, 4);

        for (final d in ['2', '4', '6', '8']) {
          controller.onDigit(d);
        }
        await tester.pump();
        expect(controller.currentStep, 2);

        for (final d in ['2', '4', '6', '8']) {
          controller.onDigit(d);
        }
        await tester.pump();
        expect(updatedPin, '2468');
        controller.dispose();
      },
    );
  });

  group('Security views', () {
    testWidgets('LockView unlocks on valid 6-digit PIN tap', (tester) async {
      final cubit = AppLockCubit(
        pinService: _FakePinService('123456'),
        biometricService: _FakeBiometricService(),
        settingsService: _FakeAppLockSettingsService(
          appLockEnabled: true,
          biometricEnabled: false,
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider.value(
            value: cubit,
            child: const LockView(),
          ),
        ),
      );

      expect(find.text('Welcome Back'), findsOneWidget);
      expect(find.text('Clear'), findsOneWidget);

      for (final d in ['1', '2', '3', '4', '5', '6']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();

      expect(cubit.state, isA<AppLockUnlocked>());
      await cubit.close();
    });

    testWidgets('LockView unlocks on valid 4-digit PIN tap when configured', (
      tester,
    ) async {
      final cubit = AppLockCubit(
        pinService: _FakePinService('4321'),
        biometricService: _FakeBiometricService(),
        settingsService: _FakeAppLockSettingsService(
          appLockEnabled: true,
          biometricEnabled: false,
          pinLength: 4,
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider.value(
            value: cubit,
            child: const LockView(),
          ),
        ),
      );

      expect(
        find.text('Enter your 4-digit PIN to access Money Flow'),
        findsOneWidget,
      );

      for (final d in ['4', '3', '2', '1']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();

      expect(cubit.state, isA<AppLockUnlocked>());
      await cubit.close();
    });

    testWidgets('PinView verifies existing PIN and returns it', (tester) async {
      String? verified;
      await tester.pumpWidget(
        MaterialApp(
          home: PinView(
            mode: PinScreenMode.verifyPin,
            pinService: _FakePinService('654321'),
            onSuccess: (pin) => verified = pin,
          ),
        ),
      );

      expect(find.text('Verify PIN'), findsOneWidget);
      for (final d in ['6', '5', '4', '3', '2', '1']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();

      expect(verified, '654321');
    });

    testWidgets('SecuritySettingsView renders sections with injected services', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: SecuritySettingsView(
            pinService: _FakePinService('123456'),
            biometricService: _FakeBiometricService(),
            settingsService: _FakeAppLockSettingsService(
              appLockEnabled: true,
              biometricEnabled: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Authentication'), findsOneWidget);
      expect(find.text('PIN Management'), findsOneWidget);
      expect(find.text('PIN Length'), findsOneWidget);
      expect(find.text('4 Digits'), findsOneWidget);
      expect(find.text('6 Digits'), findsOneWidget);
      expect(find.text('App Lock'), findsOneWidget);
      expect(find.text('Fingerprint / Biometrics'), findsOneWidget);
      expect(find.text('Change PIN'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('End-to-End Local Security'),
        200,
      );
      expect(find.text('End-to-End Local Security'), findsOneWidget);
    });

    testWidgets('SecuritySettingsView switches PIN length to 4 digits when lock is off', (
      tester,
    ) async {
      final settings = _FakeAppLockSettingsService(
        appLockEnabled: false,
        pinLength: 6,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: SecuritySettingsView(
            pinService: _FakePinService(),
            biometricService: _FakeBiometricService(),
            settingsService: settings,
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('4 Digits'));
      await tester.pumpAndSettle();

      expect(settings.getPinLength(), 4);
      expect(
        find.text('Enable 4-digit PIN to secure the app'),
        findsOneWidget,
      );
    });

    testWidgets('AppLockGate provides AppLockCubit and unlocks child on valid PIN', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: AppLockGate(
            pinService: _FakePinService('123456'),
            biometricService: _FakeBiometricService(),
            settingsService: _FakeAppLockSettingsService(
              appLockEnabled: true,
              biometricEnabled: false,
            ),
            child: const Scaffold(body: Text('Protected Content')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LockView), findsOneWidget);
      expect(find.text('Protected Content'), findsNothing);

      for (final d in ['1', '2', '3', '4', '5', '6']) {
        await tester.tap(find.text(d));
      }
      await tester.pumpAndSettle();

      expect(find.text('Protected Content'), findsOneWidget);
      expect(find.byType(LockView), findsNothing);
    });

    testWidgets('AppLockGate renders child immediately when App Lock is disabled', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: AppLockGate(
            pinService: _FakePinService('123456'),
            biometricService: _FakeBiometricService(),
            settingsService: _FakeAppLockSettingsService(appLockEnabled: false),
            child: const Scaffold(body: Text('Protected Content')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Protected Content'), findsOneWidget);
      expect(find.byType(LockView), findsNothing);
    });
  });
}
