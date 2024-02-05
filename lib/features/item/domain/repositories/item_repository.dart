import 'package:get/get.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/item/domain/repositories/item_repository_interface.dart';
import 'package:sixam_mart/util/app_constants.dart';

class ItemRepository implements ItemRepositoryInterface {
  final ApiClient apiClient;
  ItemRepository({required this.apiClient});

  @override
  Future<Response> getPopularItemList(String type) async {
    return await apiClient.getData('${AppConstants.popularItemUri}?type=$type');
  }

  @override
  Future<Response> getReviewedItemList(String type) async {
    return await apiClient.getData('${AppConstants.reviewedItemUri}?type=$type');
  }

  @override
  Future<Response> getFeaturedCategoriesItemList() async {
    return await apiClient.getData('${AppConstants.featuredCategoriesItemsUri}?limit=30&offset=1');
  }

  @override
  Future<Response> getRecommendedItemList(String type) async {
    return await apiClient.getData('${AppConstants.recommendedItemsUri}$type&limit=30');
  }

  @override
  Future<Response> getDiscountedItemList() async {
    return await apiClient.getData('${AppConstants.discountedItemsUri}?offset=1&limit=50');
  }

  @override
  Future<Response> getItemDetails(int? itemID) async {
    return apiClient.getData('${AppConstants.itemDetailsUri}$itemID');
  }

  @override
  Future<Response> getBasicMedicine() async {
    return apiClient.getData('${AppConstants.basicMedicineUri}?offset=1&limit=50');
  }

  @override
  Future<Response> getCommonConditions() async {
    return apiClient.getData(AppConstants.commonConditionUri);
  }

  @override
  Future<Response> getConditionsWiseItem(int id) async {
    return apiClient.getData('${AppConstants.conditionWiseItemUri}$id?limit=15&offset=1');
  }

  @override
  Future add(value) {
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    throw UnimplementedError();
  }

  @override
  Future get(String? id) {
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    throw UnimplementedError();
  }

}