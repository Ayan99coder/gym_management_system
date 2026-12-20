import 'package:flutter/material.dart';

import '../../../core/widgets/empty_state.dart';

/// Monthly fee register & WhatsApp reminder list (implemented in Phase 4).
class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Fees')),
      body: const EmptyState(
        icon: Icons.payments_outlined,
        title: 'Fee Tracking Register',
        subtitle:
            'Mark fees paid, filter paid/unpaid members, and send one-tap '
            'WhatsApp reminders in Phase 4.',
      ),
    );
  }
}
