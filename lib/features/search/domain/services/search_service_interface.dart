abstract class SearchServiceInterface {
  Future<dynamic> getSearchData(String? query, bool isStore);
  Future<dynamic> getSuggestedItems();
  Future<bool> saveSearchHistory(List<String> searchHistories);
  List<String> getSearchAddress();
  Future<bool> clearSearchHistory();
}