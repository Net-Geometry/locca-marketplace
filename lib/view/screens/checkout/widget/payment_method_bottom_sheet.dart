import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/screens/checkout/widget/payment_button_new.dart';
class PaymentMethodBottomSheet extends StatefulWidget {
  final bool isCashOnDeliveryActive;
  final bool isDigitalPaymentActive;
  final bool isWalletActive;
  final int? storeId;
  final double totalPrice;
  const PaymentMethodBottomSheet({Key? key, required this.isCashOnDeliveryActive, required this.isDigitalPaymentActive, required this.isWalletActive, required this.storeId, required this.totalPrice}) : super(key: key);

  @override
  State<PaymentMethodBottomSheet> createState() => _PaymentMethodBottomSheetState();
}

class _PaymentMethodBottomSheetState extends State<PaymentMethodBottomSheet> {
  bool canSelectWallet = true;

  @override
  void initState() {
    super.initState();

    double walletBalance = Get.find<UserController>().userInfoModel!.walletBalance!;
    if(walletBalance < widget.totalPrice){
      canSelectWallet = false;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 550,
      margin: EdgeInsets.only(top: GetPlatform.isWeb ? 0 : 30),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: ResponsiveHelper.isMobile(context) ? const BorderRadius.vertical(top: Radius.circular(Dimensions.radiusExtraLarge))
            : const BorderRadius.all(Radius.circular(Dimensions.radiusExtraLarge)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeLarge),
        child: GetBuilder<OrderController>(
          builder: (orderController) {
            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              !ResponsiveHelper.isDesktop(context) ? Align(
                alignment: Alignment.center,
                child: Container(
                  height: 4, width: 35,
                  margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
                  decoration: BoxDecoration(color: Theme.of(context).disabledColor, borderRadius: BorderRadius.circular(10)),
                ),
              ) : const SizedBox(),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              Align(alignment: Alignment.center, child: Text('payment_method'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge))),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              Text('choose_payment_method'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              Text(
                'click_one_of_the_option_below'.tr,
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              Row(children: [
                widget.isCashOnDeliveryActive ? Expanded(
                  child: PaymentButtonNew(
                    icon: Images.codIcon,
                    title: 'cash_on_delivery'.tr,
                    isSelected: orderController.paymentMethodIndex == 0,
                    onTap: () {
                      orderController.setPaymentMethod(0);
                      Get.back();
                    },
                  ),
                ) : const SizedBox(),
                SizedBox(width: widget.isCashOnDeliveryActive ? Dimensions.paddingSizeLarge : 0),

                widget.storeId == null && widget.isWalletActive ? Expanded(
                  child: PaymentButtonNew(
                    icon: Images.wallet,
                    title: 'wallet_payment'.tr,
                    isSelected: orderController.paymentMethodIndex == 2,
                    onTap: () {
                      if(canSelectWallet) {
                        orderController.setPaymentMethod(2);
                        Get.back();
                      }else{
                        showCustomSnackBar('your_wallet_have_not_sufficient_balance'.tr);
                        Get.back();
                      }
                    },
                  ),
                ) : const SizedBox(),

              ]),

              Row(children: [
                Text('pay_via_online'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
                Text('faster_and_secure_way_to_pay_bill'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
              ]),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              ///TODO:   here need to implement..
              ListView.builder(
                itemCount: Get.find<SplashController>().configModel!.paymentMethodList!.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index){
                return Row(children: [
                  Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).cardColor),
                  )
                ]);
              }),

              widget.storeId == null && widget.isDigitalPaymentActive ? PaymentButtonNew(
                icon: Images.digitalPayment,
                title: 'digital_payment'.tr,
                isSelected: orderController.paymentMethodIndex == 1,
                onTap: (){
                  orderController.setPaymentMethod(1);
                  Get.back();
                },
              ) : const SizedBox(),
              SizedBox(height: widget.storeId == null && widget.isDigitalPaymentActive ? Dimensions.paddingSizeSmall : 0),


            ]);
          }
        ),
      ),
    );
  }
}
