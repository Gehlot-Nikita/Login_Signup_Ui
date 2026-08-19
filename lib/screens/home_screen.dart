import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'activity_screen.dart';
import 'explore_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

import '../services/firestore_service.dart';
import '../widgets/dashboard_card.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<bool>? onThemeChanged;

  const HomeScreen({
    super.key,
    this.onThemeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  User? get currentUser =>
      FirebaseAuth.instance.currentUser;

  // ============================================================
  // USER NAME
  // ============================================================

  String get userName {
    final displayName =
        currentUser?.displayName?.trim();

    if (displayName != null &&
        displayName.isNotEmpty) {
      return displayName;
    }

    final email =
        currentUser?.email ?? '';

    if (email.contains('@')) {
      return email
          .split('@')
          .first;
    }

    return 'User';
  }

  // ============================================================
  // EMAIL VERIFICATION
  // ============================================================

  bool get isVerified =>
      currentUser?.emailVerified ?? false;

  // ============================================================
  // INIT
  // ============================================================

  @override
  void initState() {
    super.initState();
    _refreshUser();
  }

  // ============================================================
  // REFRESH FIREBASE USER
  // ============================================================

  Future<void> _refreshUser() async {
    try {
      await FirebaseAuth.instance.currentUser?.reload();

      if (!mounted) return;

      setState(() {});
    } catch (_) {
      // Keep the existing UI if Firebase refresh fails.
    }
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      _buildDashboard(),

      const ExploreScreen(),

      const ActivityScreen(),

      ProfileScreen(
        onThemeChanged:
            widget.onThemeChanged,
      ),
    ];

    return Scaffold(
      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,

      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: screens,
        ),
      ),

      bottomNavigationBar:
          _buildBottomNavigation(),
    );
  }

  // ============================================================
  // DASHBOARD
  // ============================================================

  Widget _buildDashboard() {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    final textColor = isDark
        ? Colors.white
        : const Color(0xff171725);

    final secondaryColor = isDark
        ? Colors.white54
        : Colors.grey;

    return RefreshIndicator(
      color:
          const Color(0xff4F46E5),

      onRefresh:
          _refreshUser,

      child: SingleChildScrollView(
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
          35,
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            // ======================================================
            // HEADER
            // ======================================================

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      Text(
                        'Welcome back 👋',

                        style: TextStyle(
                          color:
                              secondaryColor,

                          fontSize: 14,

                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),

                      const SizedBox(
                        height: 5,
                      ),

                      Text(
                        _capitalize(
                          userName,
                        ),

                        maxLines: 1,

                        overflow:
                            TextOverflow.ellipsis,

                        style: TextStyle(
                          color: textColor,

                          fontSize: 27,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // PROFILE AVATAR
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = 3;
                    });
                  },

                  child: Container(
                    height: 52,
                    width: 52,

                    decoration:
                        const BoxDecoration(
                      shape:
                          BoxShape.circle,

                      gradient:
                          LinearGradient(
                        colors: [
                          Color(
                              0xff4F46E5),
                          Color(
                              0xff9333EA),
                        ],
                      ),
                    ),

                    child: Center(
                      child: Text(
                        _getInitial(
                          userName,
                        ),

                        style:
                            const TextStyle(
                          color:
                              Colors.white,

                          fontSize: 20,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 25,
            ),

            // ======================================================
            // MAIN DASHBOARD CARD
            // ======================================================

            Container(
              width:
                  double.infinity,

              padding:
                  const EdgeInsets.all(
                24,
              ),

              decoration:
                  BoxDecoration(
                gradient:
                    const LinearGradient(
                  begin:
                      Alignment.topLeft,

                  end:
                      Alignment.bottomRight,

                  colors: [
                    Color(
                        0xff4F46E5),
                    Color(
                        0xff6D28D9),
                    Color(
                        0xff9333EA),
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
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  const Text(
                    'Your Dashboard',

                    style:
                        TextStyle(
                      color:
                          Colors.white70,

                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  const Text(
                    'Everything you need,\nall in one place.',

                    style:
                        TextStyle(
                      color:
                          Colors.white,

                      fontSize: 24,

                      height: 1.2,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white
                              .withOpacity(
                        .13,
                      ),

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: Row(
                      mainAxisSize:
                          MainAxisSize.min,

                      children: [
                        Icon(
                          isVerified
                              ? Icons
                                  .verified_rounded
                              : Icons
                                  .warning_rounded,

                          color:
                              Colors.white,

                          size: 17,
                        ),

                        const SizedBox(
                          width: 7,
                        ),

                        Text(
                          isVerified
                              ? 'Account Verified'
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
              height: 28,
            ),

            // ======================================================
            // QUICK ACTIONS
            // ======================================================

            Text(
              'Quick Actions',

              style: TextStyle(
                color: textColor,

                fontSize: 20,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            GridView.count(
              crossAxisCount: 2,

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              crossAxisSpacing: 14,

              mainAxisSpacing: 14,

              childAspectRatio: 1.25,

              children: [
                // PROFILE
                DashboardCard(
                  title:
                      'My Profile',

                  subtitle:
                      'View account',

                  icon:
                      Icons.person_outline,

                  iconColor:
                      const Color(
                    0xff4F46E5,
                  ),

                  onTap: () {
                    setState(() {
                      selectedIndex = 3;
                    });
                  },
                ),

                // ACTIVITY
                DashboardCard(
                  title:
                      'Activity',

                  subtitle:
                      'Recent activity',

                  icon:
                      Icons
                          .bar_chart_rounded,

                  iconColor:
                      const Color(
                    0xffEA580C,
                  ),

                  onTap: () {
                    setState(() {
                      selectedIndex = 2;
                    });
                  },
                ),

                // EXPLORE
                DashboardCard(
                  title:
                      'Explore',

                  subtitle:
                      'Discover features',

                  icon:
                      Icons
                          .explore_outlined,

                  iconColor:
                      const Color(
                    0xff0891B2,
                  ),

                  onTap: () {
                    setState(() {
                      selectedIndex = 1;
                    });
                  },
                ),

                // SETTINGS
                DashboardCard(
                  title:
                      'Settings',

                  subtitle:
                      'App preferences',

                  icon:
                      Icons
                          .settings_outlined,

                  iconColor:
                      const Color(
                    0xff7C3AED,
                  ),

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (_) =>
                            const SettingsScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(
              height: 28,
            ),

            // ======================================================
            // ACCOUNT STATUS
            // ======================================================

            Text(
              'Account Status',

              style: TextStyle(
                color: textColor,

                fontSize: 20,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            _buildAccountStatusCard(
              isDark,
            ),

            const SizedBox(
              height: 28,
            ),

            // ======================================================
            // RECENT ACTIVITY
            // ======================================================

            Row(
              children: [
                Expanded(
                  child: Text(
                    'Recent Activity',

                    style: TextStyle(
                      color: textColor,

                      fontSize: 20,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {
                    setState(() {
                      selectedIndex = 2;
                    });
                  },

                  child:
                      const Text(
                    'View All',
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 5,
            ),

            _buildRecentActivities(
              isDark,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // ACCOUNT STATUS CARD
  // ============================================================

  Widget _buildAccountStatusCard(
    bool isDark,
  ) {
    return Container(
      width:
          double.infinity,

      padding:
          const EdgeInsets.all(18),

      decoration:
          BoxDecoration(
        color: isDark
            ? const Color(
                0xff191B27,
              )
            : Colors.white,

        borderRadius:
            BorderRadius.circular(
          20,
        ),

        border:
            Border.all(
          color: isDark
              ? const Color(
                  0xff2C2E3B,
                )
              : const Color(
                  0xffEEEEF4,
                ),
        ),
      ),

      child: Row(
        children: [
          Container(
            height: 52,
            width: 52,

            decoration:
                BoxDecoration(
              color:
                  (isVerified
                          ? const Color(
                              0xff059669,
                            )
                          : const Color(
                              0xffEA580C,
                            ))
                      .withOpacity(
                .10,
              ),

              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),

            child: Icon(
              isVerified
                  ? Icons
                      .verified_user_rounded
                  : Icons
                      .warning_amber_rounded,

              color: isVerified
                  ? const Color(
                      0xff059669,
                    )
                  : const Color(
                      0xffEA580C,
                    ),

              size: 27,
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  isVerified
                      ? 'Account Verified'
                      : 'Email Verification Required',

                  style: TextStyle(
                    color: isDark
                        ? Colors.white
                        : const Color(
                            0xff171725,
                          ),

                    fontSize: 15,

                    fontWeight:
                        FontWeight.w700,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  isVerified
                      ? 'Your account is secure and verified.'
                      : 'Verify your email to protect your account.',

                  maxLines: 2,

                  overflow:
                      TextOverflow.ellipsis,

                  style: TextStyle(
                    color: isDark
                        ? Colors.white54
                        : Colors.grey,

                    fontSize: 12,

                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons
                .arrow_forward_ios_rounded,

            size: 15,

            color: isDark
                ? Colors.white38
                : Colors.grey,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RECENT FIRESTORE ACTIVITIES
  // ============================================================

  Widget _buildRecentActivities(
    bool isDark,
  ) {
    return StreamBuilder(
      stream:
          FirestoreService
              .activitiesStream(),

      builder: (
        context,
        snapshot,
      ) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return _activityLoading(
            isDark,
          );
        }

        if (snapshot.hasError) {
          return _activityItem(
            icon:
                Icons.error_outline_rounded,

            title:
                'Unable to load activity',

            subtitle:
                'Please check your connection.',

            color:
                Colors.red,

            isDark:
                isDark,
          );
        }

        final docs =
            snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return _activityItem(
            icon:
                Icons.history_rounded,

            title:
                'No Recent Activity',

            subtitle:
                'Your recent activity will appear here.',

            color:
                const Color(
              0xff4F46E5,
            ),

            isDark:
                isDark,
          );
        }

        final recentDocs =
            docs.take(3).toList();

        return Column(
          children:
              recentDocs.map(
            (doc) {
              final data =
                  doc.data();

              final type =
                  data['type']
                          ?.toString() ??
                      '';

              return _activityItem(
                icon:
                    _getActivityIcon(
                  type,
                ),

                title:
                    data['title']
                            ?.toString() ??
                        'Activity',

                subtitle:
                    data['description']
                            ?.toString() ??
                        'Recent account activity',

                color:
                    _getActivityColor(
                  type,
                ),

                isDark:
                    isDark,
              );
            },
          ).toList(),
        );
      },
    );
  }

  // ============================================================
  // ACTIVITY ITEM
  // ============================================================

  Widget _activityItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      width:
          double.infinity,

      margin:
          const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
          const EdgeInsets.all(16),

      decoration:
          BoxDecoration(
        color: isDark
            ? const Color(
                0xff191B27,
              )
            : Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border:
            Border.all(
          color: isDark
              ? const Color(
                  0xff2C2E3B,
                )
              : const Color(
                  0xffEEEEF4,
                ),
        ),
      ),

      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,

            decoration:
                BoxDecoration(
              color:
                  color.withOpacity(
                .10,
              ),

              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),

            child: Icon(
              icon,

              color:
                  color,
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  title,

                  maxLines: 1,

                  overflow:
                      TextOverflow.ellipsis,

                  style: TextStyle(
                    color: isDark
                        ? Colors.white
                        : const Color(
                            0xff171725,
                          ),

                    fontWeight:
                        FontWeight.w700,

                    fontSize: 14,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  subtitle,

                  maxLines: 2,

                  overflow:
                      TextOverflow.ellipsis,

                  style: TextStyle(
                    color: isDark
                        ? Colors.white54
                        : Colors.grey,

                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LOADING
  // ============================================================

  Widget _activityLoading(
    bool isDark,
  ) {
    return Container(
      height: 85,
      width:
          double.infinity,

      decoration:
          BoxDecoration(
        color: isDark
            ? const Color(
                0xff191B27,
              )
            : Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),
      ),

      child: const Center(
        child:
            CircularProgressIndicator(
          strokeWidth: 2.5,

          color:
              Color(0xff4F46E5),
        ),
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _buildBottomNavigation() {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return NavigationBar(
      selectedIndex:
          selectedIndex,

      backgroundColor: isDark
          ? const Color(
              0xff191B27,
            )
          : Colors.white,

      elevation: 5,

      indicatorColor:
          const Color(
        0xff4F46E5,
      ).withOpacity(.12),

      onDestinationSelected:
          (index) {
        setState(() {
          selectedIndex =
              index;
        });
      },

      destinations:
          const [
        NavigationDestination(
          icon:
              Icon(
            Icons.home_outlined,
          ),

          selectedIcon:
              Icon(
            Icons.home_rounded,

            color:
                Color(0xff4F46E5),
          ),

          label:
              'Home',
        ),

        NavigationDestination(
          icon:
              Icon(
            Icons.explore_outlined,
          ),

          selectedIcon:
              Icon(
            Icons.explore_rounded,

            color:
                Color(0xff4F46E5),
          ),

          label:
              'Explore',
        ),

        NavigationDestination(
          icon:
              Icon(
            Icons.bar_chart_outlined,
          ),

          selectedIcon:
              Icon(
            Icons.bar_chart_rounded,

            color:
                Color(0xff4F46E5),
          ),

          label:
              'Activity',
        ),

        NavigationDestination(
          icon:
              Icon(
            Icons.person_outline_rounded,
          ),

          selectedIcon:
              Icon(
            Icons.person_rounded,

            color:
                Color(0xff4F46E5),
          ),

          label:
              'Profile',
        ),
      ],
    );
  }

  // ============================================================
  // ACTIVITY ICON
  // ============================================================

  IconData _getActivityIcon(
    String type,
  ) {
    switch (type) {
      case 'account_created':
        return Icons
            .person_add_alt_1_rounded;

      case 'login':
        return Icons
            .login_rounded;

      case 'logout':
        return Icons
            .logout_rounded;

      case 'profile_updated':
        return Icons
            .edit_rounded;

      case 'email_changed':
        return Icons
            .email_rounded;

      case 'email_verified':
        return Icons
            .verified_rounded;

      default:
        return Icons
            .notifications_rounded;
    }
  }

  // ============================================================
  // ACTIVITY COLOR
  // ============================================================

  Color _getActivityColor(
    String type,
  ) {
    switch (type) {
      case 'account_created':
        return const Color(
          0xff7C3AED,
        );

      case 'login':
        return const Color(
          0xff4F46E5,
        );

      case 'logout':
        return const Color(
          0xffDC2626,
        );

      case 'profile_updated':
        return const Color(
          0xffEA580C,
        );

      case 'email_changed':
        return const Color(
          0xff059669,
        );

      case 'email_verified':
        return const Color(
          0xff059669,
        );

      default:
        return const Color(
          0xff4F46E5,
        );
    }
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

  // ============================================================
  // INITIAL
  // ============================================================

  String _getInitial(
    String value,
  ) {
    if (value.isEmpty) {
      return 'U';
    }

    return value[0].toUpperCase();
  }
}