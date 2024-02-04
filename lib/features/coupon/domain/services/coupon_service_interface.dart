abstract class CouponServiceInterface{
  Future<dynamic> getCouponList();
  Future<dynamic> getTaxiCouponList();
  Future<dynamic> applyCoupon(String couponCode, int? storeID);
  Future<dynamic> applyTaxiCoupon(String couponCode, int? providerId);
}