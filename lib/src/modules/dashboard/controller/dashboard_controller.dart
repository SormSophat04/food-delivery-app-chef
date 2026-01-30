import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Observables for Stats
  final runningOrders = 20.obs;
  final orderRequests = 05.obs;
  final totalRevenue = 2241.0.obs;

  // Selected values for Dropdowns
  final selectedLocation = 'Halal Lab office'.obs;
  final revenueTimeframe = 'Daily'.obs;

  // Sample Data for Revenue Chart (y-axis values)
  final revenueData = <double>[1.0, 3.0, 2.0, 6.0, 2.5, 4.0, 6.0, 4.5, 7.0].obs;
}
