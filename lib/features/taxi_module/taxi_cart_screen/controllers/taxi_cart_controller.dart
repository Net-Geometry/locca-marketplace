
import 'package:get/get.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/services/taxi_cart_service_interface.dart';

class TaxiCartController extends GetxController implements GetxService {
  final TaxiCartServiceInterface taxiCartServiceInterface;

  TaxiCartController({required this.taxiCartServiceInterface});

  Future<bool> getCarCartList() async {
    return true;
  }

}