class AppConstants {
  // App Info
  static const String appName = 'Mental AI';
  static const String appVersion = '1.0.0';
  
  // API
  static const String baseUrl = 'https://api.mentalai.com';
  static const String apiVersion = 'v1';
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String languageKey = 'selected_language';
  static const String themeKey = 'theme_mode';
  
  // Subscription Plans
  static const String basicPlan = 'basic';
  static const String premiumPlan = 'premium';
  static const String proPlan = 'pro';
  
  // Chat
  static const int maxMessageLength = 1000;
  static const int chatHistoryLimit = 100;
  
  // Booking
  static const int maxBookingDaysAhead = 30;
  static const int minBookingHoursAhead = 2;
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;
  
  // UI
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double defaultElevation = 2.0;
}
