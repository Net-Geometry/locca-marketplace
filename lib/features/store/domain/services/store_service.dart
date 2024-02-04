import 'package:get/get.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/features/store/domain/repositories/store_repository_interface.dart';
import 'package:sixam_mart/features/store/domain/services/store_service_interface.dart';

class StoreService implements StoreServiceInterface {
  final StoreRepositoryInterface storeRepositoryInterface;
  StoreService({required this.storeRepositoryInterface});

  @override
  Future<Response> getStoreList(int offset, String filterBy) async {
    return await storeRepositoryInterface.getStoreList(offset, filterBy);
  }

  @override
  Future<Response> getPopularStoreList(String type) async {
    return await storeRepositoryInterface.getPopularStoreList(type);
  }

  @override
  Future<Response> getLatestStoreList(String type) async {
    return await storeRepositoryInterface.getLatestStoreList(type);
  }

  @override
  Future<Response> getFeaturedStoreList() async {
    return await storeRepositoryInterface.getFeaturedStoreList();
  }

  @override
  Future<Response> getVisitAgainStoreList() async {
    return await storeRepositoryInterface.getVisitAgainStoreList();
  }

  @override
  Future<Response> getStoreDetails(String storeID, bool fromCart, String slug, String languageCode, ModuleModel? module, int? cacheModuleId, int? moduleId) async {
    return await storeRepositoryInterface.getStoreDetails(storeID, fromCart, slug, languageCode, module, cacheModuleId, moduleId);
  }

  @override
  Future<Response> getStoreItemList(int? storeID, int offset, int? categoryID, String type) async {
    return await storeRepositoryInterface.getStoreItemList(storeID, offset, categoryID, type);
  }

  @override
  Future<Response> getStoreSearchItemList(String searchText, String? storeID, int offset, String type, int? categoryID) async {
    return await storeRepositoryInterface.getStoreSearchItemList(searchText, storeID, offset, type, categoryID);
  }

  @override
  Future<Response> getStoreRecommendedItemList(int? storeId) async {
    return await storeRepositoryInterface.getStoreRecommendedItemList(storeId);
  }

  @override
  Future<Response> getCartStoreSuggestedItemList(int? storeId, String languageCode, ModuleModel? module, int? cacheModuleId, int? moduleId) async {
    return await storeRepositoryInterface.getCartStoreSuggestedItemList(storeId, languageCode, module, cacheModuleId, moduleId);
  }

  @override
  Future<Response> getStoreBannerList(int? storeId) async {
    return await storeRepositoryInterface.getStoreBannerList(storeId);
  }

  @override
  Future<Response> getRecommendedStoreList() async {
    return await storeRepositoryInterface.getRecommendedStoreList();
  }

}