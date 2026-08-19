import 'package:flutter/material.dart';

import '../models/explore_feature.dart';

class ExploreFeatureDetailScreen
    extends StatelessWidget {
  final ExploreFeature feature;

  const ExploreFeatureDetailScreen({
    super.key,
    required this.feature,
  });

  IconData _getIcon() {
    switch (feature.iconName) {
      case 'profile':
        return Icons.person_outline_rounded;

      case 'security':
        return Icons.shield_outlined;

      case 'notifications':
        return Icons.notifications_none_rounded;

      case 'settings':
        return Icons.settings_outlined;

      case 'activity':
        return Icons.bar_chart_rounded;

      case 'verification':
        return Icons.mark_email_read_outlined;

      default:
        return Icons.apps_rounded;
    }
  }

  Color _getColor() {
    switch (feature.iconName) {
      case 'profile':
        return const Color(0xff4F46E5);

      case 'security':
        return const Color(0xff059669);

      case 'notifications':
        return const Color(0xffEA580C);

      case 'settings':
        return const Color(0xff7C3AED);

      case 'activity':
        return const Color(0xff2563EB);

      case 'verification':
        return const Color(0xff0891B2);

      default:
        return const Color(0xff4F46E5);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();

    return Scaffold(
      appBar: AppBar(
        title: Text(feature.title),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.fromLTRB(
            20,
            10,
            20,
            30,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin:
                        Alignment.topLeft,

                    end:
                        Alignment.bottomRight,

                    colors: [
                      color,
                      color.withOpacity(.72),
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(28),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Container(
                      height: 70,
                      width: 70,

                      decoration:
                          BoxDecoration(
                        color:
                            Colors.white
                                .withOpacity(.18),

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),

                      child: Icon(
                        _getIcon(),

                        color:
                            Colors.white,

                        size: 36,
                      ),
                    ),

                    const SizedBox(
                      height: 25,
                    ),

                    Text(
                      feature.title,

                      style:
                          const TextStyle(
                        color:
                            Colors.white,

                        fontSize: 28,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Text(
                      feature.category,

                      style:
                          TextStyle(
                        color:
                            Colors.white
                                .withOpacity(.8),

                        fontSize: 14,

                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Text(
                'About this feature',

                style: TextStyle(
                  fontSize: 21,

                  fontWeight:
                      FontWeight.bold,

                  color:
                      Theme.of(context)
                          .colorScheme
                          .onSurface,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                feature.detailedDescription,

                style: TextStyle(
                  fontSize: 15,

                  height: 1.6,

                  color:
                      Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(.65),
                ),
              ),

              const SizedBox(height: 28),

              _infoCard(
                context,
                icon:
                    Icons.check_circle_outline_rounded,
                title:
                    'Secure & Easy',
                description:
                    'Designed to give you a simple and secure experience.',
              ),

              _infoCard(
                context,
                icon:
                    Icons.touch_app_outlined,
                title:
                    'Easy Access',
                description:
                    'You can access this feature directly from the Explore section.',
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,

                height: 54,

                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  icon: const Icon(
                    Icons.arrow_back_rounded,
                  ),

                  label:
                      const Text(
                    'BACK TO EXPLORE',
                  ),

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(
                      0xff4F46E5,
                    ),

                    foregroundColor:
                        Colors.white,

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
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
          const EdgeInsets.all(16),

      decoration:
          BoxDecoration(
        color:
            Theme.of(context)
                .cardColor,

        borderRadius:
            BorderRadius.circular(18),

        border:
            Border.all(
          color:
              Theme.of(context)
                  .dividerColor,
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

            size: 26,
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
                    fontSize: 15,

                    fontWeight:
                        FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  description,

                  style: TextStyle(
                    fontSize: 12,

                    height: 1.4,

                    color:
                        Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(.55),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}