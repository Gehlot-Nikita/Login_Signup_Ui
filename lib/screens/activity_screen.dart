import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../services/firestore_service.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(
      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,

      // ==========================================================
      // APP BAR
      // ==========================================================

      appBar: AppBar(
        backgroundColor:
            Theme.of(context)
                .scaffoldBackgroundColor,

        elevation: 0,

        centerTitle: false,

        title: Text(
          'Activity',

          style: TextStyle(
            color: isDark
                ? Colors.white
                : const Color(0xff171725),

            fontSize: 27,

            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            // ======================================================
            // SUBTITLE
            // ======================================================

            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                5,
                20,
                20,
              ),

              child: Text(
                'Keep track of your recent activity',

                style: TextStyle(
                  color: isDark
                      ? Colors.white54
                      : Colors.grey,

                  fontSize: 14,
                ),
              ),
            ),

            // ======================================================
            // FIRESTORE ACTIVITY STREAM
            // ======================================================

            Expanded(
              child: StreamBuilder<
                  QuerySnapshot<
                      Map<String, dynamic>>>(
                stream:
                    FirestoreService
                        .activitiesStream(),

                builder: (
                  context,
                  snapshot,
                ) {
                  // ==================================================
                  // LOADING
                  // ==================================================

                  if (snapshot
                          .connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child:
                          CircularProgressIndicator(
                        color:
                            Color(0xff4F46E5),
                      ),
                    );
                  }

                  // ==================================================
                  // ERROR
                  // ==================================================

                  if (snapshot.hasError) {
                    return _errorState(
                      context,
                    );
                  }

                  // ==================================================
                  // DOCUMENTS
                  // ==================================================

                  final docs =
                      snapshot.data?.docs ??
                          [];

                  // ==================================================
                  // EMPTY
                  // ==================================================

                  if (docs.isEmpty) {
                    return _emptyState(
                      context,
                    );
                  }

                  // ==================================================
                  // ACTIVITY LIST
                  // ==================================================

                  return RefreshIndicator(
                    color:
                        const Color(
                      0xff4F46E5,
                    ),

                    // IMPORTANT:
                    // Firestore stream already updates automatically.
                    // No terminate() here.

                    onRefresh: () async {
                      await Future.delayed(
                        const Duration(
                          milliseconds: 300,
                        ),
                      );
                    },

                    child: ListView.separated(
                      physics:
                          const AlwaysScrollableScrollPhysics(
                        parent:
                            BouncingScrollPhysics(),
                      ),

                      padding:
                          const EdgeInsets.fromLTRB(
                        20,
                        0,
                        20,
                        30,
                      ),

                      itemCount:
                          docs.length,

                      separatorBuilder:
                          (_, __) =>
                              const SizedBox(
                        height: 10,
                      ),

                      itemBuilder: (
                        context,
                        index,
                      ) {
                        final data =
                            docs[index]
                                .data();

                        final type =
                            data['type']
                                    ?.toString() ??
                                '';

                        final title =
                            data['title']
                                    ?.toString() ??
                                'Activity';

                        final description =
                            data['description']
                                    ?.toString() ??
                                '';

                        final createdAt =
                            data['createdAt'];

                        return _activityCard(
                          context,

                          icon:
                              _getIcon(
                            type,
                          ),

                          title:
                              title,

                          description:
                              description,

                          time:
                              _formatTime(
                            createdAt,
                          ),

                          iconColor:
                              _getColor(
                            type,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // ACTIVITY CARD
  // ============================================================

  Widget _activityCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required String time,
    required Color iconColor,
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      width:
          double.infinity,

      padding:
          const EdgeInsets.all(16),

      decoration:
          BoxDecoration(
        color: isDark
            ? const Color(0xff191B27)
            : Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        border:
            Border.all(
          color: isDark
              ? const Color(0xff2C2E3B)
              : const Color(0xffEEEEF4),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(
              isDark ? 0.05 : 0.025,
            ),

            blurRadius: 12,

            offset:
                const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          // ========================================================
          // ICON
          // ========================================================

          Container(
            height: 48,
            width: 48,

            decoration:
                BoxDecoration(
              color:
                  iconColor.withOpacity(
                .10,
              ),

              borderRadius:
                  BorderRadius.circular(
                15,
              ),
            ),

            child: Icon(
              icon,

              color:
                  iconColor,

              size: 23,
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          // ========================================================
          // CONTENT
          // ========================================================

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
                    fontSize: 15,

                    fontWeight:
                        FontWeight.w700,

                    color: isDark
                        ? Colors.white
                        : const Color(
                            0xff171725,
                          ),
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Text(
                  description,

                  maxLines: 3,

                  overflow:
                      TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 12,

                    height: 1.4,

                    color: isDark
                        ? Colors.white54
                        : Colors.grey,
                  ),
                ),

                const SizedBox(
                  height: 7,
                ),

                Text(
                  time,

                  style: TextStyle(
                    fontSize: 10,

                    color: isDark
                        ? Colors.white38
                        : Colors.grey,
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
  // ACTIVITY ICON
  // ============================================================

  IconData _getIcon(
    String type,
  ) {
    switch (type) {
      case 'account_created':
        return Icons
            .person_add_alt_1_rounded;

      case 'login':
        return Icons.login_rounded;

      case 'logout':
        return Icons.logout_rounded;

      case 'profile_updated':
        return Icons.edit_rounded;

      case 'email_changed':
        return Icons.email_rounded;

      default:
        return Icons.notifications_rounded;
    }
  }

  // ============================================================
  // ACTIVITY COLOR
  // ============================================================

  Color _getColor(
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

      default:
        return const Color(
          0xff4F46E5,
        );
    }
  }

  // ============================================================
  // FORMAT TIME
  // ============================================================

  String _formatTime(
    dynamic timestamp,
  ) {
    if (timestamp == null) {
      return 'Just now';
    }

    if (timestamp is! Timestamp) {
      return 'Recently';
    }

    final date =
        timestamp.toDate();

    final now =
        DateTime.now();

    final difference =
        now.difference(date);

    // ----------------------------------------------------------
    // SECONDS
    // ----------------------------------------------------------

    if (difference.inSeconds < 60) {
      return 'Just now';
    }

    // ----------------------------------------------------------
    // MINUTES
    // ----------------------------------------------------------

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    }

    // ----------------------------------------------------------
    // HOURS
    // ----------------------------------------------------------

    if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    }

    // ----------------------------------------------------------
    // YESTERDAY
    // ----------------------------------------------------------

    if (difference.inDays == 1) {
      return 'Yesterday';
    }

    // ----------------------------------------------------------
    // DAYS
    // ----------------------------------------------------------

    if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    }

    // ----------------------------------------------------------
    // DATE
    // ----------------------------------------------------------

    return '${date.day}/${date.month}/${date.year}';
  }

  // ============================================================
  // EMPTY STATE
  // ============================================================

  Widget _emptyState(
    BuildContext context,
  ) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(30),

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            Icon(
              Icons.history_rounded,

              size: 65,

              color: isDark
                  ? Colors.white24
                  : Colors.grey.shade300,
            ),

            const SizedBox(
              height: 15,
            ),

            Text(
              'No activity yet',

              style: TextStyle(
                fontSize: 18,

                fontWeight:
                    FontWeight.bold,

                color: isDark
                    ? Colors.white
                    : const Color(
                        0xff171725,
                      ),
              ),
            ),

            const SizedBox(
              height: 5,
            ),

            Text(
              'Your account activity will appear here.',

              textAlign:
                  TextAlign.center,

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
    );
  }

  // ============================================================
  // ERROR STATE
  // ============================================================

  Widget _errorState(
    BuildContext context,
  ) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(30),

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            const Icon(
              Icons.error_outline_rounded,

              color: Colors.red,

              size: 55,
            ),

            const SizedBox(
              height: 15,
            ),

            Text(
              'Unable to load activity',

              style: TextStyle(
                fontSize: 17,

                fontWeight:
                    FontWeight.bold,

                color: isDark
                    ? Colors.white
                    : const Color(
                        0xff171725,
                      ),
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              'Please check your internet connection and Firestore rules.',

              textAlign:
                  TextAlign.center,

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
    );
  }
}