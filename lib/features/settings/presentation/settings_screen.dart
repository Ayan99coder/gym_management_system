import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/confirm_dialog.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../auth/presentation/login_controller.dart';

/// Profile, password reset/change, logout, and Admin reminder template settings.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmSignOut(BuildContext context, WidgetRef ref) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Logout',
      message: 'Are you sure you want to sign out?',
      confirmLabel: 'Logout',
    );
    if (confirmed) {
      await ref.read(loginControllerProvider.notifier).signOut();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).asData?.value;
    final canEditSettings = ref.watch(canEditSettingsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Icon(
                  (user?.isAdmin ?? false)
                      ? Icons.admin_panel_settings
                      : Icons.badge_outlined,
                ),
              ),
              title: Text(user?.name ?? 'User'),
              subtitle: Text(user?.email ?? ''),
              trailing: Chip(label: Text(user?.role.label ?? 'Staff')),
            ),
          ),
          const SizedBox(height: 16),
          if (canEditSettings)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Admin Gym Settings',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Gym name and WhatsApp reminder template with live '
                      'preview (settings/app) will be wired in Phase 8.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (!canEditSettings)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Staff accounts can view profile details, change password, '
                  'and sign out. Gym settings are Admin-only.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => _confirmSignOut(context, ref),
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
