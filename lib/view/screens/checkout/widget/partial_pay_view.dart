import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
class PartialPayView extends StatelessWidget {
  final double totalPrice;
  const PartialPayView({Key? key, required this.totalPrice}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderController>(
      builder: (orderController) {
        return Get.find<SplashController>().configModel!.partialPaymentStatus ?? true
        && (Get.find<UserController>().userInfoModel!.walletBalance! < totalPrice) ? Container(
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).primaryColor, width: 0.5),
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          ),
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: Stack(children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                'do_you_want_to_use_now'.tr,
                style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeLarge),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Text(
                'your_wallet_balance_is'.tr,
                style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(
                  PriceConverter.convertPrice(Get.find<UserController>().userInfoModel!.walletBalance!),
                  style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Theme.of(context).primaryColor),
                ),

                CustomButton(
                  width: 100,
                  buttonText: orderController.isPartialPay ? 'remove'.tr : 'use'.tr,
                  color: orderController.isPartialPay ? Theme.of(context).disabledColor : Theme.of(context).primaryColor,
                  onPressed: () {
                    orderController.changePartialPayment();
                  },
                )
              ]),
            ]),

            orderController.isPartialPay ? Positioned(
              top: 0, right: 0,
              child: Container(
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green),
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                child: const Icon(Icons.check, color: Colors.white, size: 18),
              ),
            ) : const SizedBox(),
          ]),
        ) : const SizedBox();
      }
    );
  }
}
