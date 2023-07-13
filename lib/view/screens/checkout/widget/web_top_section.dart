import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_compression_flutter/image_compression_flutter.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
import 'package:sixam_mart/controller/coupon_controller.dart';
import 'package:sixam_mart/controller/localization_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/cart_model.dart';
import 'package:sixam_mart/data/model/response/config_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_dropdown.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/screens/address/widget/address_widget.dart';
import 'package:sixam_mart/view/screens/cart/widget/delivery_option_button.dart';
import 'package:sixam_mart/view/screens/checkout/widget/coupon_bottom_sheet.dart';
import 'package:sixam_mart/view/screens/checkout/widget/delivery_instruction_view.dart';
import 'package:sixam_mart/view/screens/checkout/widget/time_slot_bottom_sheet.dart';
import 'package:sixam_mart/view/screens/checkout/widget/tips_widget.dart';
import 'package:sixam_mart/view/screens/store/widget/camera_button_sheet.dart';
import 'dart:io';

class WebTopSection extends StatelessWidget {
  final StoreController storeController;
  final double  charge;
  final double deliveryCharge;
  final OrderController orderController;
  final LocationController locationController;
  final List<DropdownItem<int>> addressList;
  final bool tomorrowClosed;
  final bool todayClosed;
  final Module? module;
  final  double price;
  final double discount;
  final double addOns;
  final int? storeId;
  final List<AddressModel> address;
  final List<CartModel?> cartList;
  // final TextEditingController? _streetNumberController;
  // final TextEditingController? _houseController;
  // final TextEditingController? _floorController;

  WebTopSection({Key? key, required this.deliveryCharge, required  this.charge, required this.tomorrowClosed, required this.todayClosed, required this.price, required this.discount, required this.addOns, required this.addressList, required this.storeController, required this.orderController, required this.locationController, this.module, this.storeId, required this.address, required this.cartList}) : super(key: key);

  final tooltipController1 = JustTheController();
  final tooltipController2 = JustTheController();
  final tooltipController3 = JustTheController();


