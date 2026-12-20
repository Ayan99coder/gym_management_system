import 'package:flutter/material.dart';

import '../../../core/router/app_router.dart';

/// Member detail screen (implemented in Phase 3).
class MemberDetailScreen extends StatelessWidget {
  const MemberDetailScreen({super.key, required this.memberId});

  final String memberId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Member Details'),
        actions: [
          IconButton(
            tooltip: 'Edit Member',
            onPressed: () => EditMemberRoute(memberId: memberId).go(context),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: Center(
        child: Text('Member ID: $memberId (Phase 3)'),
      ),
    );
  }
}
