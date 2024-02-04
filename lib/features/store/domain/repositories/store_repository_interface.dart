import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class StoreRepositoryInterface extends RepositoryInterface {
  Future<dynamic> getStoreList(int offset, String filterBy);
  Future<dynamic> getPopularStoreList(String type);
  Future<dynamic> getLatestStoreList(String type);
  Future<dynamic> getFeaturedStoreList();
  Future<dynamic> getVisitAgainStoreList();
  Future<dynamic> getStoreDetails(String storeID, bool fromCart, String slug, String languageCode, ModuleModel? module, int? cacheModuleId, int? moduleId);
  Future<dynamic> getStoreItemList(int? storeID, int offset, int? categoryID, String type);
  Future<dynamic> getStoreSearchItemList(String searchText, String? storeID, int offset, String type, int? categoryID);
  Future<dynamic> getStoreRecommendedItemList(int? storeId);
  Future<dynamic> getCartStoreSuggestedItemList(int? storeId, String languageCode, ModuleModel? module, int? cacheModuleId, int? moduleId);
  Future<dynamic> getStoreBannerList(int? storeId);
  Future<dynamic> getRecommendedStoreList();
}