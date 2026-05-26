class AppConfig {
  static const String appName = 'BookingYard';
  static const String appVersion = '1.0.0';
  static const String apiBaseUrl = 'https://api.bookingyard.com/v1'; // Placeholder base URL
  
  // Environment setups (can be expanded for dev/staging/prod)
  static const bool isProduction = false;
  static const bool enableLogs = true;
  
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
