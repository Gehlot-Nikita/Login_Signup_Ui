import '../models/explore_feature.dart';

class ExploreFeatures {
  ExploreFeatures._();

  static const List<ExploreFeature> all = [
    ExploreFeature(
      title: 'Profile',
      description: 'Manage your account',
      detailedDescription:
          'View and manage your personal information, email address and account details.',
      category: 'Account',
      iconName: 'profile',
      route: 'profile',
    ),

    ExploreFeature(
      title: 'Security',
      description: 'Protect your account',
      detailedDescription:
          'Manage your account security, email verification and authentication settings.',
      category: 'Security',
      iconName: 'security',
      route: 'security',
    ),

    ExploreFeature(
      title: 'Notifications',
      description: 'Manage notifications',
      detailedDescription:
          'Control your notification preferences and decide how you want to receive app notifications.',
      category: 'Preferences',
      iconName: 'notifications',
      route: 'notifications',
    ),

    ExploreFeature(
      title: 'Settings',
      description: 'App preferences',
      detailedDescription:
          'Customize notifications, biometric login, dark mode and other application preferences.',
      category: 'Preferences',
      iconName: 'settings',
      route: 'settings',
    ),

    ExploreFeature(
      title: 'Activity',
      description: 'View recent activity',
      detailedDescription:
          'Keep track of your recent account activity including login, signup and security events.',
      category: 'Account',
      iconName: 'activity',
      route: 'activity',
    ),

    ExploreFeature(
      title: 'Email Verification',
      description: 'Verify your email',
      detailedDescription:
          'Verify your registered email address to keep your account secure.',
      category: 'Security',
      iconName: 'verification',
      route: 'verification',
    ),
  ];
}