  @override
  Widget build(BuildContext context) {
    bool takeAway = (orderController.orderType == 'take_away');
    List<CartModel?> _cartList = cartList;
    return Container(
      decoration: ResponsiveHelper.isDesktop(context) ? BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 300]!, blurRadius: 5, spreadRadius: 1)],
      ) : null,
      child: Column(children: [
        storeId != null ? Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Row(children: [
              Text('your_prescription'.tr, style: robotoMedium),
              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

              JustTheTooltip(
                backgroundColor: Colors.black87,
                controller: tooltipController1,
                preferredDirection: AxisDirection.right,
                tailLength: 14,
                tailBaseWidth: 20,
                content: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('prescription_tool_tip'.tr, style: robotoRegular.copyWith(color: Colors.white)),
                ),
                child: InkWell(
                  onTap: () => tooltipController1.showTooltip(),
                  child: const Icon(Icons.info_outline),
                ),
              ),
            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: storeController.pickedPrescriptions.length+1,
                itemBuilder: (context, index) {
                  XFile? file = index == storeController.pickedPrescriptions.length ? null : storeController.pickedPrescriptions[index];
                  if(index < 5 && index == storeController.pickedPrescriptions.length) {
                    return InkWell(
                      onTap: () {
                        if(ResponsiveHelper.isDesktop(context)){
                          storeController.pickPrescriptionImage(isRemove: false, isCamera: false);
                        }else{
                          Get.bottomSheet(const CameraButtonSheet());
                        }
                      },
                      child: DottedBorder(
                        color: Theme.of(context).primaryColor,
                        strokeWidth: 1,
                        strokeCap: StrokeCap.butt,
                        dashPattern: const [5, 5],
                        padding: const EdgeInsets.all(0),
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(Dimensions.radiusDefault),
                        child: Container(
                          height: 98, width: 98, alignment: Alignment.center, decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                        ),
                          child:  Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(Icons.cloud_upload, color: Theme.of(context).disabledColor, size: 32),
                            Text('upload_your_prescription'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall), textAlign: TextAlign.center,),
                          ]),
                        ),
                      ),
                    );
                  }
                  return file != null ? Container(
                    margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    ),
                    child: DottedBorder(
                      color: Theme.of(context).primaryColor,
                      strokeWidth: 1,
                      strokeCap: StrokeCap.butt,
                      dashPattern: const [5, 5],
                      padding: const EdgeInsets.all(0),
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(Dimensions.radiusDefault),
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Stack(children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            child: GetPlatform.isWeb ? Image.network(
                              file.path, width: 98, height: 98, fit: BoxFit.cover,
                            ) : Image.file(
                              File(file.path), width: 98, height: 98, fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            right: 0, top: 0,
                            child: InkWell(
                              onTap: () => storeController.removePrescriptionImage(index),
                              child: const Padding(
                                padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
                                child: Icon(Icons.delete_forever, color: Colors.red),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ) : const SizedBox();
                },
              ),
            ),
          ]),
        ) : const SizedBox(),
        const SizedBox(height: Dimensions.paddingSizeSmall),

        // delivery option
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
          width: double.infinity,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('delivery_option'.tr, style: robotoMedium),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              storeId != null ? DeliveryOptionButton(
                value: 'delivery', title: 'home_delivery'.tr, charge: charge,
                isFree: storeController.store!.freeDelivery,
              ) : SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
                Get.find<SplashController>().configModel!.homeDeliveryStatus == 1 && storeController.store!.delivery! ? DeliveryOptionButton(
                  value: 'delivery', title: 'home_delivery'.tr, charge: charge,
                  isFree: storeController.store!.freeDelivery,
                ) : const SizedBox(),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                Get.find<SplashController>().configModel!.takeawayStatus == 1 && storeController.store!.takeAway! ? DeliveryOptionButton(
                  value: 'take_away', title: 'take_away'.tr, charge: deliveryCharge, isFree: true,
                ) : const SizedBox(),
              ]),
              ),
            ],
          ),
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),

        !takeAway ? Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('${'delivery_charge'.tr}: '),
          Text(
            storeController.store!.freeDelivery! ? 'free'.tr
                : orderController.distance != -1 ? PriceConverter.convertPrice(charge) : 'calculating'.tr,
            textDirection: TextDirection.ltr,
          ),
        ])) : const SizedBox(),
        SizedBox(height: !takeAway ? Dimensions.paddingSizeLarge : 0),

        !takeAway ? Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('deliver_to'.tr, style: robotoMedium),
              TextButton.icon(
                onPressed: () async {
                  var address = await Get.toNamed(RouteHelper.getAddAddressRoute(true, false, storeController.store!.zoneId));
                  if(address != null) {
                    orderController.getDistanceInKM(
                      LatLng(double.parse(address.latitude), double.parse(address.longitude)),
                      LatLng(double.parse(storeController.store!.latitude!), double.parse(storeController.store!.longitude!)),
                    );
                    orderController.streetNumberController.text = address.streetNumber ?? '';
                    orderController.houseController.text = address.house ?? '';
                    orderController.floorController.text = address.floor ?? '';
                  }
                },
                icon: const Icon(Icons.add, size: 20),
                label: Text('add_new'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
              ),
            ]),


            Container(
              constraints: BoxConstraints(minHeight: ResponsiveHelper.isDesktop(context) ? 90 : 75),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                color: Theme.of(context).primaryColor.withOpacity(0.1),
              ),
              child: CustomDropdown<int>(

                onChange: (int? value, int index) {
                  orderController.getDistanceInKM(
                    LatLng(
                      double.parse(address[index].latitude!),
                      double.parse(address[index].longitude!),
                    ),
                    LatLng(double.parse(storeController.store!.latitude!), double.parse(storeController.store!.longitude!)),
                  );
                  orderController.setAddressIndex(index);
                  orderController.streetNumberController.text = address[orderController.addressIndex!].streetNumber ?? '';
                  orderController.houseController.text = address[orderController.addressIndex!].house ?? '';
                  orderController.floorController.text = address[orderController.addressIndex!].floor ?? '';

                },
                dropdownButtonStyle: DropdownButtonStyle(
                  height: 45,
                  padding: const EdgeInsets.symmetric(
                    vertical: Dimensions.paddingSizeExtraSmall,
                    horizontal: Dimensions.paddingSizeExtraSmall,
                  ),
                  primaryColor: Theme.of(context).textTheme.bodyLarge!.color,
                ),
                dropdownStyle: DropdownStyle(
                  elevation: 10,
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                ),
                items: addressList,
                child: AddressWidget(
                  address: address[orderController.addressIndex!],
                  fromAddress: false, fromCheckout: true,
                ),
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            CustomTextField(
              titleText: 'street_number'.tr,
              inputType: TextInputType.streetAddress,
              focusNode: orderController.streetNode,
              nextFocus: orderController.houseNode,
              controller: orderController.streetNumberController,
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    titleText: 'house'.tr,
                    inputType: TextInputType.text,
                    focusNode: orderController.houseNode,
                    nextFocus: orderController.floorNode,
                    controller: orderController.houseController,
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(
                  child: CustomTextField(
                    titleText: 'floor'.tr,
                    inputType: TextInputType.text,
                    focusNode: orderController.floorNode,
                    inputAction: TextInputAction.done,
                    controller: orderController.floorController,
                  ),
                ),
              ],
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
          ]),
        ) : const SizedBox(),
        SizedBox(height: !takeAway ? Dimensions.paddingSizeSmall : 0),

        //delivery instruction
        !takeAway ? const DeliveryInstructionView() : const SizedBox(),

        SizedBox(height: !takeAway ? Dimensions.paddingSizeSmall : 0),

        // Time Slot
        storeId == null && storeController.store!.scheduleOrder! && _cartList![0]!.item!.availableDateStarts == null ? Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text('preference_time'.tr, style: robotoMedium),
              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

              JustTheTooltip(
                backgroundColor: Colors.black87,
                controller: tooltipController2,
                preferredDirection: AxisDirection.right,
                tailLength: 14,
                tailBaseWidth: 20,
                content: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('schedule_time_tool_tip'.tr,style: robotoRegular.copyWith(color: Colors.white)),
                ),
                child: InkWell(
                  onTap: () => tooltipController2.showTooltip(),
                  child: const Icon(Icons.info_outline),
                ),
              ),
            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            InkWell(
              onTap: (){
                if(ResponsiveHelper.isDesktop(context)){
                  showDialog(context: context, builder: (con) => Dialog(
                    child: TimeSlotBottomSheet(
                      tomorrowClosed: tomorrowClosed,
                      todayClosed: todayClosed, module: module,
                    ),
                  ));
                }else{
                  showModalBottomSheet(
                    context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
                    builder: (con) => TimeSlotBottomSheet(
                      tomorrowClosed: tomorrowClosed,
                      todayClosed: todayClosed, module: module,
                    ),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).primaryColor, width: 0.3),
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault)
                ),
                height: 50,
                child: Row(children: [
                  const SizedBox(width: Dimensions.paddingSizeLarge),
                  Expanded(child: ((orderController.selectedDateSlot == 0 && todayClosed) || (orderController.selectedDateSlot == 1 && tomorrowClosed))
                      ? Center(child: Text(module!.showRestaurantText! ? 'restaurant_is_closed'.tr : 'store_is_closed'.tr))
                      : Text(orderController.preferableTime.isNotEmpty ? orderController.preferableTime : 'instance'.tr)),

                  const Icon(Icons.arrow_drop_down, size: 28),
                  Icon(Icons.access_time_filled_outlined, color: Theme.of(context).primaryColor),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                ]),
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
          ]),
        ) : const SizedBox(),
        SizedBox(height: storeId == null && storeController.store!.scheduleOrder! && _cartList![0]!.item!.availableDateStarts == null ? Dimensions.paddingSizeSmall : 0),

        // Coupon
        storeId == null ? GetBuilder<CouponController>(
          builder: (couponController) {
            return Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
              ),
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: Column(children: [

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('promo_code'.tr, style: robotoMedium),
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
                        Text('add_voucher'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).primaryColor)),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Icon(Icons.add, size: 20, color: Theme.of(context).primaryColor),
                      ]),
                    ),
                  )
                ]),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Theme.of(context).primaryColor, width: 0.2),
                  ),
                  child: Row(children: [
                    Expanded(
                      child: SizedBox(
                        height: 45,
                        child: TextField(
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
                          color: (couponController.discount! <= 0 && !couponController.freeDelivery) ? Theme.of(context).primaryColor : Colors.transparent,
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
                const SizedBox(height: Dimensions.paddingSizeLarge),

              ]),
            );
          },
        ) : const SizedBox(),
        // SizedBox(height: widget.storeId == null ? Dimensions.paddingSizeSmall : 0),

        (!takeAway && Get.find<SplashController>().configModel!.dmTipsStatus == 1) ? Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge, horizontal: Dimensions.paddingSizeLarge),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Row(children: [
              Text('delivery_man_tips'.tr, style: robotoMedium),

              JustTheTooltip(
                backgroundColor: Colors.black87,
                controller: tooltipController3,
                preferredDirection: AxisDirection.right,
                tailLength: 14,
                tailBaseWidth: 20,
                content: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('it_s_a_great_way_to_show_your_appreciation_for_their_hard_work'.tr,style: robotoRegular.copyWith(color: Colors.white)),
                ),
                child: InkWell(
                  onTap: () => tooltipController3.showTooltip(),
                  child: const Icon(Icons.info_outline),
                ),
              ),

            ]),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            SizedBox(
              height: (orderController.selectedTips == AppConstants.tips.length-1) && orderController.canShowTipsField ? 0 : 40,
              child: (orderController.selectedTips == AppConstants.tips.length-1) && orderController.canShowTipsField ? const SizedBox()
                  : ListView.builder(
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: AppConstants.tips.length,
                itemBuilder: (context, index) {
                  return TipsWidget(
                    title: (index != 0 && index != AppConstants.tips.length -1) ? PriceConverter.convertPrice(double.parse(AppConstants.tips[index].toString()), forDM: true) : AppConstants.tips[index].tr,
                    isSelected: orderController.selectedTips == index,
                    onTap: () {
                      orderController.updateTips(index);
                      if(orderController.selectedTips != 0 && orderController.selectedTips != AppConstants.tips.length-1) {
                        orderController.addTips(double.parse(AppConstants.tips[index]));
                      }
                      if(orderController.selectedTips == AppConstants.tips.length-1) {
                        orderController.showTipsField();
                      }
                      orderController.tipController.text = orderController.tips.toString();
                    },
                  );
                },
              ),
            ),
            SizedBox(height: (orderController.selectedTips == AppConstants.tips.length-1) && orderController.canShowTipsField ? Dimensions.paddingSizeExtraSmall : 0),

            orderController.selectedTips == AppConstants.tips.length-1 ? const SizedBox() : ListTile(
              onTap: () => orderController.toggleDmTipSave(),
              leading: Checkbox(
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                activeColor: Theme.of(context).primaryColor,
                value: orderController.isDmTipSave,
                onChanged: (bool? isChecked) => orderController.toggleDmTipSave(),
              ),
              title: Text('save_for_later'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor)),
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
              dense: true,
              horizontalTitleGap: 0,
            ),
            SizedBox(height: orderController.selectedTips == AppConstants.tips.length-1 ? Dimensions.paddingSizeDefault : 0),

            orderController.selectedTips == AppConstants.tips.length-1 ? Row(children: [
              Expanded(
                child: CustomTextField(
                  titleText: 'enter_amount'.tr,
                  controller: orderController.tipController,
                  inputAction: TextInputAction.done,
                  inputType: TextInputType.number,
                  onSubmit: (value) {
                    if(value.isNotEmpty){
                      if(double.parse(value) >= 0){
                        orderController.addTips(double.parse(value));
                      }else{
                        showCustomSnackBar('tips_can_not_be_negative'.tr);
                      }
                    }else{
                      orderController.addTips(0.0);
                    }
                  },
                  onChanged: (String value) {
                    if(value.isNotEmpty){
                      if(double.parse(value) >= 0){
                        orderController.addTips(double.parse(value));
                      }else{
                        showCustomSnackBar('tips_can_not_be_negative'.tr);
                      }
                    }else{
                      orderController.addTips(0.0);
                    }
                  },
                ),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              InkWell(
                onTap: () {
                  orderController.updateTips(0);
                  orderController.showTipsField();
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).primaryColor.withOpacity(0.5),
                  ),
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: const Icon(Icons.clear),
                ),
              ),

            ]) : const SizedBox(),

          ]),
        ) : const SizedBox.shrink(),
        SizedBox(height: (!takeAway && storeId == null
            && Get.find<SplashController>().configModel!.dmTipsStatus == 1) ? Dimensions.paddingSizeSmall : 0),


      ]),
    );
  }
}
