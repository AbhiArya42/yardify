class ApiEndpoints {
  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  
  // Feature-specific endpoints
  static const String exploreBackyards = '/explore/backyards';
  static const String expenses = '/expenses/groups';
  static const String trendingServices = '/services/trending';
  static const String userProfile = '/user/profile';
  static const String notifications = '/user/notifications';
  static const String bookings = '/bookings';
}
