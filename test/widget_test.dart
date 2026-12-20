import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gym_management_system/app.dart';
import 'package:gym_management_system/core/utils/date_utils.dart';
import 'package:gym_management_system/core/utils/phone_utils.dart';
import 'package:gym_management_system/core/utils/validators.dart';
import 'package:gym_management_system/core/utils/whatsapp.dart';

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

  testWidgets('App boots to Login preview screen inside ProviderScope', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: GymApp()));
    await tester.pumpAndSettle();

    expect(find.text('Gym Manager'), findsOneWidget);
    expect(find.text('Preview as Admin'), findsOneWidget);

    await tester.tap(find.text('Preview as Admin'));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsAtLeastNWidgets(1));
    expect(find.text('Members'), findsOneWidget);
    expect(find.text('Fees'), findsOneWidget);
    expect(find.text('More'), findsOneWidget);
  });
}
