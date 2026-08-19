import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'edit_profile_screen.dart';
import 'login_screen.dart';
import 'settings_screen.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  final ValueChanged<bool>? onThemeChanged;

  const ProfileScreen({
    super.key,
    this.onThemeChanged,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
  bool loggingOut = false;

  User? get currentUser =>
      FirebaseAuth.instance.currentUser;

  String get email =>
      currentUser?.email ?? 'No email';

  String get name {
    final displayName =
        currentUser?.displayName?.trim();

    if (displayName != null &&
        displayName.isNotEmpty) {
      return displayName;
    }

    if (email.contains('@')) {
      return email.split('@').first;
    }

    return 'User';
  }

  String get initial {
    if (name.isEmpty) {
      return 'U';
    }

    return name[0].toUpperCase();
  }

  bool get isEmailVerified =>
      currentUser?.emailVerified ?? false;

  // ============================================================
  // EDIT PROFILE
  // ============================================================

  Future<void> editProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const EditProfileScreen(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await FirebaseAuth.instance.currentUser
          ?.reload();

      setState(() {});
    } else {
      setState(() {});
    }
  }

  // ============================================================
  // SETTINGS
  // ============================================================

  void openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const SettingsScreen(),
      ),
    );
  }

  // ============================================================
  // SECURITY
  // ============================================================

  void openSecurity() {
    showModalBottomSheet(
      context: context,

      backgroundColor: Colors.transparent,

      builder: (context) {
        return Container(
          padding:
              const EdgeInsets.fromLTRB(
            20,
            15,
            20,
            30,
          ),

          decoration: const BoxDecoration(
            color: Colors.white,

            borderRadius:
                BorderRadius.vertical(
              top: Radius.circular(28),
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

              const SizedBox(height: 25),

              Container(
                height: 65,
                width: 65,

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xff059669,
                  ).withOpacity(.10),

                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons
                      .security_rounded,

                  color:
                      Color(0xff059669),

                  size: 32,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Account Security',

                style: TextStyle(
                  fontSize: 21,
                  fontWeight:
                      FontWeight.bold,
                  color:
                      Color(0xff171725),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Your account is protected with Firebase Authentication.',

                textAlign:
                    TextAlign.center,

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 20),

              _securityStatus(
                icon:
                    Icons.email_rounded,

                title:
                    'Email Verification',

                value:
                    isEmailVerified
                        ? 'Verified'
                        : 'Not Verified',

                verified:
                    isEmailVerified,
              ),

              const SizedBox(height: 10),

              _securityStatus(
                icon:
                    Icons.lock_rounded,

                title:
                    'Password Protection',

                value:
                    'Enabled',

                verified:
                    true,
              ),

              const SizedBox(height: 20),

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

  Widget _securityStatus({
    required IconData icon,
    required String title,
    required String value,
    required bool verified,
  }) {
    final color = verified
        ? const Color(0xff059669)
        : Colors.orange;

    return Container(
      padding:
          const EdgeInsets.all(14),

      decoration:
          BoxDecoration(
        color:
            const Color(0xffF8F8FB),

        borderRadius:
            BorderRadius.circular(
          15,
        ),
      ),

      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 21,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,

              style:
                  const TextStyle(
                fontSize: 14,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),

          Icon(
            verified
                ? Icons
                    .check_circle_rounded
                : Icons
                    .warning_rounded,

            color: color,
            size: 18,
          ),

          const SizedBox(width: 5),

          Text(
            value,

            style:
                TextStyle(
              color: color,
              fontSize: 12,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  Future<void> confirmLogout() async {
    final result =
        await showDialog<bool>(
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
            'Logout',
            style: TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          content: const Text(
            'Are you sure you want to logout from your account?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },

              child:
                  const Text('CANCEL'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },

              style:
                  ElevatedButton
                      .styleFrom(
                backgroundColor:
                    Colors.red,

                foregroundColor:
                    Colors.white,
              ),

              child:
                  const Text('LOGOUT'),
            ),
          ],
        );
      },
    );

    if (result == true) {
      await logout();
    }
  }

  Future<void> logout() async {
    if (loggingOut) return;

    setState(() {
      loggingOut = true;
    });

    try {
      await AuthService().signOut();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,

        MaterialPageRoute(
          builder: (_) =>
              const LoginScreen(),
        ),

        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loggingOut = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),

          behavior:
              SnackBarBehavior.floating,
        ),
      );
    }
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF6F7FB),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await FirebaseAuth
                .instance
                .currentUser
                ?.reload();

            if (mounted) {
              setState(() {});
            }
          },

          child:
              SingleChildScrollView(
            physics:
                const AlwaysScrollableScrollPhysics(
              parent:
                  BouncingScrollPhysics(),
            ),

            padding:
                const EdgeInsets.fromLTRB(
              20,
              20,
              20,
              30,
            ),

            child: Column(
              children: [
                // ==================================================
                // HEADER
                // ==================================================

                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'My Profile',

                        style:
                            TextStyle(
                          fontSize: 28,
                          fontWeight:
                              FontWeight.bold,
                          color:
                              Color(0xff171725),
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed:
                          editProfile,

                      tooltip:
                          'Edit Profile',

                      icon:
                          const Icon(
                        Icons
                            .edit_outlined,

                        color:
                            Color(
                          0xff4F46E5,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 20,
                ),

                // ==================================================
                // PROFILE CARD
                // ==================================================

                Container(
                  width:
                      double.infinity,

                  padding:
                      const EdgeInsets
                          .all(25),

                  decoration:
                      BoxDecoration(
                    gradient:
                        const LinearGradient(
                      begin:
                          Alignment.topLeft,
                      end:
                          Alignment.bottomRight,

                      colors: [
                        Color(0xff4F46E5),
                        Color(0xff9333EA),
                      ],
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      28,
                    ),

                    boxShadow: [
                      BoxShadow(
                        color:
                            const Color(
                          0xff6D28D9,
                        ).withOpacity(.20),

                        blurRadius: 25,

                        offset:
                            const Offset(
                          0,
                          12,
                        ),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      Container(
                        height: 90,
                        width: 90,

                        decoration:
                            const BoxDecoration(
                          color:
                              Colors.white,

                          shape:
                              BoxShape.circle,
                        ),

                        child: Center(
                          child: Text(
                            initial,

                            style:
                                const TextStyle(
                              color:
                                  Color(
                                0xff4F46E5,
                              ),

                              fontSize: 36,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      Text(
                        _capitalize(name),

                        maxLines: 1,

                        overflow:
                            TextOverflow
                                .ellipsis,

                        style:
                            const TextStyle(
                          color:
                              Colors.white,

                          fontSize: 23,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 7,
                      ),

                      Text(
                        email,

                        maxLines: 1,

                        overflow:
                            TextOverflow
                                .ellipsis,

                        style:
                            const TextStyle(
                          color:
                              Colors.white70,

                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      Container(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),

                        decoration:
                            BoxDecoration(
                          color: Colors
                              .white
                              .withOpacity(
                            .13,
                          ),

                          borderRadius:
                              BorderRadius
                                  .circular(
                            20,
                          ),
                        ),

                        child: Row(
                          mainAxisSize:
                              MainAxisSize.min,

                          children: [
                            Icon(
                              isEmailVerified
                                  ? Icons
                                      .verified_rounded
                                  : Icons
                                      .warning_rounded,

                              color:
                                  Colors.white,

                              size: 17,
                            ),

                            const SizedBox(
                              width: 6,
                            ),

                            Text(
                              isEmailVerified
                                  ? 'Verified Account'
                                  : 'Email Not Verified',

                              style:
                                  const TextStyle(
                                color:
                                    Colors.white,

                                fontSize: 12,

                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 25,
                ),

                // ==================================================
                // ACCOUNT
                // ==================================================

                _sectionTitle(
                  'Account',
                ),

                const SizedBox(
                  height: 10,
                ),

                _profileTile(
                  icon: Icons
                      .person_outline_rounded,

                  title:
                      'Personal Information',

                  subtitle:
                      'Update your profile',

                  onTap:
                      editProfile,
                ),

                _profileTile(
                  icon: Icons
                      .email_outlined,

                  title:
                      'Email Address',

                  subtitle:
                      email,
                ),

                _profileTile(
                  icon: Icons
                      .verified_user_outlined,

                  title:
                      'Email Verification',

                  subtitle:
                      isEmailVerified
                          ? 'Verified'
                          : 'Not verified',

                  onTap:
                      openSecurity,
                ),

                const SizedBox(
                  height: 20,
                ),

                // ==================================================
                // PREFERENCES
                // ==================================================

                _sectionTitle(
                  'Preferences',
                ),

                const SizedBox(
                  height: 10,
                ),

                _profileTile(
                  icon: Icons
                      .settings_outlined,

                  title:
                      'App Settings',

                  subtitle:
                      'Notifications, theme and language',

                  onTap:
                      openSettings,
                ),

                _profileTile(
                  icon: Icons
                      .security_outlined,

                  title:
                      'Security',

                  subtitle:
                      'Manage account security',

                  onTap:
                      openSecurity,
                ),

                const SizedBox(
                  height: 25,
                ),

                // ==================================================
                // LOGOUT
                // ==================================================

                SizedBox(
                  width:
                      double.infinity,

                  height: 54,

                  child:
                      OutlinedButton.icon(
                    onPressed:
                        loggingOut
                            ? null
                            : confirmLogout,

                    icon: loggingOut
                        ? const SizedBox(
                            height: 20,
                            width: 20,

                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,

                              color:
                                  Colors.red,
                            ),
                          )
                        : const Icon(
                            Icons
                                .logout_rounded,
                          ),

                    label: Text(
                      loggingOut
                          ? 'Logging out...'
                          : 'Logout',
                    ),

                    style:
                        OutlinedButton
                            .styleFrom(
                      foregroundColor:
                          Colors.red,

                      side:
                          const BorderSide(
                        color:
                            Colors.red,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 25,
                ),

                const Text(
                  'Professional Auth UI • 2026',

                  style:
                      TextStyle(
                    color:
                        Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PROFILE TILE
  // ============================================================

  Widget _profileTile({
    required IconData icon,
    required String title,
    required String subtitle,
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
              const Color(0xffEEEEF4),
        ),
      ),

      child: ListTile(
        onTap: onTap,

        contentPadding:
            const EdgeInsets
                .symmetric(
          horizontal: 16,
          vertical: 5,
        ),

        leading: Container(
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
          ),
        ),

        title: Text(
          title,

          style:
              const TextStyle(
            fontSize: 15,
            fontWeight:
                FontWeight.w600,
          ),
        ),

        subtitle: Text(
          subtitle,

          maxLines: 1,

          overflow:
              TextOverflow.ellipsis,

          style:
              const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),

        trailing: onTap != null
            ? const Icon(
                Icons
                    .arrow_forward_ios_rounded,

                size: 14,

                 color:
                    Colors.grey,
              )
            : null,
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _sectionTitle(
    String title,
  ) {
    return Align(
      alignment:
          Alignment.centerLeft,

      child: Text(
        title,

        style:
            const TextStyle(
          fontSize: 19,
          fontWeight:
              FontWeight.bold,
          color:
              Color(0xff171725),
        ),
      ),
    );
  }

  // ============================================================
  // CAPITALIZE
  // ============================================================

  String _capitalize(
    String value,
  ) {
    if (value.isEmpty) {
      return 'User';
    }

    return value[0].toUpperCase() +
        value.substring(1);
  }

  @override
  void dispose() {
    super.dispose();
  }
}