import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class CouponRepositoryInterface extends RepositoryInterface{
  Future<dynamic> getCouponList();
  Future<dynamic> getTaxiCouponList();
  Future<dynamic> applyCoupon(String couponCode, int? storeID);
  Future<dynamic> applyTaxiCoupon(String couponCode, int? providerId);
}