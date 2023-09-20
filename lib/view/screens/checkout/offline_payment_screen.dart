import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/data/model/body/place_order_body.dart';
import 'package:sixam_mart/data/model/response/offline_method_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';

class OfflinePaymentScreen extends StatefulWidget {
  final PlaceOrderBody placeOrderBody;
  final int zoneId;
  final double total;
  final double? maxCodOrderAmount;
  final bool fromCart;
  final bool isCashOnDeliveryActive;

  const OfflinePaymentScreen({
    Key? key, required this.placeOrderBody, required this.zoneId,
    required this.total, required this.maxCodOrderAmount, required this.fromCart, required this.isCashOnDeliveryActive,
  }) : super(key: key);

  @override
  State<OfflinePaymentScreen> createState() => _OfflinePaymentScreenState();
}

class _OfflinePaymentScreenState extends State<OfflinePaymentScreen> {
  PageController pageController = PageController(viewportFraction: 0.85, initialPage: Get.find<OrderController>().selectedOfflineBankIndex);
  List<TextEditingController> _informationControllerList = [];
  final TextEditingController _customerNoteController = TextEditingController();
  List<FocusNode> _informationFocusList = [];
  final FocusNode _customerNoteNode = FocusNode();

  @override
  void initState() {
    super.initState();

    if(Get.find<OrderController>().offlineMethodList != null && Get.find<OrderController>().offlineMethodList!.isEmpty){
      Get.find<OrderController>().getOfflineMethodList();
    }
    if(Get.find<OrderController>().offlineMethodList != null && Get.find<OrderController>().offlineMethodList!.isNotEmpty) {
      for(int index=0; index<Get.find<OrderController>().offlineMethodList![Get.find<OrderController>().selectedOfflineBankIndex].methodInformations!.length; index++) {
        _informationControllerList.add(TextEditingController(text: Get.find<OrderController>().offlineMethodList![Get.find<OrderController>().selectedOfflineBankIndex].methodInformations![index].customerPlaceholder));
        _informationFocusList.add(FocusNode());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'offline_payment'.tr),
      body: SafeArea(
        child: GetBuilder<OrderController>(
          builder: (orderController) {
            List<MethodInformations>? methodInformation = orderController.offlineMethodList![orderController.selectedOfflineBankIndex].methodInformations!;
            if(orderController.offlineMethodList != null && orderController.offlineMethodList!.isNotEmpty) {
              _informationControllerList = [];
              _informationFocusList = [];
              for(int index=0; index<methodInformation.length; index++) {
                _informationControllerList.add(TextEditingController());
                _informationFocusList.add(FocusNode());
              }
            }
            return Column(children: [
              Expanded(child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  Image.asset(Images.offlinePayment, height: 100),
                  const SizedBox(height: Dimensions.paddingSizeDefault),

                  Text('pay_your_bill_using_the_info'.tr, textAlign: TextAlign.center, style: robotoRegular.copyWith(
                    fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).textTheme.bodySmall?.color,
                  )),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  SizedBox(
                    height: 160,
                    child: PageView.builder(
                      onPageChanged: (int pageIndex) {
                        orderController.selectOfflineBank(pageIndex);
                      },
                      scrollDirection: Axis.horizontal,
                        controller: pageController,
                        itemCount: orderController.offlineMethodList!.length,
                        itemBuilder: (context, index) {
                        bool selected = orderController.selectedOfflineBankIndex == index;
                      return bankCard(context, orderController.offlineMethodList, index, selected);
                    }),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  Text(
                    '${'amount'.tr} '' ${PriceConverter.convertPrice(widget.total)}',
                    style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'payment_info'.tr,
                          style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),
                        ),
                      ),

                      ListView.builder(
                        itemCount: _informationControllerList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                        itemBuilder: (context, i) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                            child: CustomTextField(
                              titleText: methodInformation[i].customerPlaceholder!,
                              inputType: TextInputType.none,
                              controller: _informationControllerList[i],
                              focusNode: _informationFocusList[i],
                              nextFocus: i != _informationControllerList.length-1 ? _informationFocusList[i+1] : _customerNoteNode,
                              // inputAction: i != _informationControllerList.length-1 ? TextInputAction.next : TextInputAction.done,
                            ),
                          );
                        },
                      ),

                      CustomTextField(
                        titleText: 'write_your_note'.tr,
                        inputType: TextInputType.none,
                        controller: _customerNoteController,
                        focusNode: _customerNoteNode,
                        inputAction: TextInputAction.done,
                      ),

                    ]),
                  ),


                ]),
              )),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                child: CustomButton(
                  buttonText: 'complete'.tr,
                  onPressed: () async {
                    bool complete = false;
                    String text = '';
                    for(int i=0; i<methodInformation.length; i++){
                      if(methodInformation[i].isRequired!) {
                        if(_informationControllerList[i].text.isEmpty){
                          complete = false;
                          text = methodInformation[i].customerPlaceholder!;
                          break;
                        } else {
                          complete = true;
                        }
                      } else {
                        complete = true;
                      }
                    }

                    if(complete) {
                      print('completely done');
                      String methodId = orderController.offlineMethodList![orderController.selectedOfflineBankIndex].id.toString();

                     String orderId = await orderController.placeOrder(widget.placeOrderBody, widget.zoneId, widget.total, widget.maxCodOrderAmount, widget.fromCart, widget.isCashOnDeliveryActive, isOfflinePay: true);
                     print('-----------order id----------> $orderId');
                     print('-----------method id----------> $methodId');

                     Map<String, String> data = {
                       "_method": "put",
                       "order_id": orderId,
                       "method_id": methodId,
                       "customer_note": _customerNoteController.text,
                     };

                      for(int i=0; i<methodInformation.length; i++){
                        data.addAll({
                          methodInformation[i].customerInput! : _informationControllerList[i].text,
                        });
                      }

                      print('---------->> $data');

                      orderController.saveOfflineInfo(jsonEncode(data)).then((success) {
                        if(success){
                          Get.offAllNamed(RouteHelper.getOrderDetailsRoute(int.parse(orderId)));
                        }
                      });


                    } else {
                      showCustomSnackBar(text);
                    }
                  },
                ),
              ),


            ]);
          }
        ),
      ),
    );
  }

  Widget bankCard(BuildContext context, List<OfflineMethodModel>? offlineMethodList, int index, bool selected) {
    return Container(
      decoration: BoxDecoration(
        color: selected ? Theme.of(context).cardColor : Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        boxShadow: selected ? const [BoxShadow(color: Colors.black12, blurRadius: 10)] : [],
      ),
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      margin: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('bank_info'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor)),
          const Spacer(),

          selected ? Row(children: [
            Text('pay_on_this_account'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor),),
            Icon(Icons.check_circle_rounded, size: 20, color: Theme.of(context).primaryColor),
          ]) : const SizedBox(),
        ]),
        const SizedBox(height: Dimensions.paddingSizeSmall),

        ListView.builder(
          itemCount: offlineMethodList![index].methodFields!.length,
            addRepaintBoundaries: false,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeExtraSmall),
            child: Row(children: [
              Text(
                '${offlineMethodList[index].methodFields![i].inputName!} : ',
                style: robotoMedium.copyWith(color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.5)),
              ),
              Text(offlineMethodList[index].methodFields![i].inputData!, style: robotoMedium),
            ]),
          );
        })


      ]),
    );
  }
}
