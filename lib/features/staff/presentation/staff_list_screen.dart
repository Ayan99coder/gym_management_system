import 'package:flutter/material.dart';

/// Admin-only staff list screen (implemented in Phase 2).
class StaffListScreen extends StatelessWidget {
  const StaffListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staff Management')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Admin can create staff accounts, enable/disable access, and '
            'send password reset emails here in Phase 2.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
