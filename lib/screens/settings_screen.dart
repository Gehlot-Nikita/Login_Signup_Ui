import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  bool notifications = true;
  bool biometric = false;
  bool darkMode = false;

  String selectedLanguage = 'English';

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF6F7FB),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF6F7FB),

        elevation: 0,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_rounded,
            color:
                Color(0xff171725),
          ),
        ),

        title: const Text(
          'Settings',

          style: TextStyle(
            color:
                Color(0xff171725),
            fontSize: 27,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        centerTitle: false,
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
              const Text(
                'Manage your app preferences',

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              // ==================================================
              // GENERAL
              // ==================================================

              _sectionTitle(
                'General',
              ),

              const SizedBox(
                height: 10,
              ),

              _settingsTile(
                icon:
                    Icons.notifications_none_rounded,

                title:
                    'Notifications',

                subtitle:
                    notifications
                        ? 'Notifications are enabled'
                        : 'Notifications are disabled',

                trailing:
                    Switch.adaptive(
                  value:
                      notifications,

                  activeColor:
                      const Color(
                    0xff4F46E5,
                  ),

                  onChanged:
                      (value) {
                    setState(() {
                      notifications =
                          value;
                    });

                    _showMessage(
                      value
                          ? 'Notifications enabled'
                          : 'Notifications disabled',
                    );
                  },
                ),
              ),

              _settingsTile(
                icon:
                    Icons.fingerprint_rounded,

                title:
                    'Biometric Login',

                subtitle:
                    biometric
                        ? 'Biometric login enabled'
                        : 'Biometric login disabled',

                trailing:
                    Switch.adaptive(
                  value:
                      biometric,

                  activeColor:
                      const Color(
                    0xff4F46E5,
                  ),

                  onChanged:
                      (value) {
                    setState(() {
                      biometric =
                          value;
                    });

                    _showMessage(
                      value
                          ? 'Biometric login enabled'
                          : 'Biometric login disabled',
                    );
                  },
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              // ==================================================
              // APPEARANCE
              // ==================================================

              _sectionTitle(
                'Appearance',
              ),

              const SizedBox(
                height: 10,
              ),

              _settingsTile(
                icon:
                    Icons.dark_mode_outlined,

                title:
                    'Dark Mode',

                subtitle:
                    darkMode
                        ? 'Dark mode selected'
                        : 'Light mode selected',

                trailing:
                    Switch.adaptive(
                  value:
                      darkMode,

                  activeColor:
                      const Color(
                    0xff4F46E5,
                  ),

                  onChanged:
                      (value) {
                    setState(() {
                      darkMode =
                          value;
                    });

                    _showMessage(
                      value
                          ? 'Dark mode selected'
                          : 'Light mode selected',
                    );
                  },
                ),
              ),

              _settingsTile(
                icon:
                    Icons.language_rounded,

                title:
                    'Language',

                subtitle:
                    selectedLanguage,

                trailing:
                    const Icon(
                  Icons
                      .arrow_forward_ios_rounded,

                  size: 16,

                  color:
                      Colors.grey,
                ),

                onTap:
                    _showLanguageDialog,
              ),

              const SizedBox(
                height: 25,
              ),

              // ==================================================
              // SECURITY
              // ==================================================

              _sectionTitle(
                'Security',
              ),

              const SizedBox(
                height: 10,
              ),

              _settingsTile(
                icon:
                    Icons.lock_outline_rounded,

                title:
                    'App Lock',

                subtitle:
                    biometric
                        ? 'Protected with biometric login'
                        : 'Enable biometric login first',

                trailing:
                    const Icon(
                  Icons
                      .arrow_forward_ios_rounded,

                  size: 16,

                  color:
                      Colors.grey,
                ),

                onTap:
                    _showSecurityDialog,
              ),

              _settingsTile(
                icon:
                    Icons.privacy_tip_outlined,

                title:
                    'Privacy',

                subtitle:
                    'Manage your privacy preferences',

                trailing:
                    const Icon(
                  Icons
                      .arrow_forward_ios_rounded,

                  size: 16,

                  color:
                      Colors.grey,
                ),

                onTap:
                    _showPrivacyDialog,
              ),

              const SizedBox(
                height: 25,
              ),

              // ==================================================
              // SUPPORT
              // ==================================================

              _sectionTitle(
                'Support',
              ),

              const SizedBox(
                height: 10,
              ),

              _settingsTile(
                icon:
                    Icons.help_outline_rounded,

                title:
                    'Help & Support',

                subtitle:
                    'Get help with the application',

                trailing:
                    const Icon(
                  Icons
                      .arrow_forward_ios_rounded,

                  size: 16,

                  color:
                      Colors.grey,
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
                  Icons
                      .arrow_forward_ios_rounded,

                  size: 16,

                  color:
                      Colors.grey,
                ),

                onTap:
                    _showAboutDialog,
              ),

              const SizedBox(
                height: 30,
              ),

              // ==================================================
              // APP VERSION
              // ==================================================

              Center(
                child: Column(
                  children: [
                    Text(
                      'Professional Auth UI',

                      style:
                          TextStyle(
                        color:
                            Colors.grey.shade600,

                        fontSize: 13,

                        fontWeight:
                            FontWeight.w500,
                      ),
                    ),

                    const SizedBox(
                      height: 4,
                    ),

                    Text(
                      'Version 1.0.0 • 2026',

                      style:
                          TextStyle(
                        color:
                            Colors.grey.shade400,

                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _sectionTitle(
    String title,
  ) {
    return Text(
      title,

      style:
          const TextStyle(
        fontSize: 19,
        fontWeight:
            FontWeight.bold,
        color:
            Color(0xff171725),
      ),
    );
  }

  // ============================================================
  // SETTINGS TILE
  // ============================================================

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 10,
      ),

      decoration:
          BoxDecoration(
        color:
            Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border: Border.all(
          color:
              const Color(
            0xffEEEEF4,
          ),
        ),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
              .02,
            ),

            blurRadius: 8,

            offset:
                const Offset(0, 3),
          ),
        ],
      ),

      child: Material(
        color:
            Colors.transparent,

        child: InkWell(
          onTap:
              onTap,

          borderRadius:
              BorderRadius.circular(
            18,
          ),

          child: Padding(
            padding:
                const EdgeInsets
                    .symmetric(
              horizontal: 16,
              vertical: 10,
            ),

            child: Row(
              children: [
                // ==================================================
                // ICON
                // ==================================================

                Container(
                  height: 44,
                  width: 44,

                  decoration:
                      BoxDecoration(
                    color:
                        const Color(
                      0xff4F46E5,
                    ).withOpacity(.09),

                    borderRadius:
                        BorderRadius.circular(
                      13,
                    ),
                  ),

                  child: Icon(
                    icon,

                    color:
                        const Color(
                      0xff4F46E5,
                    ),

                    size: 22,
                  ),
                ),

                const SizedBox(
                  width: 14,
                ),

                // ==================================================
                // TEXT
                // ==================================================

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [
                      Text(
                        title,

                        maxLines: 1,

                        overflow:
                            TextOverflow
                                .ellipsis,

                        style:
                            const TextStyle(
                          fontSize: 15,

                          fontWeight:
                              FontWeight
                                  .w600,

                          color:
                              Color(
                            0xff171725,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 4,
                      ),

                      Text(
                        subtitle,

                        maxLines: 1,

                        overflow:
                            TextOverflow
                                .ellipsis,

                        style:
                            const TextStyle(
                          fontSize: 12,

                          color:
                              Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  width: 8,
                ),

                // ==================================================
                // TRAILING
                // ==================================================

                trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // LANGUAGE DIALOG
  // ============================================================

  void _showLanguageDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor:
              Colors.white,

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              22,
            ),
          ),

          title: const Text(
            'Select Language',

            style: TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              _languageOption(
                flag: '🇬🇧',
                language: 'English',
              ),

              _languageOption(
                flag: '🇮🇳',
                language: 'Hindi',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _languageOption({
    required String flag,
    required String language,
  }) {
    final selected =
        selectedLanguage ==
            language;

    return ListTile(
      contentPadding:
          EdgeInsets.zero,

      leading: Text(
        flag,
        style:
            const TextStyle(
          fontSize: 24,
        ),
      ),

      title: Text(
        language,

        style:
            const TextStyle(
          fontSize: 15,
          fontWeight:
              FontWeight.w500,
        ),
      ),

      trailing:
          selected
              ? const Icon(
                  Icons
                      .check_circle_rounded,

                  color:
                      Color(0xff4F46E5),
                )
              : null,

      onTap: () {
        setState(() {
          selectedLanguage =
              language;
        });

        Navigator.pop(
          context,
        );

        _showMessage(
          '$language selected',
        );
      },
    );
  }

  // ============================================================
  // SECURITY DIALOG
  // ============================================================

  void _showSecurityDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              22,
            ),
          ),

          title: Row(
            children: [
              Container(
                height: 42,
                width: 42,

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xff059669,
                  ).withOpacity(.10),

                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),

                child: const Icon(
                  Icons
                      .security_rounded,

                  color:
                      Color(0xff059669),
                ),
              ),

              const SizedBox(
                width: 12,
              ),

              const Expanded(
                child: Text(
                  'Security',
                  style:
                      TextStyle(
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          content: Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              _securityRow(
                icon:
                    Icons.email_outlined,

                title:
                    'Email Authentication',

                status:
                    'Enabled',
              ),

              const SizedBox(
                height: 10,
              ),

              _securityRow(
                icon:
                    Icons.fingerprint_rounded,

                title:
                    'Biometric Login',

                status:
                    biometric
                        ? 'Enabled'
                        : 'Disabled',
              ),

              const SizedBox(
                height: 15,
              ),

              Text(
                biometric
                    ? 'Your account has biometric protection enabled.'
                    : 'Enable Biometric Login from Settings to add another layer of protection.',

                textAlign:
                    TextAlign.center,

                style:
                    const TextStyle(
                  color:
                      Colors.grey,

                  fontSize: 12,

                  height: 1.4,
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },

              child:
                  const Text('DONE'),
            ),
          ],
        );
      },
    );
  }

  Widget _securityRow({
    required IconData icon,
    required String title,
    required String status,
  }) {
    return Container(
      padding:
          const EdgeInsets.all(
        12,
      ),

      decoration:
          BoxDecoration(
        color:
            const Color(
          0xffF7F7FA,
        ),

        borderRadius:
            BorderRadius.circular(
          14,
        ),
      ),

      child: Row(
        children: [
          Icon(
            icon,

            color:
                const Color(
              0xff4F46E5,
            ),

            size: 20,
          ),

          const SizedBox(
            width: 10,
          ),

          Expanded(
            child: Text(
              title,

              style:
                  const TextStyle(
                fontSize: 13,

                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),

          Text(
            status,

            style:
                const TextStyle(
              color:
                  Color(0xff059669),

              fontSize: 11,

              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PRIVACY DIALOG
  // ============================================================

  void _showPrivacyDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              22,
            ),
          ),

          title: const Text(
            'Privacy',
            style: TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          content: const Text(
            'Your authentication information is handled through Firebase Authentication. Keep your password private and do not share your login credentials with anyone.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.grey,
            ),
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

  // ============================================================
  // HELP DIALOG
  // ============================================================

  void _showHelpDialog() {
    showModalBottomSheet(
      context: context,

      backgroundColor:
          Colors.transparent,

      builder: (context) {
        return Container(
          padding:
              const EdgeInsets.fromLTRB(
            20,
            15,
            20,
            30,
          ),

          decoration:
              const BoxDecoration(
            color:
                Colors.white,

            borderRadius:
                BorderRadius.vertical(
              top: Radius.circular(
                28,
              ),
            ),
          ),

          child: Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              Container(
                height: 5,
                width: 45,

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xffDDDEE7,
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    10,
                  ),
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              Container(
                height: 65,
                width: 65,

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xff4F46E5,
                  ).withOpacity(.10),

                  shape:
                      BoxShape.circle,
                ),

                child: const Icon(
                  Icons
                      .support_agent_rounded,

                  color:
                      Color(0xff4F46E5),

                  size: 34,
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              const Text(
                'Help & Support',

                style:
                    TextStyle(
                  fontSize: 21,

                  fontWeight:
                      FontWeight.bold,

                  color:
                      Color(0xff171725),
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(
                'Need help with your account or the application?',

                textAlign:
                    TextAlign.center,

                style:
                    TextStyle(
                  color:
                      Colors.grey,

                  fontSize: 13,

                  height: 1.4,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              _supportOption(
                icon:
                    Icons.help_outline_rounded,

                title:
                    'Frequently Asked Questions',
              ),

              _supportOption(
                icon:
                    Icons.contact_support_outlined,

                title:
                    'Contact Support',
              ),

              const SizedBox(
                height: 10,
              ),

              SizedBox(
                width:
                    double.infinity,

                height: 50,

                child:
                    ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },

                  style:
                      ElevatedButton
                          .styleFrom(
                    backgroundColor:
                        const Color(
                      0xff4F46E5,
                    ),

                    foregroundColor:
                        Colors.white,

                    elevation: 0,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                        15,
                      ),
                    ),
                  ),

                  child:
                      const Text(
                    'DONE',
                    style:
                        TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _supportOption({
    required IconData icon,
    required String title,
  }) {
    return Container(
      width:
          double.infinity,

      margin:
          const EdgeInsets.only(
        bottom: 10,
      ),

      padding:
          const EdgeInsets.all(
        14,
      ),

      decoration:
          BoxDecoration(
        color:
            const Color(
          0xffF7F7FA,
        ),

        borderRadius:
            BorderRadius.circular(
          15,
        ),
      ),

      child: Row(
        children: [
          Icon(
            icon,

            color:
                const Color(
              0xff4F46E5,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          Expanded(
            child: Text(
              title,

              style:
                  const TextStyle(
                fontSize: 13,

                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),

          const Icon(
            Icons
                .arrow_forward_ios_rounded,

            size: 14,

            color:
                Colors.grey,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ABOUT
  // ============================================================

  void _showAboutDialog() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              22,
            ),
          ),

          title: const Text(
            'About App',

            style: TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          content: Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              Container(
                height: 70,
                width: 70,

                decoration:
                    const BoxDecoration(
                  shape:
                      BoxShape.circle,

                  gradient:
                      LinearGradient(
                    colors: [
                      Color(0xff4F46E5),
                      Color(0xff9333EA),
                    ],
                  ),
                ),

                child: const Icon(
                  Icons
                      .shield_rounded,

                  color:
                      Colors.white,

                  size: 34,
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              const Text(
                'Professional Auth UI',

                style:
                    TextStyle(
                  fontSize: 18,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 6,
              ),

              const Text(
                'Version 1.0.0',

                style:
                    TextStyle(
                  color:
                      Colors.grey,

                  fontSize: 13,
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              const Text(
                'A modern Flutter authentication application powered by Firebase Authentication.',

                textAlign:
                    TextAlign.center,

                style:
                    TextStyle(
                  color:
                      Colors.grey,

                  fontSize: 12,

                  height: 1.5,
                ),
              ),
            ],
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

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(
    String message,
  ) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(
        content:
            Text(message),

        behavior:
            SnackBarBehavior.floating,

        duration:
            const Duration(
          seconds: 2,
        ),
      ),
    );
  }
}