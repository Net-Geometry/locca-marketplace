import 'package:get/get.dart';
import 'package:sixam_mart/features/flash_sale/domain/services/flash_sale_service_interface.dart';

class FlashSaleController extends GetxController implements GetxService {
  final FlashSaleServiceInterface addressServiceInterface;

  FlashSaleController({required this.addressServiceInterface});
}