import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'activity_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import '../widgets/dashboard_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final User? currentUser =
      FirebaseAuth.instance.currentUser;

  String get userName {
    final displayName =
        currentUser?.displayName?.trim();

    if (displayName != null &&
        displayName.isNotEmpty) {
      return displayName;
    }

    final email = currentUser?.email ?? 'User';

    if (email.contains('@')) {
      return email.split('@').first;
    }

    return 'User';
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildDashboard(),
      const _ExploreScreen(),
      const ActivityScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor:
          const Color(0xffF6F7FB),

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
    return SingleChildScrollView(
      physics:
          const BouncingScrollPhysics(),

      padding: const EdgeInsets.fromLTRB(
        20,
        20,
        20,
        30,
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
                    const Text(
                      'Welcome back 👋',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      _capitalize(userName),
                      maxLines: 1,
                      overflow:
                          TextOverflow.ellipsis,

                      style:
                          const TextStyle(
                        color:
                            Color(0xff171725),
                        fontSize: 27,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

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
                    shape: BoxShape.circle,

                    gradient:
                        LinearGradient(
                      colors: [
                        Color(0xff4F46E5),
                        Color(0xff9333EA),
                      ],
                    ),
                  ),

                  child: Center(
                    child: Text(
                      _getInitial(userName),

                      style:
                          const TextStyle(
                        color: Colors.white,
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

          const SizedBox(height: 25),

          // ======================================================
          // MAIN CARD
          // ======================================================

          Container(
            width: double.infinity,

            padding:
                const EdgeInsets.all(24),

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
                  Color(0xff6D28D9),
                  Color(0xff9333EA),
                ],
              ),

              borderRadius:
                  BorderRadius.circular(28),

              boxShadow: [
                BoxShadow(
                  color:
                      const Color(
                    0xff6D28D9,
                  ).withOpacity(.20),

                  blurRadius: 25,

                  offset:
                      const Offset(0, 12),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                const Text(
                  'Your Dashboard',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Everything you need,\nall in one place.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    height: 1.2,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),

                  decoration:
                      BoxDecoration(
                    color: Colors.white
                        .withOpacity(.13),

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),

                  child: const Row(
                    mainAxisSize:
                        MainAxisSize.min,

                    children: [
                      Icon(
                        Icons
                            .verified_rounded,
                        color:
                            Colors.white,
                        size: 17,
                      ),

                      SizedBox(width: 7),

                      Text(
                        'Account Verified',
                        style: TextStyle(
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

          const SizedBox(height: 28),

          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          // ======================================================
          // GRID
          // ======================================================

          GridView.count(
            crossAxisCount: 2,

            shrinkWrap: true,

            physics:
                const NeverScrollableScrollPhysics(),

            crossAxisSpacing: 14,
            mainAxisSpacing: 14,

            childAspectRatio: 1.25,

            children: [
              DashboardCard(
                title: 'My Profile',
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

              DashboardCard(
                title: 'Activity',
                subtitle:
                    'Recent activity',
                icon:
                    Icons.bar_chart_rounded,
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

              DashboardCard(
                title: 'Settings',
                subtitle:
                    'App preferences',
                icon:
                    Icons.settings_outlined,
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

              DashboardCard(
                title: 'Security',
                subtitle:
                    'Account safety',
                icon:
                    Icons.security_outlined,
                iconColor:
                    const Color(
                  0xff059669,
                ),

                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 28),

          const Text(
            'Recent Activity',
            style: TextStyle(
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          _activityItem(
            icon:
                Icons.login_rounded,
            title:
                'Login Successful',
            subtitle:
                'You logged into your account',
            color:
                const Color(0xff4F46E5),
          ),

          _activityItem(
            icon:
                Icons.verified_user_rounded,
            title:
                'Account Verified',
            subtitle:
                'Your email has been verified',
            color:
                const Color(0xff059669),
          ),
        ],
      ),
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
  }) {
    return Container(
      width: double.infinity,

      margin:
          const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
          const EdgeInsets.all(16),

      decoration:
          BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(18),

        border: Border.all(
          color:
              const Color(0xffEEEEF4),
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
                  color.withOpacity(.10),

              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight.w700,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,

                  style:
                      const TextStyle(
                    color: Colors.grey,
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
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _buildBottomNavigation() {
    return NavigationBar(
      selectedIndex:
          selectedIndex,

      backgroundColor:
          Colors.white,

      elevation: 5,

      indicatorColor:
          const Color(
        0xff4F46E5,
      ).withOpacity(.12),

      onDestinationSelected:
          (index) {
        setState(() {
          selectedIndex = index;
        });
      },

      destinations: const [
        NavigationDestination(
          icon: Icon(
            Icons.home_outlined,
          ),
          selectedIcon: Icon(
            Icons.home_rounded,
            color:
                Color(0xff4F46E5),
          ),
          label: 'Home',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.explore_outlined,
          ),
          selectedIcon: Icon(
            Icons.explore_rounded,
            color:
                Color(0xff4F46E5),
          ),
          label: 'Explore',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.bar_chart_outlined,
          ),
          selectedIcon: Icon(
            Icons.bar_chart_rounded,
            color:
                Color(0xff4F46E5),
          ),
          label: 'Activity',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.person_outline_rounded,
          ),
          selectedIcon: Icon(
            Icons.person_rounded,
            color:
                Color(0xff4F46E5),
          ),
          label: 'Profile',
        ),
      ],
    );
  }

  String _capitalize(String value) {
    if (value.isEmpty) {
      return 'User';
    }

    return value[0].toUpperCase() +
        value.substring(1);
  }

  String _getInitial(String value) {
    if (value.isEmpty) {
      return 'U';
    }

    return value[0].toUpperCase();
  }
}

// ============================================================
// EXPLORE SCREEN
// ============================================================

class _ExploreScreen extends StatelessWidget {
  const _ExploreScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xffF6F7FB),

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [
              Container(
                height: 90,
                width: 90,

                decoration:
                    BoxDecoration(
                  color:
                      const Color(
                    0xff4F46E5,
                  ).withOpacity(.10),

                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.explore_rounded,
                  size: 45,
                  color:
                      Color(0xff4F46E5),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Explore',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'More features are coming soon.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}