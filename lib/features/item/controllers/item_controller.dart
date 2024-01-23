import 'package:get/get.dart';
import 'package:sixam_mart/features/item/domain/services/item_service_interface.dart';

class ItemController extends GetxController implements GetxService {
  final ItemServiceInterface productServiceInterface;
  ItemController({required this.productServiceInterface});

}
