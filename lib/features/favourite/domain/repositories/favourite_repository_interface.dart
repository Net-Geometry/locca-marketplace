import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class FavouriteRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getFavouriteList();
  Future<dynamic> addFavouriteList(int? id, bool isStore);
  Future<dynamic> removeFavouriteList(int? id, bool isStore);
}