import 'package:get/get.dart';
import 'package:sixam_mart/features/checkout/domain/services/checkout_service_interface.dart';

class CheckoutController extends GetxController implements GetxService {
  final CheckoutServiceInterface checkoutServiceInterface;
  CheckoutController({required this.checkoutServiceInterface});

}