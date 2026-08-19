import 'package:flutter/material.dart';

import '../services/app_preferences.dart';
import '../services/biometric_service.dart';
import '../services/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  final ValueChanged<bool>? onThemeChanged;

  const SettingsScreen({
    super.key,
    this.onThemeChanged,
  });

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  bool notifications = true;
  bool biometric = false;
  bool darkMode = false;

  String language = 'English';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final savedNotifications =
        await AppPreferences.getNotifications();

    final savedBiometric =
        await AppPreferences.getBiometricLogin();

    final savedDarkMode =
        await AppPreferences.getDarkMode();

    if (!mounted) return;

    setState(() {
      notifications = savedNotifications;
      biometric = savedBiometric;
      darkMode = savedDarkMode;
    });
  }

  Future<void> _toggleNotifications(
    bool value,
  ) async {
    setState(() {
      notifications = value;
    });

    await AppPreferences.setNotifications(
      value,
    );

    if (value) {
      await NotificationService.showNotification(
        title: 'Notifications Enabled',
        body:
            'You will now receive app notifications.',
      );
    }
  }

  Future<void> _toggleBiometric(
    bool value,
  ) async {
    if (value) {
      final available =
          await BiometricService.isAvailable();

      if (!available) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Biometric authentication is not available on this device.',
            ),
          ),
        );

        return;
      }

      final authenticated =
          await BiometricService.authenticate();

      if (!authenticated) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Biometric verification failed.',
            ),
          ),
        );

        return;
      }
    }

    setState(() {
      biometric = value;
    });

    await AppPreferences.setBiometricLogin(
      value,
    );
  }

  Future<void> _toggleDarkMode(
    bool value,
  ) async {
    setState(() {
      darkMode = value;
    });

    await AppPreferences.setDarkMode(
      value,
    );

    widget.onThemeChanged?.call(
      value,
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    final textColor = isDark
        ? Colors.white
        : const Color(0xff171725);

    final secondaryColor = isDark
        ? Colors.white54
        : Colors.grey;

    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor:
            Theme.of(context).scaffoldBackgroundColor,

        elevation: 0,

        centerTitle: false,

        title: Text(
          'Settings',

          style: TextStyle(
            color: textColor,
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(),

          padding:
              const EdgeInsets.fromLTRB(
            20,
            5,
            20,
            30,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Text(
                'Manage your app preferences',

                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 25),

              _sectionTitle(
                'General',
                textColor,
              ),

              const SizedBox(height: 10),

              _settingsTile(
                icon:
                    Icons.notifications_none_rounded,

                title:
                    'Notifications',

                subtitle:
                    'Receive app notifications',

                trailing: Switch(
                  value: notifications,

                  activeColor:
                      const Color(0xff4F46E5),

                  onChanged:
                      _toggleNotifications,
                ),
              ),

              _settingsTile(
                icon:
                    Icons.fingerprint_rounded,

                title:
                    'Biometric Login',

                subtitle:
                    'Use fingerprint or face unlock',

                trailing: Switch(
                  value: biometric,

                  activeColor:
                      const Color(0xff4F46E5),

                  onChanged:
                      _toggleBiometric,
                ),
              ),

              const SizedBox(height: 25),

              _sectionTitle(
                'Appearance',
                textColor,
              ),

              const SizedBox(height: 10),

              _settingsTile(
                icon:
                    Icons.dark_mode_outlined,

                title:
                    'Dark Mode',

                subtitle:
                    darkMode
                        ? 'Dark appearance enabled'
                        : 'Light appearance enabled',

                trailing: Switch(
                  value: darkMode,

                  activeColor:
                      const Color(0xff4F46E5),

                  onChanged:
                      _toggleDarkMode,
                ),
              ),

              _settingsTile(
                icon:
                    Icons.language_rounded,

                title:
                    'Language',

                subtitle:
                    language,

                trailing:
                    const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey,
                ),

                onTap:
                    _showLanguageDialog,
              ),

              const SizedBox(height: 25),

              _sectionTitle(
                'Support',
                textColor,
              ),

              const SizedBox(height: 10),

              _settingsTile(
                icon:
                    Icons.help_outline_rounded,

                title:
                    'Help & Support',

                subtitle:
                    'Get help with the application',

                trailing:
                    const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey,
                ),

                onTap:
                    _showHelpDialog,
              ),

              _settingsTile(
                icon:
                    Icons.info_outline_rounded,

                title:
                    'About App',

                subtitle:
                    'Version 1.0.0',

                trailing:
                    const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey,
                ),

                onTap:
                    _showAboutDialog,
              ),

              const SizedBox(height: 30),

              Center(
                child: Text(
                  'Professional Auth UI • 2026',

                  style: TextStyle(
                    color:
                        isDark
                            ? Colors.white38
                            : Colors.grey.shade500,

                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(
    String title,
    Color color,
  ) {
    return Text(
      title,

      style: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 10,
      ),

      decoration:
          BoxDecoration(
        color:
            isDark
                ? const Color(0xff191B27)
                : Colors.white,

        borderRadius:
            BorderRadius.circular(18),

        border:
            Border.all(
          color:
              isDark
                  ? const Color(0xff2C2E3B)
                  : const Color(0xffEEEEF4),
        ),
      ),

      child: ListTile(
        onTap: onTap,

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),

        leading: Container(
          height: 44,
          width: 44,

          decoration:
              BoxDecoration(
            color:
                const Color(0xff4F46E5)
                    .withOpacity(.09),

            borderRadius:
                BorderRadius.circular(13),
          ),

          child: const Icon(
            Icons.settings,
            color:
                Color(0xff4F46E5),
          ),
        ),

        title: Text(
          title,

          style: TextStyle(
            fontSize: 15,
            fontWeight:
                FontWeight.w600,
            color:
                isDark
                    ? Colors.white
                    : const Color(0xff171725),
          ),
        ),

        subtitle: Text(
          subtitle,

          maxLines: 1,
          overflow:
              TextOverflow.ellipsis,

          style: TextStyle(
            fontSize: 12,
            color:
                isDark
                    ? Colors.white54
                    : Colors.grey,
          ),
        ),

        trailing: trailing,
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title:
              const Text(
            'Select Language',
          ),

          content:
              Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              ListTile(
                leading:
                    const Text('🇬🇧'),

                title:
                    const Text('English'),

                onTap: () {
                  setState(() {
                    language =
                        'English';
                  });

                  Navigator.pop(
                    context,
                  );
                },
              ),

              ListTile(
                leading:
                    const Text('🇮🇳'),

                title:
                    const Text('Hindi'),

                onTap: () {
                  setState(() {
                    language =
                        'Hindi';
                  });

                  Navigator.pop(
                    context,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title:
              const Text(
            'Help & Support',
          ),

          content:
              const Text(
            'For help with your account, login, verification or security settings, please contact support.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },
              child:
                  const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          title:
              const Text(
            'About App',
          ),

          content:
              const Text(
            'Professional Auth UI\n\n'
            'Version 1.0.0\n'
            '© 2026 Professional Auth UI',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },
              child:
                  const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}