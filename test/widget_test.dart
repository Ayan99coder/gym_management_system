import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gym_management_system/app.dart';
import 'package:gym_management_system/core/utils/date_utils.dart';
import 'package:gym_management_system/core/utils/phone_utils.dart';
import 'package:gym_management_system/core/utils/validators.dart';
import 'package:gym_management_system/core/utils/whatsapp.dart';
import 'package:gym_management_system/features/auth/domain/app_user.dart';
import 'package:gym_management_system/features/auth/domain/user_role.dart';
import 'package:gym_management_system/features/auth/presentation/auth_providers.dart';

void main() {
  group('Core utilities', () {
    test('AppDateUtils navigates and formats months & currency', () {
      expect(AppDateUtils.formatMonthLabel('2026-12'), 'December 2026');
      expect(AppDateUtils.nextMonth('2026-12'), '2027-01');
      expect(AppDateUtils.previousMonth('2026-01'), '2025-12');
      expect(AppDateUtils.formatCurrency(1500), 'Rs 1,500');
      expect(
        AppDateUtils.isOnOrAfterJoinMonth('2026-12', DateTime(2026, 12, 20)),
        isTrue,
      );
      expect(
        AppDateUtils.isOnOrAfterJoinMonth('2026-11', DateTime(2026, 12, 1)),
        isFalse,
      );
    });

    test('PhoneUtils and WhatsAppHelper render template & build wa.me links', () {
      expect(
        PhoneUtils.normalizeForWhatsApp('0300-1234567', defaultCountryCode: '92'),
        '923001234567',
      );
      final message = WhatsAppHelper.renderMessage(
        template: WhatsAppHelper.defaultReminderTemplate,
        memberName: 'Ahmed',
        monthKey: '2026-12',
        fee: 1500,
        gymName: 'Iron Gym',
      );
      expect(
        message,
        'Assalam o Alaikum Ahmed, aap ki December 2026 ki Iron Gym ki fee '
        'Rs 1,500 pending hai. Meharbani karke jald ada kar dein. Shukriya.',
      );
      final uri = WhatsAppHelper.buildUri(
        phone: '03001234567',
        message: message,
      );
      expect(uri?.host, 'wa.me');
      expect(uri?.path, '/923001234567');
    });

    test('Validators enforce required fields, email, phone, and amounts', () {
      expect(Validators.email('bad-email'), isNotNull);
      expect(Validators.email('admin@gym.com'), isNull);
      expect(Validators.positiveInt('0'), isNotNull);
      expect(Validators.positiveInt('2500'), isNull);
      expect(Validators.phone('123'), isNotNull);
      expect(Validators.phone('03001234567'), isNull);
    });
  });

  group('Role permission providers', () {
    test('Admin has full permissions and Staff is restricted', () async {
      final adminContainer = ProviderContainer(
        overrides: [
          currentUserProvider.overrideWith(
            (ref) => Stream.value(
              AppUser(
                uid: 'u1',
                name: 'Owner',
                email: 'owner@gym.com',
                role: UserRole.admin,
                isActive: true,
                createdAt: DateTime(2026),
              ),
            ),
          ),
        ],
      );
      addTearDown(adminContainer.dispose);

      await adminContainer.read(currentUserProvider.future);
      expect(adminContainer.read(isAdminProvider), isTrue);
      expect(adminContainer.read(canDeleteProvider), isTrue);
      expect(adminContainer.read(canManageStaffProvider), isTrue);
      expect(adminContainer.read(canEditSettingsProvider), isTrue);

      final staffContainer = ProviderContainer(
        overrides: [
          currentUserProvider.overrideWith(
            (ref) => Stream.value(
              AppUser(
                uid: 'u2',
                name: 'Desk Staff',
                email: 'staff@gym.com',
                role: UserRole.staff,
                isActive: true,
                createdAt: DateTime(2026),
              ),
            ),
          ),
        ],
      );
      addTearDown(staffContainer.dispose);

      await staffContainer.read(currentUserProvider.future);
      expect(staffContainer.read(isAdminProvider), isFalse);
      expect(staffContainer.read(canDeleteProvider), isFalse);
      expect(staffContainer.read(canManageStaffProvider), isFalse);
      expect(staffContainer.read(canEditSettingsProvider), isFalse);
    });
  });

  testWidgets('Signed-out user routes to LoginScreen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith((ref) => Stream.value(null)),
          currentUserProvider.overrideWith((ref) => Stream.value(null)),
        ],
        child: const GymApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Gym Manager'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
