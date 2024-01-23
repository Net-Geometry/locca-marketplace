import 'package:sixam_mart/features/auth/domain/reposotories/restaurant_registration_repo_interface.dart';
import 'package:sixam_mart/features/auth/domain/services/restaurant_registration_service_interface.dart';

class RestaurantRegistrationService implements RestaurantRegistrationServiceInterface {
  final RestaurantRegistrationRepoInterface restaurantRegistrationRepoInterface;

  RestaurantRegistrationService({required this.restaurantRegistrationRepoInterface});

}