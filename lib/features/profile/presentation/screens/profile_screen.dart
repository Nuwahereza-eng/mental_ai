import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: Navigate to settings
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: const Text(
                        'JD',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'John Doe',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'john.doe@email.com',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatItem(context, '12', 'Sessions'),
                        _buildStatItem(context, '4', 'Doctors'),
                        _buildStatItem(context, '30', 'Days Active'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Quick Actions
            _buildSectionTitle(context, 'Quick Actions'),
            const SizedBox(height: 12),
            _buildActionCard(
              context,
              'Upgrade to Premium',
              'Get access to unlimited sessions and priority booking',
              Icons.star,
              Colors.amber,
              () => context.go(AppRoutes.subscription),
            ),
            const SizedBox(height: 24),

            // Account Section
            _buildSectionTitle(context, 'Account'),
            const SizedBox(height: 12),
            _buildMenuItem(
              context,
              'Edit Profile',
              Icons.person_outline,
              () {
                // TODO: Navigate to edit profile
              },
            ),
            _buildMenuItem(
              context,
              'My Appointments',
              Icons.calendar_today_outlined,
              () {
                // TODO: Navigate to appointments
              },
            ),
            _buildMenuItem(
              context,
              'Chat History',
              Icons.chat_outlined,
              () {
                // TODO: Navigate to chat history
              },
            ),
            _buildMenuItem(
              context,
              'Subscription',
              Icons.subscriptions_outlined,
              () => context.go(AppRoutes.subscription),
            ),
            const SizedBox(height: 24),

            // Settings Section
            _buildSectionTitle(context, 'Settings'),
            const SizedBox(height: 12),
            _buildMenuItem(
              context,
              'Language',
              Icons.language,
              () {
                _showLanguageDialog(context);
              },
            ),
            _buildMenuItem(
              context,
              'Notifications',
              Icons.notifications_outlined,
              () {
                // TODO: Navigate to notification settings
              },
            ),
            _buildMenuItem(
              context,
              'Privacy Policy',
              Icons.privacy_tip_outlined,
              () {
                // TODO: Navigate to privacy policy
              },
            ),
            _buildMenuItem(
              context,
              'Terms of Service',
              Icons.description_outlined,
              () {
                // TODO: Navigate to terms of service
              },
            ),
            const SizedBox(height: 24),

            // Support Section
            _buildSectionTitle(context, 'Support'),
            const SizedBox(height: 12),
            _buildMenuItem(
              context,
              'Help Center',
              Icons.help_outline,
              () {
                // TODO: Navigate to help center
              },
            ),
            _buildMenuItem(
              context,
              'Contact Us',
              Icons.contact_support_outlined,
              () {
                // TODO: Navigate to contact support
              },
            ),
            const SizedBox(height: 24),

            // Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  _showLogoutDialog(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Logout'),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color iconColor,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('English'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Change language to English
              },
            ),
            ListTile(
              title: const Text('Kiswahili'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Change language to Kiswahili
              },
            ),
            ListTile(
              title: const Text('Luganda'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Change language to Luganda
              },
            ),
            ListTile(
              title: const Text('Runyoro'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Change language to Runyoro
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement logout functionality
              context.go(AppRoutes.login);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}