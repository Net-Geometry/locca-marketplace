import 'package:get/get.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/coupon/domain/reposotories/coupon_repository_interface.dart';
import 'package:sixam_mart/util/app_constants.dart';

class CouponRepository implements CouponRepositoryInterface {
  final ApiClient apiClient;
  CouponRepository({required this.apiClient});

  @override
  Future<Response> getCouponList() async {
    return await apiClient.getData(AppConstants.couponUri);
  }

  @override
  Future<Response> getTaxiCouponList() async {
    return await apiClient.getData(AppConstants.taxiCouponUri);
  }

  @override
  Future<Response> applyCoupon(String couponCode, int? storeID) async {
    return await apiClient.getData('${AppConstants.couponApplyUri}$couponCode&store_id=$storeID');
  }

  @override
  Future<Response> applyTaxiCoupon(String couponCode, int? providerId) async {
    return await apiClient.getData('${AppConstants.taxiCouponApplyUri}$couponCode&provider_id=$providerId');
  }

  @override
  Future add(value) {
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    throw UnimplementedError();
  }

  @override
  Future get(String? id) {
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    throw UnimplementedError();
  }

}