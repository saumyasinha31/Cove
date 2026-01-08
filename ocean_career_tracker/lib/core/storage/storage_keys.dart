/// Storage keys used throughout the application
/// This centralizes all storage keys to avoid conflicts and typos
class StorageKeys {
  // Dashboard keys
  static const String dashboardData = 'dashboard_data';
  static const String dailyProgress = 'daily_progress_';
  
  // Calendar keys
  static const String dayEntries = 'day_entries';
  static const String calendarData = 'calendar_data_';
  
  // Development keys
  static const String developmentActivities = 'development_activities';
  static const String backendProgress = 'backend_progress';
  static const String frontendProgress = 'frontend_progress';
  static const String androidProgress = 'android_progress';
  
  // Projects keys
  static const String projects = 'projects';
  static const String projectsData = 'projects_data';
  
  // Learning keys
  static const String learningTopics = 'learning_topics';
  static const String systemDesignProgress = 'system_design_progress';
  static const String osProgress = 'os_progress';
  static const String cnProgress = 'cn_progress';
  static const String dbmsProgress = 'dbms_progress';
  
  // DSA keys
  static const String dsaProblems = 'dsa_problems';
  static const String dsaContests = 'dsa_contests';
  static const String dsaRatingHistory = 'dsa_rating_history';
  static const String dsaTheoryTopics = 'dsa_theory_topics';
  
  // Interview Questions keys
  static const String interviewQuestions = 'interview_questions';
  static const String technicalQuestions = 'technical_questions';
  static const String behavioralQuestions = 'behavioral_questions';
  static const String systemDesignQuestions = 'system_design_questions';
  
  // Job Applications keys
  static const String jobApplications = 'job_applications';
  static const String applicationsByStatus = 'applications_by_status';
  
  // Resources Vault keys
  static const String resources = 'resources';
  static const String resumeLink = 'resume_link';
  static const String linkedinProfile = 'linkedin_profile';
  static const String portfolioLink = 'portfolio_link';
  static const String githubProfile = 'github_profile';
  static const String emailTemplates = 'email_templates';
  static const String messageTemplates = 'message_templates';
  
  // App settings keys
  static const String appSettings = 'app_settings';
  static const String themeMode = 'theme_mode';
  static const String firstLaunch = 'first_launch';
  static const String lastBackupDate = 'last_backup_date';
  
  /// Generate a date-specific key
  static String dateKey(String baseKey, DateTime date) {
    return '${baseKey}_${date.toIso8601String().split('T')[0]}';
  }
  
  /// Generate a user-specific key (for future multi-user support)
  static String userKey(String baseKey, String userId) {
    return '${baseKey}_$userId';
  }
}