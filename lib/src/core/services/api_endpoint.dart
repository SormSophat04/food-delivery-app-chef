class ApiEndpoint {
  static const String baseUrl = 'http://192.168.0.126:9099';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';

  // Food
  static const String foodList = '/foods';
  static const String addFood = '/foods/add';
  static const String updateFood = '/foods/update';
  static const String deleteFood = '/foods/delete';

  // Dashboard
  static const String dashboardStats = '/dashboard/stats';
  static const String activeOrders = '/orders/active';

  // Profile
  static const String getProfile = '/profile';
  static const String updateProfile = '/profile/update';

  // Notifications
  static const String notifications = '/notifications';
}
