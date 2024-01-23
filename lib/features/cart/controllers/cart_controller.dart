import 'package:get/get.dart';
import 'package:sixam_mart/features/cart/domain/services/cart_service_interface.dart';

class CartController extends GetxController implements GetxService {
  final CartServiceInterface cartServiceInterface;

  CartController({required this.cartServiceInterface});


}