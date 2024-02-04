import 'package:get/get.dart';
import 'package:sixam_mart/features/coupon/domain/reposotories/coupon_repository_interface.dart';
import 'package:sixam_mart/features/coupon/domain/services/coupon_service_interface.dart';

class CouponService implements CouponServiceInterface{
  final CouponRepositoryInterface couponRepositoryInterface;
  CouponService({required this.couponRepositoryInterface});

  @override
  Future<Response> getCouponList() async {
    return await couponRepositoryInterface.getCouponList();
  }

  @override
  Future<Response> getTaxiCouponList() async {
    return await couponRepositoryInterface.getTaxiCouponList();
  }

  @override
  Future<Response> applyCoupon(String couponCode, int? storeID) async {
    return await couponRepositoryInterface.applyCoupon(couponCode, storeID);
  }

  @override
  Future<Response> applyTaxiCoupon(String couponCode, int? providerId) async {
    return await couponRepositoryInterface.applyTaxiCoupon(couponCode, providerId);
  }

}