import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/coupon_controller.dart';
import 'package:sixam_mart/controller/localization_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

class CouponCard extends StatelessWidget {
  final CouponController couponController;
  final int index;
  const CouponCard({Key? key, required this.couponController, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Stack(children: [

      Container(
        decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.1), blurRadius: 10)]
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          child: Transform.rotate(
            angle: Get.find<LocalizationController>().isLtr ? 0 : pi,
            child: Image.asset(
              Images.couponBg,
              height: ResponsiveHelper.isMobilePhone() ? 120 : 140, width: size.width,
              color: Theme.of(context).cardColor, fit: BoxFit.cover,
            ),
          ),
        ),
      ),

      Container(
        height: ResponsiveHelper.isMobilePhone() ? 120 : 140,
        alignment: Alignment.center,
        child: Row(children: [

          SizedBox(
            width: ResponsiveHelper.isDesktop(context) ? 150 : size.width * 0.25,
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Image.asset(
                couponController.couponList![index].discountType == 'percent' ? Images.percentCouponOffer : couponController.couponList![index].couponType
                    == 'free_delivery' ? Images.freeDelivery : Images.money,
                height: 25, width: 25,
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              Text(
                '${couponController.couponList![index].discount}${couponController.couponList![index].discountType == 'percent' ? '%'
                    : Get.find<SplashController>().configModel!.currencySymbol} off',
                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              couponController.couponList![index].store == null ?  Flexible(child: Text(
                couponController.couponList![index].couponType == 'store_wise' ?
                '${'on'.tr} ${couponController.couponList![index].data}' : 'on_all_store'.tr,
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              )) : Flexible(child: Text(
                couponController.couponList![index].couponType == 'default' ?
                '${couponController.couponList![index].store!.name}' : '',
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),
                maxLines: 1, overflow: TextOverflow.ellipsis,
              )),
            ]),
          ),

          const SizedBox(width: 40),

          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [

              Text(
                '${couponController.couponList![index].title}',
                style: robotoRegular,
                maxLines: 1, overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              Row(children: [
                Text(
                  '${'valid_until'.tr} ',
                  style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                Text(
                  couponController.couponList![index].expireDate!,
                  style: robotoMedium.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                ),
              ]),

              // Row(children: [
              //   Text(
              //     '${'type'.tr}:',
              //     style: robotoRegular.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall),
              //     maxLines: 1, overflow: TextOverflow.ellipsis,
              //   ),
              //   const SizedBox(width: Dimensions.paddingSizeExtraSmall),
              //   couponController.couponList![index].store == null ?  Flexible(child: Text(
              //     '${couponController.couponList![index].couponType!.tr}${couponController.couponList![index].couponType
              //         == 'store_wise' ? ' (${couponController.couponList![index].data})' : ''}',
              //     style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall),
              //     maxLines: 1, overflow: TextOverflow.ellipsis,
              //   )) : const SizedBox(),
              //
              //   couponController.couponList![index].store != null ? Flexible(child: Text(
              //     '${couponController.couponList![index].couponType!.tr} (${couponController.couponList![index].store!.name})',
              //     style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall),
              //     maxLines: 2, overflow: TextOverflow.ellipsis,
              //   )) : const SizedBox(),
              // ]),

              Row(children: [
                Text(
                  '${'min_purchase'.tr} ',
                  style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                Text(
                  PriceConverter.convertPrice(couponController.couponList![index].minPurchase),
                  style: robotoMedium.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
                  maxLines: 1, overflow: TextOverflow.ellipsis, textDirection: TextDirection.ltr,
                ),
              ]),

              // Row(children: [
              //   Text(
              //     '${'max_discount'.tr}:',
              //     style: robotoRegular.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall),
              //     maxLines: 1, overflow: TextOverflow.ellipsis,
              //   ),
              //   const SizedBox(width: Dimensions.paddingSizeExtraSmall),
              //   Text(
              //     PriceConverter.convertPrice(couponController.couponList![index].maxDiscount),
              //     style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall),
              //     maxLines: 1, overflow: TextOverflow.ellipsis, textDirection: TextDirection.ltr,
              //   ),
              // ]),

            ]),
          ),

        ]),
      ),

    ]);
  }
}
