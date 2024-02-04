import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class BannerRepositoryInterface implements RepositoryInterface {
  Future<dynamic> getBannerList();
  Future<dynamic> getTaxiBannerList();
  Future<dynamic> getFeaturedBannerList();
  Future<dynamic> getParcelOtherBannerList();
  Future<dynamic> getPromotionalBanner();
}