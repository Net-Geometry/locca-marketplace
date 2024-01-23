import 'package:get/get.dart';
import 'package:sixam_mart/features/loyalty/domain/services/loyalty_service_interface.dart';

class LoyaltyController extends GetxController implements GetxService {
  final LoyaltyServiceInterface loyaltyServiceInterface;

  LoyaltyController({required this.loyaltyServiceInterface});

}