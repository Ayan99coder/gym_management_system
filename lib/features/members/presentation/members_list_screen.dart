import 'package:flutter/material.dart';

import '../../../core/router/app_router.dart';

/// Members directory screen (implemented in Phase 3).
class MembersListScreen extends StatelessWidget {
  const MembersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Members')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.groups_outlined, size: 52),
              const SizedBox(height: 12),
              Text(
                'Members Directory',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Text(
                'Member profiles, machine/trainer flags, and paper form photos '
                'will be implemented in Phase 3.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () =>
                    const MemberDetailRoute(memberId: 'sample-1').go(context),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Test Member Detail Route'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => const AddMemberRoute().go(context),
        icon: const Icon(Icons.person_add_outlined),
        label: const Text('Add Member'),
      ),
    );
  }
}
