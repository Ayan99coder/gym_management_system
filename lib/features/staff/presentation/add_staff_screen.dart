import 'package:flutter/material.dart';

/// Admin-only screen to create a new staff account (implemented in Phase 2).
class AddStaffScreen extends StatelessWidget {
  const AddStaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Staff')),
      body: const Center(child: Text('Add Staff form (Phase 2)')),
    );
  }
}
