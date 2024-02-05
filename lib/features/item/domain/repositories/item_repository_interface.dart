import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class ItemRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getPopularItemList(String type);
  Future<dynamic> getReviewedItemList(String type);
  Future<dynamic> getFeaturedCategoriesItemList();
  Future<dynamic> getRecommendedItemList(String type);
  Future<dynamic> getDiscountedItemList();
  Future<dynamic> getItemDetails(int? itemID);
  Future<dynamic> getBasicMedicine();
  Future<dynamic> getCommonConditions();
  Future<dynamic> getConditionsWiseItem(int id);
}