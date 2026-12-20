import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_providers.dart';

/// Login screen (Phase 1 shell preview; Firebase Auth wiring added in Phase 2).
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final firebaseReady = ref.watch(isFirebaseConfiguredProvider);
    final supabaseReady = ref.watch(isSupabaseConfiguredProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.fitness_center_rounded,
                    size: 56,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Gym Manager',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Admin & Staff Portal',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Phase 1 Shell Preview',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Firebase Auth login will be connected in Phase 2. '
                            'Preview role-based navigation below:',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () => ref
                                .read(previewSessionProvider.notifier)
                                .enterAsAdmin(),
                            icon: const Icon(Icons.admin_panel_settings_outlined),
                            label: const Text('Preview as Admin'),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            onPressed: () => ref
                                .read(previewSessionProvider.notifier)
                                .enterAsStaff(),
                            icon: const Icon(Icons.badge_outlined),
                            label: const Text('Preview as Staff'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ConfigStatusCard(
                    firebaseReady: firebaseReady,
                    supabaseReady: supabaseReady,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ConfigStatusCard extends StatelessWidget {
  const _ConfigStatusCard({
    required this.firebaseReady,
    required this.supabaseReady,
  });

  final bool firebaseReady;
  final bool supabaseReady;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Backend Setup Status',
              style: theme.textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            _StatusRow(label: 'Firebase Options', ready: firebaseReady),
            const SizedBox(height: 4),
            _StatusRow(label: 'Supabase Storage Env', ready: supabaseReady),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.label, required this.ready});

  final String label;
  final bool ready;

  @override
  Widget build(BuildContext context) {
    final color = ready
        ? Theme.of(context).colorScheme.primary
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      children: [
        Icon(
          ready ? Icons.check_circle_outline : Icons.pending_outlined,
          size: 18,
          color: color,
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ${ready ? 'Configured' : 'Pending'}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
