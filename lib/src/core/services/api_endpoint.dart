class ApiEndpoint {
  static const String baseUrl = 'http://192.168.0.126:9099';

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';

  // Food
  static const String foodList = '/foods';
  static const String foodAction = '/foods/{id}';

  // Category
  static const String categoryList = '/categories';
  static const String categoryAction = '/categories/{id}';

  // Order
  static const String orderList = '/orders';
  static const String orderAction = '/orders/{id}';

  // Dashboard
  static const String dashboardStats = '/dashboard/stats';
  static const String activeOrders = '/orders/active';

  // Profile
  static const String getProfile = '/profile';
  static const String updateProfile = '/profile/update';

  // Notifications
  static const String notifications = '/notifications';
}
