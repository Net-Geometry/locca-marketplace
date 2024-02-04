import 'package:get/get.dart';
import 'package:sixam_mart/features/search/domain/repositories/search_repository_interface.dart';
import 'package:sixam_mart/features/search/domain/services/search_service_interface.dart';

class SearchService implements SearchServiceInterface {
  final SearchRepositoryInterface searchRepositoryInterface;
  SearchService({required this.searchRepositoryInterface});

  @override
  Future<Response> getSearchData(String? query, bool isStore) async {
    return await searchRepositoryInterface.getSearchData(query, isStore);
  }

  @override
  Future<Response> getSuggestedItems() async {
    return await searchRepositoryInterface.getSuggestedItems();
  }

  @override
  Future<bool> saveSearchHistory(List<String> searchHistories) async {
    return await searchRepositoryInterface.saveSearchHistory(searchHistories);
  }

  @override
  List<String> getSearchAddress() {
    return searchRepositoryInterface.getSearchAddress();
  }

  @override
  Future<bool> clearSearchHistory() async {
    return await searchRepositoryInterface.clearSearchHistory();
  }

}