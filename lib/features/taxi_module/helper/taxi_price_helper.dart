import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';

class TaxiPriceHelper {

  static double calculateTripCost(List<Carts> cartList, UserData userData) {
    double tripCost = 0;
    String rentalType = userData.rentalType!;
    double distanceOrHour = rentalType == 'hourly' ? userData.estimatedHours??1 : userData.distance??1;
    if(cartList.isEmpty) {
      return tripCost;
    }

    for (Carts cart in cartList) {
      double p = 0;
      if(rentalType == 'hourly') {
        p = cart.vehicle!.hourlyPrice! * cart.quantity!;
      } else {
        p = cart.vehicle!.distancePrice! * cart.quantity!;
      }
      tripCost = tripCost + p;
    }
    tripCost = tripCost * distanceOrHour;
    return tripCost;
  }

  static double calculateDiscountCost(List<Carts> cartList, UserData userData) {
    double tripDiscountCost = 0;
    double discountPrice = 0;
    String discountType = '';
    String rentalType = userData.rentalType!;
    double distanceOrHour = rentalType == 'hourly' ? userData.estimatedHours??1 : userData.distance??1;
    if(cartList.isEmpty) {
      return tripDiscountCost;
    }

    for (Carts cart in cartList) {
      double p = 0;
      if(cart.provider!.discount != null) {
        discountPrice = cart.provider!.discount!.discount!;
        discountType = cart.provider!.discount!.discountType!;
      } else {
        discountPrice = cart.vehicle!.discountPrice!;
        discountType = cart.vehicle!.discountType!;
      }

      if(rentalType == 'hourly') {
        p = PriceConverter.calculation(cart.vehicle!.hourlyPrice!, discountPrice, discountType, discountType == 'amount' ? 1 : cart.quantity!);
      } else {
        p = PriceConverter.calculation(cart.vehicle!.distancePrice!, discountPrice, discountType, discountType == 'amount' ? 1 : cart.quantity!);
      }
      tripDiscountCost = tripDiscountCost + p;
    }

    tripDiscountCost = tripDiscountCost * (discountType == 'amount' ? 1 : distanceOrHour);

    if(cartList[0].provider!.discount != null && cartList[0].provider!.discount!.maxDiscount! < tripDiscountCost) {
      tripDiscountCost = cartList[0].provider!.discount!.maxDiscount!;
    }
    if(tripDiscountCost > 0) {
      return tripDiscountCost;
    } else {
      return 0;
    }
  }


}