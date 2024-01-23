import 'package:get/get.dart';
import 'package:sixam_mart/features/auth/domain/services/restaurant_registration_service_interface.dart';

class RestaurantRegistrationController extends GetxController implements GetxService {
  final RestaurantRegistrationServiceInterface restaurantRegistrationServiceInterface;

  RestaurantRegistrationController({required this.restaurantRegistrationServiceInterface});

}