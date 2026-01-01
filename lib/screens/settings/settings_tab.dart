import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/business_provider.dart';
import '../../theme/app_theme.dart';
import '../onboarding/config_wizard_screen.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.watch<BusinessProvider>().config;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Business Configuration Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Business Configuration',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const ConfigWizardScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(context, Icons.public, 'Country', config.country ?? 'Not set'),
                  const SizedBox(height: 12),
                  _buildInfoRow(context, Icons.business, 'Industry', config.industry ?? 'Not set'),
                  const SizedBox(height: 12),
                  _buildInfoRow(context, Icons.groups, 'Company Size', config.companySize ?? 'Not set'),
                  const SizedBox(height: 12),
                  _buildInfoRow(context, Icons.trending_up, 'Business Stage', config.businessStage ?? 'Not set'),
                  const SizedBox(height: 12),
                  _buildInfoRow(context, Icons.psychology, 'Finance Role', config.financeRole ?? 'Not set'),
                  const SizedBox(height: 12),
                  _buildInfoRow(context, Icons.attach_money, 'Currency', config.currency ?? 'Not set'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // App Settings
          Text(
            'App Settings',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 16),

          _buildSettingsItem(
            context,
            Icons.notifications,
            'Notifications',
            'Manage alerts and reminders',
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications settings coming soon')),
              );
            },
          ),

          const SizedBox(height: 12),

          _buildSettingsItem(
            context,
            Icons.language,
            'Language',
            config.language ?? 'English',
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Language settings coming soon')),
              );
            },
          ),

          const SizedBox(height: 12),

          _buildSettingsItem(
            context,
            Icons.security,
            'Privacy & Security',
            'Data protection settings',
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Privacy settings coming soon')),
              );
            },
          ),

          const SizedBox(height: 24),

          // Data Management
          Text(
            'Data Management',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 16),

          _buildSettingsItem(
            context,
            Icons.download,
            'Export Data',
            'Download your financial data',
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export feature coming soon')),
              );
            },
          ),

          const SizedBox(height: 12),

          _buildSettingsItem(
            context,
            Icons.delete_forever,
            'Clear Chat History',
            'Remove all conversations',
            () {
              _showClearChatDialog(context);
            },
            color: AppTheme.accentOrange,
          ),

          const SizedBox(height: 12),

          _buildSettingsItem(
            context,
            Icons.restore,
            'Reset Configuration',
            'Start fresh with new setup',
            () {
              _showResetDialog(context);
            },
            color: AppTheme.accentRed,
          ),

          const SizedBox(height: 24),

          // About
          Text(
            'About',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.account_balance,
                      size: 40,
                      color: AppTheme.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Finance Advisor Pro',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Version 1.0.0',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Universal Virtual Finance Professional\nAI-powered financial advisory for businesses worldwide',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppTheme.textSecondary),
        const SizedBox(width: 12),
        Text(
          '$label: ',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    Color? color,
  }) {
    final itemColor = color ?? AppTheme.primaryBlue;
    
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: itemColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: itemColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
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

  void _showClearChatDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Chat History'),
        content: const Text('Are you sure you want to delete all conversations? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<BusinessProvider>().clearChatHistory();
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Chat history cleared')),
              );
            },
            child: const Text('Clear', style: TextStyle(color: AppTheme.accentRed)),
          ),
        ],
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Configuration'),
        content: const Text('This will clear all your business settings and chat history. You will need to configure your business again. Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await context.read<BusinessProvider>().resetConfig();
              if (!context.mounted) return;
              Navigator.of(context).pop();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => const ConfigWizardScreen(),
                ),
              );
            },
            child: const Text('Reset', style: TextStyle(color: AppTheme.accentRed)),
          ),
        ],
      ),
    );
  }
}
