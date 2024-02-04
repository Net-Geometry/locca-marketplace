abstract class FavouriteServiceInterface {
  Future<dynamic> getFavouriteList();
  Future<dynamic> addFavouriteList(int? id, bool isStore);
  Future<dynamic> removeFavouriteList(int? id, bool isStore);
}