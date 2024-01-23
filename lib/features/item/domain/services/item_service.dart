import 'package:sixam_mart/features/item/domain/repositories/item_repository_interface.dart';
import 'package:sixam_mart/features/item/domain/services/item_service_interface.dart';

class ItemService implements ItemServiceInterface {
  final ItemRepositoryInterface productRepositoryInterface;

  ItemService({required this.productRepositoryInterface});

}