import 'package:flutter/material.dart';

/// Admin-only staff detail & actions screen (implemented in Phase 2).
class StaffDetailScreen extends StatelessWidget {
  const StaffDetailScreen({super.key, required this.uid});

  final String uid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staff Details')),
      body: Center(child: Text('Staff UID: $uid (Phase 2)')),
    );
  }
}
