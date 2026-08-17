import 'package:flutter/material.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xffF6F7FB),
        elevation: 0,
        centerTitle: false,

        title: const Text(
          'Activity',
          style: TextStyle(
            color: Color(0xff171725),
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          padding: const EdgeInsets.fromLTRB(
            20,
            5,
            20,
            30,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Keep track of your recent activity',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 25),

              _buildTodaySection(),

              const SizedBox(height: 25),

              _buildPreviousSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTodaySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Today',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xff171725),
          ),
        ),

        const SizedBox(height: 12),

        _activityCard(
          icon: Icons.login_rounded,
          title: 'Login Successful',
          description:
              'You successfully logged into your account.',
          time: 'Just now',
          iconColor: const Color(0xff4F46E5),
        ),

        _activityCard(
          icon: Icons.verified_rounded,
          title: 'Email Verified',
          description:
              'Your Gmail address has been verified.',
          time: 'Today',
          iconColor: const Color(0xff059669),
        ),
      ],
    );
  }

  Widget _buildPreviousSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Previous Activity',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xff171725),
          ),
        ),

        const SizedBox(height: 12),

        _activityCard(
          icon: Icons.person_add_alt_1_rounded,
          title: 'Account Created',
          description:
              'Your account was successfully created.',
          time: 'Earlier',
          iconColor: const Color(0xff7C3AED),
        ),

        _activityCard(
          icon: Icons.security_rounded,
          title: 'Security Check',
          description:
              'Your account security was checked.',
          time: 'Earlier',
          iconColor: const Color(0xffEA580C),
        ),
      ],
    );
  }

  Widget _activityCard({
    required IconData icon,
    required String title,
    required String description,
    required String time,
    required Color iconColor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: const Color(0xffEEEEF4),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.025),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            width: 48,

            decoration: BoxDecoration(
              color: iconColor.withOpacity(.10),
              borderRadius: BorderRadius.circular(15),
            ),

            child: Icon(
              icon,
              color: iconColor,
              size: 23,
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff171725),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,

                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Text(
            time,

            style: const TextStyle(
              fontSize: 10,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}