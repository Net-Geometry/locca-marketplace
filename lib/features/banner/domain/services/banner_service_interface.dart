import 'package:sixam_mart/data/model/response/banner_model.dart';
import 'package:sixam_mart/data/model/response/others_banner_model.dart';
import 'package:sixam_mart/data/model/response/promotional_banner_model.dart';

abstract class BannerServiceInterface {
  Future<BannerModel?> getBannerList();
  Future<BannerModel?> getTaxiBannerList();
  Future<BannerModel?> getFeaturedBannerList();
  Future<ParcelOtherBannerModel?> getParcelOtherBannerList();
  Future<PromotionalBanner?> getPromotionalBannerList();
  List<int?> moduleIdList();
}
