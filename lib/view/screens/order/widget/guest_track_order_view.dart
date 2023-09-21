import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/data/model/response/order_model.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/order/widget/guest_custom_stepper.dart';
class GuestTrackOrderView extends StatelessWidget {
  final String orderId;
  const GuestTrackOrderView({Key? key, required this.orderId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    return CustomScrollView(slivers: [

      SliverToBoxAdapter(child: GetBuilder<OrderController>(builder: (orderController) {
        String? status;
        if(orderController.trackModel != null) {
          status = orderController.trackModel?.orderStatus;
        }
        OrderModel? order = orderController.trackModel;
        return Container(
          margin: ResponsiveHelper.isDesktop(context) ? EdgeInsets.symmetric(horizontal: (width - 1170) / 2) : null,
          decoration: ResponsiveHelper.isDesktop(context) ? BoxDecoration(
            color: Theme.of(context).canvasColor, borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            boxShadow: [BoxShadow(color: Theme.of(context).shadowColor, blurRadius: 5, spreadRadius: 1)],
          ) : null,
          child: Column(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
              child: orderController.trackModel != null ? Column(children: [
                const SizedBox(height: Dimensions.paddingSizeLarge),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('your_order'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge)),

                  Text(' #${orderController.trackModel?.id}', style: robotoMedium.copyWith(
                    fontSize: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor,
                  )),
                ]),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                Column(children: [
                  GuestCustomStepper(
                    title: 'order_placed'.tr,
                    isComplete: status == AppConstants.pending
                        || status == AppConstants.confirmed
                        || status == AppConstants.processing
                        || status == AppConstants.pickedUp
                        || status == AppConstants.delivered,
                    isActive: status == AppConstants.pending,
                    haveTopBar: false,
                    statusImage: Images.orders,
                    subTitle: DateConverter.dateTimeStringToDateTime(order!.scheduleAt!),
                  ),

                  GuestCustomStepper(
                    title: 'confirmed'.tr,
                    isComplete: status == AppConstants.pending
                        || status == AppConstants.confirmed
                        || status == AppConstants.processing
                        || status == AppConstants.pickedUp
                        || status == AppConstants.delivered,
                    isActive: status == AppConstants.confirmed,
                    statusImage: Images.checked,
                  ),

                  GuestCustomStepper(
                    title: 'preparing_item'.tr,
                    isComplete: status == AppConstants.processing
                        || status == AppConstants.pickedUp
                        ||status == AppConstants.delivered,
                    isActive: status == AppConstants.processing,
                    statusImage: Images.processingGif,
                  ),

                  GuestCustomStepper(
                    title: 'preparing_item'.tr,
                    isComplete: status == AppConstants.processing
                        || status == AppConstants.pickedUp
                        ||status == AppConstants.delivered,
                    statusImage: Images.processingGif,
                    isActive: status == AppConstants.processing,
                    subTitle: 'your_delivery_man_is_coming'.tr,
                  ),

                  // Consumer<LocationProvider>(builder: (context, locationProvider, _) {
                  //   AddressModel? address;
                  //   if(locationProvider.addressList != null){
                  //     for(int i = 0 ; i< locationProvider.addressList!.length; i++) {
                  //       if(locationProvider.addressList![i].id == orderController.trackModel!.deliveryAddressId) {
                  //         address = locationProvider.addressList![i];
                  //       }
                  //     }
                  //   }
                  //   return CustomStepper(
                  //     title: getTranslated('order_is_on_the_way', context),
                  //     isComplete: status == OrderStatus.outForDelivery || status == OrderStatus.delivered,
                  //     statusImage: Images.outForDelivery,
                  //     height: orderController.trackModel?.deliveryMan == null ? 30 : 130,
                  //     isActive: status == OrderStatus.outForDelivery,
                  //     trailing: orderController.trackModel?.deliveryMan?.phone != null ? InkWell(
                  //       onTap: () async {
                  //         Uri uri = Uri.parse('${orderController.trackModel?.deliveryMan?.phone}');
                  //         if (await canLaunchUrl(uri)) {
                  //           await launchUrl(uri);
                  //         } else {
                  //           if(context.mounted){
                  //             showCustomSnackBar(getTranslated('phone_number_not_found', context));
                  //           }
                  //         }
                  //       },
                  //       child: const Icon(Icons.phone_in_talk),
                  //     ) : const SizedBox(),
                  //     child: orderController.deliveryManModel != null ? TrackingMapWidget(
                  //       deliveryManModel: orderController.deliveryManModel,
                  //       orderID: '${orderController.trackModel?.id}',
                  //       addressModel: address,
                  //     ) : const SizedBox(),
                  //   );
                  // }),


                  GuestCustomStepper(
                    title: 'order_delivered'.tr,
                    isComplete: status == AppConstants.delivered,
                    isActive: status == AppConstants.delivered,
                    statusImage: Images.checked,
                  ),
                ]),
              ]) : const Center(child: Padding(
                padding: EdgeInsets.all(50.0),
                child: CircularProgressIndicator(),
              )),
            ),

          ]),
        );
      })),
      
    ]);
  }
}
