import 'package:flutter/material.dart';

/// Task 4: Profile screen.
///
/// A [StatelessWidget] because nothing here changes in place; "Edit
/// Profile" and the menu items are illustrative taps (they show a
/// SnackBar) that a real app would turn into navigation to their own
/// screens.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showComingSoon(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label tapped')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Profile picture, name, and email.
          Row(
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  'https://picsum.photos/seed/profileuser/200/200',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ayesha Khan',
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ayesha.khan@example.com',
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => _showComingSoon(context, 'Edit Profile'),
                      icon: const Icon(Icons.edit, size: 16),
                      label: const Text('Edit Profile'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const Divider(),
          // Menu items.
          _ProfileMenuItem(
            icon: Icons.receipt_long_outlined,
            label: 'My Orders',
            onTap: () => _showComingSoon(context, 'My Orders'),
          ),
          _ProfileMenuItem(
            icon: Icons.location_on_outlined,
            label: 'Address',
            onTap: () => _showComingSoon(context, 'Address'),
          ),
          _ProfileMenuItem(
            icon: Icons.payment_outlined,
            label: 'Payment Methods',
            onTap: () => _showComingSoon(context, 'Payment Methods'),
          ),
          _ProfileMenuItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
            onTap: () => _showComingSoon(context, 'Settings'),
          ),
          const Divider(),
          _ProfileMenuItem(
            icon: Icons.logout,
            label: 'Logout',
            iconColor: Colors.redAccent,
            onTap: () => _showComingSoon(context, 'Logout'),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(label, style: TextStyle(color: iconColor)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
    );
  }
}
