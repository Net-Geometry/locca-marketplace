import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class CategoryRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getCategoryList(bool allCategory);
  Future<dynamic> getSubCategoryList(String? parentID);
  Future<dynamic> getCategoryItemList(String? categoryID, int offset, String type);
  Future<dynamic> getCategoryStoreList(String? categoryID, int offset, String type);
  Future<dynamic> getSearchData(String? query, String? categoryID, bool isStore, String type);
  Future<dynamic> saveUserInterests(List<int?> interests);
}