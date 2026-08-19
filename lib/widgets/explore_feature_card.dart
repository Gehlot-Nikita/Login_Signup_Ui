import 'package:flutter/material.dart';

import '../models/explore_feature.dart';

class ExploreFeatureCard extends StatelessWidget {
  final ExploreFeature feature;
  final VoidCallback onTap;

  const ExploreFeatureCard({
    super.key,
    required this.feature,
    required this.onTap,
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

    final textColor =
        Theme.of(context).colorScheme.onSurface;

    return Material(
      color: Colors.transparent,

      child: InkWell(
        onTap: onTap,

        borderRadius: BorderRadius.circular(24),

        child: Ink(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,

            borderRadius:
                BorderRadius.circular(24),

            border: Border.all(
              color: Theme.of(context).dividerColor,
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.035),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                // =====================================================
                // ICON
                // =====================================================

                Container(
                  height: 54,
                  width: 54,

                  decoration: BoxDecoration(
                    color: color.withOpacity(.10),

                    borderRadius:
                        BorderRadius.circular(16),
                  ),

                  child: Icon(
                    _getIcon(),
                    color: color,
                    size: 27,
                  ),
                ),

                // =====================================================
                // SPACE
                // =====================================================

                const Spacer(),

                // =====================================================
                // TITLE
                // =====================================================

                Text(
                  feature.title,

                  maxLines: 1,

                  overflow:
                      TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 17,

                    fontWeight:
                        FontWeight.w700,

                    color: textColor,
                  ),
                ),

                const SizedBox(height: 4),

                // =====================================================
                // DESCRIPTION
                // =====================================================

                Flexible(
                  child: Text(
                    feature.description,

                    maxLines: 2,

                    overflow:
                        TextOverflow.ellipsis,

                    style: TextStyle(
                      fontSize: 13,

                      height: 1.25,

                      color: textColor.withOpacity(.55),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // =====================================================
                // EXPLORE
                // =====================================================

                Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Text(
                      'Explore',

                      style: TextStyle(
                        color: color,

                        fontSize: 12,

                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),

                    const SizedBox(width: 4),

                    Icon(
                      Icons.arrow_forward_rounded,

                      color: color,

                      size: 15,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}