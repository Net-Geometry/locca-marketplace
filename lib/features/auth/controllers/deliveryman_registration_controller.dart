import 'package:get/get.dart';
import 'package:sixam_mart/features/auth/domain/services/deliveryman_registration_service_interface.dart';

class DeliverymanRegistrationController extends GetxController implements GetxService {
  final DeliverymanRegistrationServiceInterface deliverymanRegistrationServiceInterface;

  DeliverymanRegistrationController({required this.deliverymanRegistrationServiceInterface});

}