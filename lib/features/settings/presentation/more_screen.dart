import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/router/app_router.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../auth/presentation/login_controller.dart';

/// "More" tab housing Staff Management (Admin only), Settings, and Logout.
class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  Future<void> _confirmSignOut(BuildContext context, WidgetRef ref) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Logout',
      message: 'Are you sure you want to sign out of Gym Manager?',
      confirmLabel: 'Logout',
    );
    if (confirmed) {
      await ref.read(loginControllerProvider.notifier).signOut();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider).asData?.value;
    final canManageStaff = ref.watch(canManageStaffProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('More')),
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
          Card(
            child: Column(
              children: [
                if (canManageStaff) ...[
                  ListTile(
                    leading: const Icon(Icons.manage_accounts_outlined),
                    title: const Text('Staff Management'),
                    subtitle: const Text(
                      'Create, enable/disable, reset passwords',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => const StaffRoute().go(context),
                  ),
                  const Divider(height: 1),
                ],
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Settings'),
                  subtitle: Text(
                    canManageStaff
                        ? 'Profile, password, gym name & reminder template'
                        : 'Profile & change password',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => const SettingsRoute().go(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.logout,
                    color: theme.colorScheme.error,
                  ),
                  title: Text(
                    'Logout',
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  onTap: () => _confirmSignOut(context, ref),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
