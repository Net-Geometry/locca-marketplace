import 'package:get/get.dart';
import 'package:sixam_mart/features/store/domain/services/store_service_interface.dart';

class StoreController extends GetxController implements GetxService {
  final StoreServiceInterface shopServiceInterface;

  StoreController({required this.shopServiceInterface});

}