abstract class BannerServiceInterface {
  Future<dynamic> getBannerList();
  Future<dynamic> getTaxiBannerList();
  Future<dynamic> getFeaturedBannerList();
  Future<dynamic> getParcelOtherBannerList();
  Future<dynamic> getPromotionalBannerList();
  List<int?> moduleIdList();
}
