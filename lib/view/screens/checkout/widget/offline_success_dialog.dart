import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
class OfflineSuccessDialog extends StatelessWidget {
  const OfflineSuccessDialog({Key? key, }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Container(
          width: 500, height: 500,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          ),
          margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtremeLarge),
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeLarge),
          child: SingleChildScrollView(
            child: Column(children: [
              Icon(Icons.check_circle, size: 45, color: Theme.of(context).primaryColor),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              Text(
                'order_placed_successfully'.tr ,
                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),


              Text(
                '${'your_payment_has_been_successfully_processed_and_your_order'.tr} #938773 ${'has_been_placed'.tr}' ,
                style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                  border: Border.all(color: Theme.of(context).primaryColor),
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: ListView.builder(
                  itemCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index){
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall),
                    child: Row(children: [
                      Text('Payment By : ', style: robotoMedium),
                      Text('Jhon Doe', style: robotoMedium)
                    ]),
                  );
                }),
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              RichText(text: TextSpan(children: [
                TextSpan(text: '*', style: robotoMedium.copyWith(color: Colors.red)),
                TextSpan(text: 'offline_order_note'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),
              ])),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              CustomButton(
                width: 100,
                buttonText: 'ok'.tr,
                onPressed: () {
                  Get.back();
                },
              )

            ]),
          ),
        ),
      ),
    );
  }
}
