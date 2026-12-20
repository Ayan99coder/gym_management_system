import 'package:flutter/material.dart';

import '../../../core/widgets/empty_state.dart';

/// Sequential list of unpaid members for fast one-tap WhatsApp reminders (Phase 4).
class RemindUnpaidScreen extends StatelessWidget {
  const RemindUnpaidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Remind Unpaid')),
      body: const EmptyState(
        icon: Icons.chat_outlined,
        title: 'Sequential WhatsApp Reminders',
        subtitle:
            'Tap each unpaid member to open WhatsApp and mark them reminded '
            'in Phase 4.',
      ),
    );
  }
}
