import 'package:get/get.dart';
import 'package:sixam_mart/features/item/domain/repositories/item_repository_interface.dart';
import 'package:sixam_mart/features/item/domain/services/item_service_interface.dart';

class ItemService implements ItemServiceInterface {
  final ItemRepositoryInterface itemRepositoryInterface;
  ItemService({required this.itemRepositoryInterface});

  @override
  Future<Response> getPopularItemList(String type) async {
    return await itemRepositoryInterface.getPopularItemList(type);
  }

  @override
  Future<Response> getReviewedItemList(String type) async {
    return await itemRepositoryInterface.getReviewedItemList(type);
  }

  @override
  Future<Response> getFeaturedCategoriesItemList() async {
    return await itemRepositoryInterface.getFeaturedCategoriesItemList();
  }

  @override
  Future<Response> getRecommendedItemList(String type) async {
    return await itemRepositoryInterface.getRecommendedItemList(type);
  }

  @override
  Future<Response> getDiscountedItemList() async {
    return await itemRepositoryInterface.getDiscountedItemList();
  }

  @override
  Future<Response> getItemDetails(int? itemID) async {
    return await itemRepositoryInterface.getItemDetails(itemID);
  }

  @override
  Future<Response> getBasicMedicine() async {
    return await itemRepositoryInterface.getBasicMedicine();
  }

  @override
  Future<Response> getCommonConditions() async {
    return await itemRepositoryInterface.getCommonConditions();
  }

  @override
  Future<Response> getConditionsWiseItem(int id) async {
    return await itemRepositoryInterface.getConditionsWiseItem(id);
  }

}