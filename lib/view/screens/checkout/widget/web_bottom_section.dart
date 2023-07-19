import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/coupon_controller.dart';
import 'package:sixam_mart/controller/localization_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/data/model/response/config_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/base/image_picker_widget.dart';
import 'package:sixam_mart/view/screens/checkout/widget/condition_check_box.dart';
import 'package:sixam_mart/view/screens/checkout/widget/coupon_bottom_sheet.dart';
import 'package:sixam_mart/view/screens/checkout/widget/partial_pay_view.dart';

class WebBottomSection extends StatelessWidget {
  final OrderController orderController;
  final double total;
  final Module module;
  final double subTotal;
  final double discount;
  final CouponController couponController;
  final bool taxIncluded;
  final double tax;
  final double deliveryCharge;
  final StoreController storeController;
  final LocationController locationController;
  final bool todayClosed;
  final bool tomorrowClosed;
  final double orderAmount;
  final double? maxCodOrderAmount;
  final int? storeId;
  final double? taxPercent;
  final  double price;
  final double addOns;
  Widget ? CheckoutBotton;
  WebBottomSection({Key? key, required this.orderController, required this.total, required this.module, required this.subTotal, required this.discount, required this.couponController, required this.taxIncluded, required this.tax, required this.deliveryCharge, required this.storeController, required this.locationController, required this.todayClosed, required this.tomorrowClosed, required this.orderAmount, this.maxCodOrderAmount, this.storeId, this.taxPercent, required this.price, required this.addOns, this.CheckoutBotton}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool takeAway = orderController.orderType == 'take_away';

    return Container(
      decoration: ResponsiveHelper.isDesktop(context) ? BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
      ) : null,
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
      child: Column(children: [
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeSmall),
            child: Text('order_summary'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
          child: Column(
            children: [
              storeId == null ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(module.addOn! ? 'subtotal'.tr : 'item_price'.tr, style: robotoMedium),
                Text(PriceConverter.convertPrice(subTotal), style: robotoMedium, textDirection: TextDirection.ltr),
              ]) : const SizedBox(),
              SizedBox(height: storeId == null ? Dimensions.paddingSizeSmall : 0),

              storeId == null ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('discount'.tr, style: robotoRegular),
                Text('(-) ${PriceConverter.convertPrice(discount)}', style: robotoRegular, textDirection: TextDirection.ltr),
              ]) : const SizedBox(),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              (couponController.discount! > 0 || couponController.freeDelivery) ? Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('coupon_discount'.tr, style: robotoRegular),
                  (couponController.coupon != null && couponController.coupon!.couponType == 'free_delivery') ? Text(
                    'free_delivery'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor),
                  ) : Text(
                    '(-) ${PriceConverter.convertPrice(couponController.discount)}',
                    style: robotoRegular, textDirection: TextDirection.ltr,
                  ),
                ]),
                const SizedBox(height: Dimensions.paddingSizeSmall),
              ]) : const SizedBox(),

              storeId == null ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('${'vat_tax'.tr} ${taxIncluded ? 'tax_included'.tr : ''} ($taxPercent%)', style: robotoRegular),
                Text((taxIncluded ? '' : '(+) ') + PriceConverter.convertPrice(tax), style: robotoRegular, textDirection: TextDirection.ltr),
              ]) : const SizedBox(),
              SizedBox(height: storeId == null ? Dimensions.paddingSizeSmall : 0),

              (!takeAway && Get.find<SplashController>().configModel!.dmTipsStatus == 1) ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('delivery_man_tips'.tr, style: robotoRegular),
                  Text('(+) ${PriceConverter.convertPrice(orderController.tips)}', style: robotoRegular, textDirection: TextDirection.ltr),
                ],
              ) : const SizedBox.shrink(),
              SizedBox(height: !takeAway && Get.find<SplashController>().configModel!.dmTipsStatus == 1 ? Dimensions.paddingSizeSmall : 0.0),

              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('delivery_fee'.tr, style: robotoRegular),
                orderController.distance == -1 ? Text(
                  'calculating'.tr, style: robotoRegular.copyWith(color: Colors.red),
                ) : (deliveryCharge == 0 || (couponController.coupon != null && couponController.coupon!.couponType == 'free_delivery')) ? Text(
                  'free'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor),
                ) : Text(
                  '(+) ${PriceConverter.convertPrice(deliveryCharge)}', style: robotoRegular, textDirection: TextDirection.ltr,
                ),
              ]),

              SizedBox(height: Get.find<SplashController>().configModel!.additionalChargeStatus! ? Dimensions.paddingSizeSmall : 0),

              Get.find<SplashController>().configModel!.additionalChargeStatus! ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(Get.find<SplashController>().configModel!.additionalChargeName!, style: robotoRegular),
                Text(
                  '(+) ${PriceConverter.convertPrice(Get.find<SplashController>().configModel!.additionCharge)}',
                  style: robotoRegular, textDirection: TextDirection.ltr,
                ),
              ]) : const SizedBox(),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                child: Divider(thickness: 1, color: Theme.of(context).hintColor.withOpacity(0.5)),
              ),
            ],
          ),
        ),
        const SizedBox(height: Dimensions.paddingSizeSmall),

        // Coupon
        GetBuilder<CouponController>(
          builder: (couponController) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
              ),
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: Column(children: [

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('promo_code'.tr, style: robotoMedium, ),
                  InkWell(
                    onTap: () {
                      if(ResponsiveHelper.isDesktop(context)){
                        Get.dialog(const Dialog(child: CouponBottomSheet())).then((value) {
                          if(value != null) {
                            orderController.couponController.text = value.toString();
                          }
                        });
                      }else{
                        showModalBottomSheet(
                          context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
                          builder: (con) => const CouponBottomSheet(),
                        ).then((value) {
                          if(value != null) {
                            orderController.couponController.text = value.toString();
                          }
                          if(orderController.couponController.text.isNotEmpty){
                            if(couponController.discount! < 1 && !couponController.freeDelivery) {
                              if(orderController.couponController.text.isNotEmpty && !couponController.isLoading) {
                                couponController.applyCoupon(orderController.couponController.text, (price-discount)+addOns, deliveryCharge,
                                    storeController.store!.id).then((discount) {
                                  if (discount! > 0) {
                                    orderController.couponController.text = 'coupon_applied'.tr;
                                    showCustomSnackBar(
                                      '${'you_got_discount_of'.tr} ${PriceConverter.convertPrice(discount)}',
                                      isError: false,
                                    );
                                  }
                                });
                              } else if(orderController.couponController.text.isEmpty) {
                                showCustomSnackBar('enter_a_coupon_code'.tr);
                              }
                            } else {
                              couponController.removeCouponData(true);
                              orderController.couponController.text = '';
                            }
                          }

                        });
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(children: [
                        Text('add_voucher'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color:  storeId != null ? Theme.of(context).disabledColor : Theme.of(context).primaryColor)),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Icon(Icons.add, size: 20, color:  storeId != null ? Theme.of(context).disabledColor : Theme.of(context).primaryColor),
                      ]),
                    ),
                  )
                ]),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color:  storeId != null ? Theme.of(context).disabledColor : Theme.of(context).primaryColor, width: 0.2),
                  ),
                  child: Row(children: [
                    Expanded(
                      child: SizedBox(
                        height: 45,
                        child: TextField(
                          enabled:  storeId == null,
                          controller: orderController.couponController,
                          style: robotoRegular.copyWith(height: ResponsiveHelper.isMobile(context) ? null : 2),
                          decoration: InputDecoration(
                            hintText: 'enter_promo_code'.tr,
                            hintStyle: robotoRegular.copyWith(color: Theme.of(context).hintColor),
                            isDense: true,
                            filled: true,
                            enabled: couponController.discount == 0,
                            fillColor: Theme.of(context).cardColor,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.horizontal(
                                left: Radius.circular(Get.find<LocalizationController>().isLtr ? 10 : 0),
                                right: Radius.circular(Get.find<LocalizationController>().isLtr ? 0 : 10),
                              ),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all( 15),
                              child: Image.asset(Images.couponIcon, height: 10, width: 20, color: Theme.of(context).primaryColor),
                            ),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        String couponCode = orderController.couponController.text.trim();
                        if(couponController.discount! < 1 && !couponController.freeDelivery) {
                          if(couponCode.isNotEmpty && !couponController.isLoading) {
                            couponController.applyCoupon(couponCode, (price-discount)+addOns, deliveryCharge,
                                storeController.store!.id).then((discount) {
                              if (discount! > 0) {
                                showCustomSnackBar(
                                  '${'you_got_discount_of'.tr} ${PriceConverter.convertPrice(discount)}',
                                  isError: false,
                                );
                              }
                            });
                          } else if(couponCode.isEmpty) {
                            showCustomSnackBar('enter_a_coupon_code'.tr);
                          }
                        } else {
                          couponController.removeCouponData(true);
                          orderController.couponController.text = '';
                        }
                      },
                      child: Container(
                        height: 45, width: (couponController.discount! <= 0 && !couponController.freeDelivery) ? 100 : 50,
                        alignment: Alignment.center,
                        margin: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                        decoration: BoxDecoration(
                          color: (couponController.discount! <= 0 && !couponController.freeDelivery) ? storeId != null ? Theme.of(context).disabledColor :  Theme.of(context).primaryColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                        ),
                        child: (couponController.discount! <= 0 && !couponController.freeDelivery) ? !couponController.isLoading ? Text(
                          'apply'.tr,
                          style: robotoMedium.copyWith(color: Theme.of(context).cardColor),
                        ) : const SizedBox(
                          height: 30, width: 30,
                          child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                        )
                            : Icon(Icons.clear, color: Theme.of(context).colorScheme.error),
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                storeId != null ?
                Row(
                  children: [
                    const Icon(Icons.star_border_purple500, color: Colors.red, size: 5),
                    Text('promo_is_not_available_for_prescription_order'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                  ],
                ) : const SizedBox(),
              ]),
            );
          },
        ),

        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault, horizontal: Dimensions.paddingSizeLarge),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text('additional_note'.tr, style: robotoMedium),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            CustomTextField(
              controller: orderController.noteController,
              titleText: 'please_provide_extra_napkin'.tr,
              maxLines: 3,
              inputType: TextInputType.multiline,
              inputAction: TextInputAction.done,
              capitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            storeId == null && Get.find<SplashController>().configModel!.moduleConfig!.module!.orderAttachment! ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text('prescription'.tr, style: robotoMedium),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                  Text(
                    '(${'max_size_2_mb'.tr})',
                    style: robotoRegular.copyWith(
                      fontSize: Dimensions.fontSizeExtraSmall,
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ]),
                const SizedBox(height: Dimensions.paddingSizeSmall),
                ImagePickerWidget(
                  image: '', rawFile: orderController.rawAttachment,
                  onTap: () => orderController.pickImage(),
                ),
              ],
            ) : const SizedBox(),

            PartialPayView(totalPrice: total),

            const SizedBox(height: Dimensions.paddingSizeLarge),
            CheckoutCondition(orderController: orderController, parcelController: Get.find<ParcelController>()),

            const SizedBox(height: Dimensions.paddingSizeLarge),
            ResponsiveHelper.isDesktop(context) ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text( 'total_amount'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor)),
                      storeId == null? const SizedBox():
                      Text( 'Once_your_order_is_confirmed_you_will_receive'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeOverSmall, color: Theme.of(context).disabledColor)),
                    ],
                  ),
                  storeId == null? const SizedBox():
                  Text( 'a_notification_with_your_bill_total'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeOverSmall, color: Theme.of(context).disabledColor)),
                ],
              ),
              Text(
                PriceConverter.convertPrice(total), textDirection: TextDirection.ltr,
                style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
              ),
            ]) : const SizedBox(),
          ]),
        ),

        ResponsiveHelper.isDesktop(context) ? Padding(
          padding: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
          child: CheckoutBotton,
        ) : const SizedBox(),

      ]),
    );
  }
}
