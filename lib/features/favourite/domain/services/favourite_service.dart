import 'package:get/get.dart';
import 'package:sixam_mart/features/favourite/domain/repositories/favourite_repository_interface.dart';
import 'package:sixam_mart/features/favourite/domain/services/favourite_service_interface.dart';

class FavouriteService implements FavouriteServiceInterface {
  final FavouriteRepositoryInterface favouriteRepositoryInterface;
  FavouriteService({required this.favouriteRepositoryInterface});

  @override
  Future<Response> getFavouriteList() async {
    return await favouriteRepositoryInterface.getFavouriteList();
  }

  @override
  Future<Response> addFavouriteList(int? id, bool isStore) async {
    return await favouriteRepositoryInterface.addFavouriteList(id, isStore);
  }

  @override
  Future<Response> removeFavouriteList(int? id, bool isStore) async {
    return await favouriteRepositoryInterface.removeFavouriteList(id, isStore);
  }

}