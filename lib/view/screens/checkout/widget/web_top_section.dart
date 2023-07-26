import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_compression_flutter/image_compression_flutter.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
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
import 'package:sixam_mart/view/screens/checkout/widget/payment_method_bottom_sheet.dart';
import 'package:sixam_mart/view/screens/checkout/widget/time_slot_bottom_sheet.dart';
import 'package:sixam_mart/view/screens/checkout/widget/tips_widget.dart';
import 'package:sixam_mart/view/screens/checkout/widget/web_delivery_instruction_view.dart';
import 'package:sixam_mart/view/screens/checkout/widget/web_payment_button_view.dart';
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
  final List<CartModel?>? cartList;
  final bool isCashOnDeliveryActive;
  final bool isDigitalPaymentActive;
  final bool isWalletActive;
  final double total;
  // final TextEditingController? _streetNumberController;
  // final TextEditingController? _houseController;
  // final TextEditingController? _floorController;

  WebTopSection({
    Key? key, required this.deliveryCharge, required  this.charge, required this.tomorrowClosed,
    required this.todayClosed, required this.price, required this.discount, required this.addOns,
    required this.addressList, required this.storeController, required this.orderController,
    required this.locationController, this.module, this.storeId, required this.address, required this.cartList,
    required this.isCashOnDeliveryActive, required this.isDigitalPaymentActive, required this.isWalletActive, required this.total,
  }) : super(key: key);

  final tooltipController1 = JustTheController();
  final tooltipController2 = JustTheController();
  final tooltipController3 = JustTheController();


  @override
  Widget build(BuildContext context) {
    bool takeAway = (orderController.orderType == 'take_away');
    List<CartModel?>? _cartList = cartList;
    return Container(
      decoration: ResponsiveHelper.isDesktop(context) ? BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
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
              Text('delivery_type'.tr, style: robotoMedium),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              storeId != null ? DeliveryOptionButton(
                value: 'delivery', title: 'home_delivery'.tr, charge: charge,
                isFree: storeController.store!.freeDelivery, fromWeb: true,
              ) : SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
                Get.find<SplashController>().configModel!.homeDeliveryStatus == 1 && storeController.store!.delivery! ? DeliveryOptionButton(
                  value: 'delivery', title: 'home_delivery'.tr, charge: charge,
                  isFree: storeController.store!.freeDelivery,  fromWeb: true,
                ) : const SizedBox(),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                Get.find<SplashController>().configModel!.takeawayStatus == 1 && storeController.store!.takeAway! ? DeliveryOptionButton(
                  value: 'take_away', title: 'take_away'.tr, charge: deliveryCharge, isFree: true,  fromWeb: true,
                ) : const SizedBox(),
              ]),
              ),
            ],
          ),
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),

        //Delivery_fee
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


            Stack(
              children: [
                Container(
                  constraints: BoxConstraints(minHeight: ResponsiveHelper.isDesktop(context) ? 90 : 75),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                  ),
                  child: Container(
                    height: 45,
                    padding: const EdgeInsets.symmetric(
                      vertical: Dimensions.paddingSizeExtraSmall,
                      horizontal: Dimensions.paddingSizeExtraSmall,
                    ),
                    child: AddressWidget(
                      address: address[orderController.addressIndex!],
                      fromAddress: false, fromCheckout: true,
                    ),
                  ),
                ),

                Positioned.fill(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: PopupMenuButton(
                      position: PopupMenuPosition.under,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      onSelected: (value) {},
                      itemBuilder: (context)  => List.generate(
                        address.length, (index) => PopupMenuItem(
                          child: InkWell(
                            onTap: () {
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
                              Navigator.pop(context);
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 20, width: 20,
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Theme.of(context).primaryColor),
                                  ),
                                ),

                                const SizedBox(width: Dimensions.paddingSizeSmall),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(address[index].addressType!.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                                      Text(address[index].address!, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor)),
                                    ],
                                  ),
                                ),
                              ]
                            ),
                          ),
                        )
                      )
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    showTitle: true,
                    hintText: ' ',
                    titleText: 'street_number'.tr,
                    inputType: TextInputType.streetAddress,
                    focusNode: orderController.streetNode,
                    nextFocus: orderController.houseNode,
                    controller: orderController.streetNumberController,
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(
                  child: CustomTextField(
                    showTitle: true,
                    hintText: ' ',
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
                    showTitle: true,
                    hintText: ' ',
                    titleText: 'floor'.tr,
                    inputType: TextInputType.text,
                    focusNode: orderController.floorNode,
                    inputAction: TextInputAction.done,
                    controller: orderController.floorController,
                  ),
                ),
                //const SizedBox(height: Dimensions.paddingSizeLarge),
              ]
            ),

          ]),
        ) : const SizedBox(),
        SizedBox(height: !takeAway ? Dimensions.paddingSizeSmall : 0),

        //delivery instruction
        !takeAway ? const WebDeliveryInstructionView() : const SizedBox(),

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
                showDialog( context: context, builder: (con) => Dialog(
                  shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                  child: TimeSlotBottomSheet(
                    tomorrowClosed: tomorrowClosed,
                    todayClosed: todayClosed, module: module,
                  ),
                ));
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
              height: (orderController.selectedTips == AppConstants.tips.length-1) && orderController.canShowTipsField
                  ? 0 :  ResponsiveHelper.isDesktop(context) ? 80 : 40,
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
                        isSuggested: index != 0 && AppConstants.tips[index] == orderController.mostDmTipAmount.toString(),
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

            orderController.selectedTips == AppConstants.tips.length-1 ? SizedBox(
              width: 443,
              child: Row(children: [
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

              ]),
            ) : const SizedBox(),

          ]),
        ) : const SizedBox.shrink(),
        SizedBox(height: (!takeAway && storeId == null && Get.find<SplashController>().configModel!.dmTipsStatus == 1)
            ? Dimensions.paddingSizeSmall : 0,),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text(storeId != null ? 'payment_method'.tr : 'choose_payment_method'.tr, style: robotoMedium),
            const SizedBox(height: Dimensions.paddingSizeSmall),
            // Row(
            //     children: [
            //       storeId == null && isDigitalPaymentActive ? SizedBox(
            //         width : 210,
            //         child: WebPaymentButton(
            //           subTitle: 'easiest_way_to_payment'.tr,
            //           icon: Images.digitalPayment,
            //           title: 'digital_payment'.tr,
            //           isSelected: orderController.paymentMethodIndex == 1,
            //           onTap: (){
            //             orderController.setPaymentMethod(1);
            //             Get.back();
            //           },
            //         ),
            //       ) : const SizedBox(),
            //       SizedBox(width: storeId == null && isDigitalPaymentActive ? Dimensions.paddingSizeSmall : 0),
            //
            //       isCashOnDeliveryActive ? SizedBox(
            //         width : 210,
            //         child: WebPaymentButton(
            //           icon: Images.codIcon,
            //           title: 'cash_on_delivery'.tr,
            //           isSelected: orderController.paymentMethodIndex == 0,
            //           subTitle: 'faster_and_safe_way'.tr,
            //           onTap: () {
            //             orderController.setPaymentMethod(0);
            //             Get.back();
            //           },
            //         ),
            //       ) : const SizedBox(),
            //       SizedBox(width: isCashOnDeliveryActive ? Dimensions.paddingSizeSmall : 0),
            //
            //       storeId == null && isWalletActive ? SizedBox(
            //         width : 210,
            //         child: WebPaymentButton(
            //           subTitle: 'spent_your_wallet_money'.tr,
            //           icon: Images.wallet,
            //           title: 'wallet_payment'.tr,
            //           isSelected: orderController.paymentMethodIndex == 2,
            //           onTap: () {
            //             if(1==1) {
            //               orderController.setPaymentMethod(2);
            //               Get.back();
            //             }else{
            //               showCustomSnackBar('your_wallet_have_not_sufficient_balance'.tr);
            //               Get.back();
            //             }
            //           },
            //         ),
            //       ) : const SizedBox(),
            //     ],
            //   ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                color: Theme.of(context).cardColor,
                border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.3), width: 1),
              ),
              padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.radiusDefault),
              child: storeId != null ? orderController.paymentMethodIndex == 0 ? Row(children: [
                Image.asset(Images.cash , width: 20, height: 20,
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(child: Text('cash_on_delivery'.tr,
                  style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor),
                )),

                Text(
                  PriceConverter.convertPrice(total), textDirection: TextDirection.ltr,
                  style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                )

              ]) : const SizedBox() : Row(children: [
                orderController.paymentMethodIndex != -1 ? Image.asset(
                  orderController.paymentMethodIndex == 0 ? Images.cash
                      : orderController.paymentMethodIndex == 1 ? Images.wallet
                      : Images.digitalPayment,
                  width: 20, height: 20,
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                ) : Icon(Icons.add_circle_outline_sharp, size: 18, color: Theme.of(context).primaryColor),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(
                  child: Row(children: [
                    Text(
                      orderController.paymentMethodIndex == 0 ? 'cash_on_delivery'.tr
                          : orderController.paymentMethodIndex == 1 ? 'wallet_payment'.tr
                          : orderController.paymentMethodIndex == 2 ? 'digital_payment'.tr
                          : 'add_payment_method'.tr,
                      style: robotoMedium.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: orderController.paymentMethodIndex == -1 ? Theme.of(context).primaryColor : Theme.of(context).disabledColor,
                      ),
                    ),
                  ])
                ),
                orderController.paymentMethodIndex != -1 ? PriceConverter.convertAnimationPrice(
                  orderController.viewTotalPrice,
                  textStyle: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                ) : const SizedBox(),
                // Text(
                //   PriceConverter.convertPrice(total), textDirection: TextDirection.ltr,
                //   style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                // ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                storeId == null ? InkWell(
                  onTap: (){
                    Get.dialog(Dialog(child: PaymentMethodBottomSheet(
                      isCashOnDeliveryActive: isCashOnDeliveryActive, isDigitalPaymentActive: isDigitalPaymentActive,
                      isWalletActive: isWalletActive, storeId: storeId, totalPrice: total,
                      isNewPluginGetWays: Get.find<SplashController>().configModel!.digitalPaymentInfo!.pluginPaymentGateways!,
                    )));
                  },
                  child: Image.asset(Images.paymentSelect, height: 24, width: 24),
                ) : const SizedBox(),
              ]),
            ),
            const SizedBox(height: Dimensions.paddingSizeExtraLarge),
          ]),
        ),

      ]),
    );
  }
}
