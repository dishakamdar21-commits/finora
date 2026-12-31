import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_constants.dart';
import '../../widgets/app_drawer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _showBalance = true;

  Future<void> _downloadWindowsApp() async {
    final uri = Uri.parse(
      'https://github.com/dishakamdar21-commits/finora/releases/download/finora-windows-latest/Finora_Setup.exe',
    );

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        _showMessage('Unable to open Windows installer download.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Download link could not be opened.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const AppDrawer(selectedIndex: 3),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 3),
            Text(
              'Manage your Finora experience',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: double.infinity),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProfileCard(),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Preferences'),
                  const SizedBox(height: 10),
                  _buildPreferencesCard(),
                  const SizedBox(height: 22),
                  _buildSectionTitle('About Finora'),
                  const SizedBox(height: 10),
                  _buildAboutCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.emerald],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.15),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              color: Colors.white,
              size: 29,
            ),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Personal Finance Manager',
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(11),
            child: InkWell(
              onTap: () {
                _showComingSoon('Profile editing');
              },
              borderRadius: BorderRadius.circular(11),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                child: Text(
                  'Edit',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 5,
            ),
            value: _notificationsEnabled,
            activeThumbColor: AppColors.white,
            activeTrackColor: AppColors.emerald,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
              _showMessage(
                value ? 'Notifications enabled' : 'Notifications disabled',
              );
            },
            secondary: _settingIcon(
              Icons.notifications_none_rounded,
              AppColors.mint,
              AppColors.emerald,
            ),
            title: const Text(
              'Notifications',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: const Text(
              'Receive reminders about your finances',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
            ),
          ),
          const Divider(
            height: 1,
            indent: 72,
            endIndent: 17,
            color: AppColors.divider,
          ),
          SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 5,
            ),
            value: _showBalance,
            activeThumbColor: AppColors.white,
            activeTrackColor: AppColors.emerald,
            onChanged: (value) {
              setState(() {
                _showBalance = value;
              });
              _showMessage(
                value
                    ? 'Balance visibility enabled'
                    : 'Balance visibility disabled',
              );
            },
            secondary: _settingIcon(
              Icons.visibility_outlined,
              const Color(0xFFEAF4FC),
              AppColors.blue,
            ),
            title: const Text(
              'Show Balance',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: const Text(
              'Display your remaining balance on dashboard',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
            ),
          ),
          const Divider(
            height: 1,
            indent: 72,
            endIndent: 17,
            color: AppColors.divider,
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 5,
            ),
            leading: _settingIcon(
              Icons.currency_rupee_rounded,
              const Color(0xFFFFF4DE),
              AppColors.gold,
            ),
            title: const Text(
              'Currency',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: const Text(
              'Indian Rupee (₹)',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
            ),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textLight,
              size: 21,
            ),
            onTap: () {
              _showMessage(
                'Currency is set to ${AppConstants.currencySymbol} INR',
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 6,
            ),
            leading: _settingIcon(
              Icons.account_balance_wallet_outlined,
              AppColors.mint,
              AppColors.primary,
            ),
            title: Text(
              AppConstants.appName,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(
              AppConstants.appTagline,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
              ),
            ),
          ),
          const Divider(
            height: 1,
            indent: 72,
            endIndent: 17,
            color: AppColors.divider,
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 6,
            ),
            leading: _settingIcon(
              Icons.info_outline_rounded,
              const Color(0xFFF0EDFF),
              AppColors.purple,
            ),
            title: const Text(
              'App Version',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: const Text(
              'Version 1.0.0',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
            ),
          ),
          const Divider(
            height: 1,
            indent: 72,
            endIndent: 17,
            color: AppColors.divider,
          ),

          // Download Windows App
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 6,
            ),
            leading: _settingIcon(
              Icons.desktop_windows_rounded,
              AppColors.mint,
              AppColors.primary,
            ),
            title: const Text(
              'Download Windows App',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: const Text(
              'Install Finora on your Windows PC',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
            ),
            trailing: const Icon(
              Icons.download_rounded,
              color: AppColors.primary,
              size: 21,
            ),
            onTap: _downloadWindowsApp,
          ),
          const Divider(
            height: 1,
            indent: 72,
            endIndent: 17,
            color: AppColors.divider,
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 17,
              vertical: 6,
            ),
            leading: _settingIcon(
              Icons.help_outline_rounded,
              const Color(0xFFFFEEEE),
              AppColors.expense,
            ),
            title: const Text(
              'Help & Support',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: const Text(
              'Get help with using Finora',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 10),
            ),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textLight,
              size: 21,
            ),
            onTap: () {
              _showComingSoon('Help & Support');
            },
          ),
        ],
      ),
    );
  }

  Widget _settingIcon(IconData icon, Color background, Color iconColor) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showComingSoon(String feature) {
    _showMessage('$feature will be available soon.');
  }
}
