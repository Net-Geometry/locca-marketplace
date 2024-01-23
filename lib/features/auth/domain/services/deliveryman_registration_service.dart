import 'package:sixam_mart/features/auth/domain/reposotories/deliveryman_registration_repo_interface.dart';
import 'package:sixam_mart/features/auth/domain/services/deliveryman_registration_service_interface.dart';

class DeliverymanRegistrationService implements DeliverymanRegistrationServiceInterface{
  final DeliverymanRegistrationRepoInterface deliverymanRegistrationRepoInterface;
  DeliverymanRegistrationService({required this.deliverymanRegistrationRepoInterface});

}