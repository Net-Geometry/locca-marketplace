import 'package:get/get.dart';
import 'package:sixam_mart/features/dashboard/domain/services/dashboard_service_interface.dart';

class DashboardController extends GetxController implements GetxService {
  final DashboardServiceInterface dashboardServiceInterface;
  DashboardController({required this.dashboardServiceInterface});

}