import 'package:get/get.dart';
import 'package:sixam_mart/features/category/domain/reposotories/category_repository_interface.dart';
import 'package:sixam_mart/features/category/domain/services/category_service_interface.dart';

class CategoryService implements CategoryServiceInterface {
  final CategoryRepositoryInterface categoryRepositoryInterface;
  CategoryService({required this.categoryRepositoryInterface});

  @override
  Future<Response> getCategoryList(bool allCategory) async {
    return await categoryRepositoryInterface.getCategoryList(allCategory);
  }

  @override
  Future<Response> getSubCategoryList(String? parentID) async {
    return await categoryRepositoryInterface.getSubCategoryList(parentID);
  }

  @override
  Future<Response> getCategoryItemList(String? categoryID, int offset, String type) async {
    return await categoryRepositoryInterface.getCategoryItemList(categoryID, offset, type);
  }

  @override
  Future<Response> getCategoryStoreList(String? categoryID, int offset, String type) async {
    return await categoryRepositoryInterface.getCategoryStoreList(categoryID, offset, type);
  }

  @override
  Future<Response> getSearchData(String? query, String? categoryID, bool isStore, String type) async {
    return await categoryRepositoryInterface.getSearchData(query, categoryID, isStore, type);
  }

  @override
  Future<Response> saveUserInterests(List<int?> interests) async {
    return await categoryRepositoryInterface.saveUserInterests(interests);
  }

}