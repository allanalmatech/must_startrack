class AppConstants {
  AppConstants._();

  static const String appName = 'MUST StarTrack';
  static const String appVersion = '1.0.0';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String profilesCollection = 'profiles';
  static const String skillsCollection = 'skills';
  static const String opportunitiesCollection = 'opportunities';
  static const String applicationsCollection = 'applications';
  static const String syncQueueCollection = 'sync_queue';

  // Hive Boxes
  static const String userBox = 'user_box';
  static const String profileBox = 'profile_box';
  static const String skillsBox = 'skills_box';
  static const String opportunitiesBox = 'opportunities_box';
  static const String syncQueueBox = 'sync_queue_box';
  static const String settingsBox = 'settings_box';

  // Cloud Functions
  static const String matchOpportunitiesFunction = 'matchOpportunities';
  static const String syncDataFunction = 'syncData';
  static const String sendNotificationFunction = 'sendNotification';

  // Role
  static const String roleStudent = 'student';
  static const String roleAdmin = 'admin';
  static const String roleEmployer = 'employer';

  // Opportunity Status
  static const String statusOpen = 'open';
  static const String statusClosed = 'closed';
  static const String statusInProgress = 'in_progress';

  // Application Status
  static const String applicationPending = 'pending';
  static const String applicationAccepted = 'accepted';
  static const String applicationRejected = 'rejected';
}
