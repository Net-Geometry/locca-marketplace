import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
import 'package:sixam_mart/common/widgets/custom_tool_tip_widget.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/taxi_module/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../../../util/styles.dart';

class BillDetailsWidget extends StatelessWidget {
  final double tripCost;
  final double tripDiscountCost;
  final double couponDiscountCost;
  final double subtotal;
  final double vat;
  final double serviceFee;
  final bool isCompleted;
  final bool? taxInclude;
  final double? taxPercent;
  const BillDetailsWidget({
    super.key, required this.tripCost, required this.tripDiscountCost, required this.couponDiscountCost,
    required this.subtotal, required this.vat, required this.serviceFee, this.isCompleted = false,
    this.taxInclude = false, this.taxPercent = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Dimensions.paddingSizeSmall, crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          !isCompleted ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Text('bill_details'.tr, style: robotoBold.copyWith(fontSize: 14)),

            CustomToolTip(
              message: 'taxi_bill_info'.tr,
              preferredDirection: AxisDirection.up,
              child: Icon(Icons.info, size: 18, color: Theme.of(context).primaryColor),
            ),

          ]) : Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
            child: Text('trip_cost_info'.tr, style: robotoBold),
          ),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('trip_cost'.tr, style: robotoRegular),
            Text(PriceConverter.convertPrice(tripCost), style: robotoRegular, textDirection: TextDirection.ltr),
          ]),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('trip_discount'.tr, style: robotoRegular),
            Text('- ${PriceConverter.convertPrice(tripDiscountCost)}', style: robotoRegular, textDirection: TextDirection.ltr),
          ]),

          if(couponDiscountCost > 0)
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('coupon_discount'.tr, style: robotoRegular),
            Text('- ${PriceConverter.convertPrice(couponDiscountCost)}', style: robotoRegular, textDirection: TextDirection.ltr),
          ]),

          const Divider(),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('subtotal'.tr, style: robotoRegular),
            Text(PriceConverter.convertPrice(subtotal), style: robotoRegular, textDirection: TextDirection.ltr),
          ]),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Row(mainAxisSize: MainAxisSize.min, children: [
              Text('vat'.tr, style: robotoRegular),
              Text(' (${taxInclude! ? '${'included'.tr} $taxPercent%' : '$taxPercent%'})', style: robotoRegular),
            ]),

            Text(' ${PriceConverter.convertPrice(/*taxInclude! ? 0 :*/ vat)}', style: robotoRegular, textDirection: TextDirection.ltr),
          ]),

          // Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          //   Row(mainAxisSize: MainAxisSize.min, spacing: Dimensions.paddingSizeExtraSmall, children: [
          //     Text('service_fee'.tr, style: robotoRegular),
          //     const Icon(Icons.info_outline, size: 14),
          //   ]),
          //
          //   Text(PriceConverter.convertPrice(serviceFee), style: robotoRegular, textDirection: TextDirection.ltr),
          // ]),

          if(Get.find<SplashController>().configModel!.additionalChargeStatus!)
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(Get.find<SplashController>().configModel!.additionalChargeName!, style: robotoRegular),
            Text(
              '+ ${PriceConverter.convertPrice(serviceFee)}',
              style: robotoRegular, textDirection: TextDirection.ltr,
            ),
          ]),


    ]);
  }
}
