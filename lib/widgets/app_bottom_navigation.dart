import 'package:flutter/material.dart';

class AppBottomNavigation
    extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(.06),
            blurRadius: 20,
            offset:
                const Offset(0, -5),
          ),
        ],
      ),

      child: NavigationBar(
        selectedIndex: currentIndex,

        backgroundColor:
            Colors.white,

        elevation: 0,

        indicatorColor:
            const Color(0xff4F46E5)
                .withOpacity(.12),

        height: 70,

        onDestinationSelected: onTap,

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
      ),
    );
  }
}