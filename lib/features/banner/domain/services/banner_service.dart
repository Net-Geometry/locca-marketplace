import 'package:get/get.dart';
import 'package:sixam_mart/features/banner/domain/repositories/banner_repository_interface.dart';
import 'package:sixam_mart/features/banner/domain/services/banner_service_interface.dart';

class BannerService implements BannerServiceInterface {
  final BannerRepositoryInterface bannerRepositoryInterface;
  BannerService({required this.bannerRepositoryInterface});

  @override
  Future<Response> getBannerList() async {
    return await bannerRepositoryInterface.getBannerList();
  }

  @override
  Future<Response> getTaxiBannerList() async {
    return await bannerRepositoryInterface.getTaxiBannerList();
  }

  @override
  Future<Response> getFeaturedBannerList() async {
    return await bannerRepositoryInterface.getFeaturedBannerList();
  }

  @override
  Future<Response> getParcelOtherBannerList() async {
    return await bannerRepositoryInterface.getParcelOtherBannerList();
  }

  @override
  Future<Response> getPromotionalBanner() async {
    return await bannerRepositoryInterface.getPromotionalBanner();
  }

}