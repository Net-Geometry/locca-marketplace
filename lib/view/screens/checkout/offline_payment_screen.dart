import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/data/model/response/offline_method_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
class OfflinePaymentScreen extends StatelessWidget {
  final double amount;
  const OfflinePaymentScreen({Key? key, required this.amount, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'offline_payment'.tr),
      body: GetBuilder<OrderController>(
        builder: (orderController) {
          return Column(children: [
            Expanded(child: SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(height: Dimensions.paddingSizeLarge),

                Image.asset(Images.offlinePayment, height: 100),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                Text('pay_your_bill_using_the_info'.tr, textAlign: TextAlign.center, style: robotoRegular.copyWith(
                  fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).textTheme.bodySmall?.color,
                )),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                SizedBox(
                  height: 150,
                  child: PageView.builder(
                    scrollDirection: Axis.horizontal,
                      itemCount: orderController.offlineMethodList!.length,
                      itemBuilder: (context, index) {
                    return bankCard(context, orderController.offlineMethodList, index);
                  }),
                ),
                const SizedBox(height: Dimensions.paddingSizeSmall),


                Text(
                  '${'amount'.tr} '' ${PriceConverter.convertPrice(amount)}',
                  style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraLarge),





              ]),
            )),


          ]);
        }
      ),
    );
  }

  Widget bankCard(BuildContext context, List<OfflineMethodModel>? offlineMethodList, int index) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        border: Border.all(color: Colors.grey)
      ),
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('bank_info'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor)),
          const Spacer(),

          Text('pay_on_this_account'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor),),
          Icon(Icons.check_circle_rounded, size: 24, color: Theme.of(context).primaryColor),
        ]),

        ListView.builder(
          itemCount: offlineMethodList![index].methodFields!.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, i) {
          return Row(children: [
            Text(offlineMethodList[index].methodFields![i].inputName!, style: robotoRegular),
            Text(offlineMethodList[index].methodFields![i].inputData!, style: robotoMedium),
          ]);
        })


      ]),
    );
  }

}
