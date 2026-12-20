import 'package:flutter/material.dart';

/// Add/Edit member form screen (implemented in Phase 3).
class MemberFormScreen extends StatelessWidget {
  const MemberFormScreen({super.key, this.memberId});

  final String? memberId;

  @override
  Widget build(BuildContext context) {
    final isEdit = memberId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Member' : 'Add Member'),
      ),
      body: Center(
        child: Text(
          isEdit
              ? 'Edit member $memberId (Phase 3)'
              : 'New member form + photo capture (Phase 3)',
        ),
      ),
    );
  }
}
