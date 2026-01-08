/// Application-wide constants
class AppConstants {
  // App information
  static const String appName = 'Cove';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Your career development sanctuary - Track your journey in the depths of success';
  
  // Storage constants
  static const String storageContainer = 'ocean_career_tracker';
  static const int maxStorageSize = 100 * 1024 * 1024; // 100MB
  
  // Animation constants
  static const int defaultAnimationDuration = 300;
  static const int fastAnimationDuration = 200;
  static const int slowAnimationDuration = 500;
  
  // UI constants
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double defaultElevation = 4.0;
  
  // List constants
  static const int defaultPageSize = 20;
  static const int maxItemsPerPage = 100;
  
  // Date constants
  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'MMM dd, yyyy';
  
  // DSA platforms
  static const List<String> dsaPlatforms = [
    'LeetCode',
    'Codeforces',
    'CodeChef',
    'HackerRank',
    'GeeksforGeeks',
    'InterviewBit',
    'Other'
  ];
  
  // Difficulty levels
  static const List<String> difficultyLevels = [
    'Easy',
    'Medium',
    'Hard'
  ];
  
  // Project status options
  static const List<String> projectStatuses = [
    'Planning',
    'In Progress',
    'Completed',
    'On Hold',
    'Cancelled'
  ];
  
  // Job application status options
  static const List<String> applicationStatuses = [
    'Applied',
    'Under Review',
    'Interview Scheduled',
    'Interview Completed',
    'Offer Received',
    'Rejected',
    'Withdrawn'
  ];
  
  // Interview question categories
  static const List<String> questionCategories = [
    'Technical',
    'Behavioral',
    'System Design',
    'Coding',
    'Problem Solving',
    'Leadership',
    'Culture Fit'
  ];
  
  // Learning subjects
  static const List<String> learningSubjects = [
    'System Design',
    'Operating Systems',
    'Computer Networks',
    'Database Management',
    'Data Structures',
    'Algorithms',
    'Software Engineering',
    'Machine Learning',
    'Cloud Computing',
    'DevOps'
  ];
  
  // Development categories
  static const List<String> developmentCategories = [
    'Backend',
    'Frontend',
    'Android',
    'iOS',
    'Full Stack',
    'DevOps',
    'Machine Learning',
    'Data Science'
  ];
  
  // Resource types
  static const List<String> resourceTypes = [
    'Resume',
    'Cover Letter',
    'LinkedIn Profile',
    'Portfolio',
    'GitHub Profile',
    'Email Template',
    'Message Template',
    'Reference',
    'Certificate',
    'Other'
  ];
  
  // Validation constants
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;
  static const int maxDescriptionLength = 500;
  static const int maxNotesLength = 1000;
  
  // Network constants
  static const int connectionTimeout = 30; // seconds
  static const int receiveTimeout = 30; // seconds
  static const int maxRetries = 3;
  
  // Feature flags (for future use)
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;
  static const bool enableCloudSync = false;
}