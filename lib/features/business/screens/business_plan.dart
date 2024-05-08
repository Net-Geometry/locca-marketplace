import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/business/controllers/business_controller.dart';
import 'package:sixam_mart/features/business/widgets/base_card_widget.dart';
import 'package:sixam_mart/features/business/widgets/package_card_widget.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';


class BusinessPlan extends StatefulWidget {
  const BusinessPlan({super.key});

  @override
  State<BusinessPlan> createState() => _BusinessPlanState();
}

class _BusinessPlanState extends State<BusinessPlan> {


  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessController>(builder: (businessController) {
      return Scaffold(
        body: Column(children: [

          const SizedBox(height: Dimensions.paddingSizeExtraOverLarge),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical:  Dimensions.paddingSizeSmall),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text(
                'store_registration'.tr,
                style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
              ),

              Text(
                'you_are_one_step_away_choose_your_business_plan'.tr,
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
              ),

              const SizedBox(height: Dimensions.paddingSizeSmall),

              LinearProgressIndicator(
                backgroundColor: Theme.of(context).disabledColor, minHeight: 2,
                value: 0.75,
              ),
            ]),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [

                Padding(
                  padding: const EdgeInsets.only(top: Dimensions.paddingSizeLarge, bottom: Dimensions.paddingSizeExtremeLarge),
                  child: Center(child: Text('choose_your_business_plan'.tr, style: robotoBold)),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                  child: Row(children: [

                    Expanded(
                      child: BaseCardWidget(businessController: businessController, title: 'commission_base'.tr,
                        index: 0, onTap: ()=> businessController.setBusiness(0),
                      ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeDefault),

                    Expanded(
                      child: BaseCardWidget(businessController: businessController, title: 'subscription_base'.tr,
                        index: 1, onTap: ()=> businessController.setBusiness(1),
                      ),
                    ),

                  ]),
                ),
                const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                businessController.businessIndex == 0 ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                  child: Text(
                    "${'store_will_pay'.tr} ${/*Get.find<SplashController>().configModel!.adminCommission*/20}% ${'commission_to'.tr} ${Get.find<SplashController>().configModel!.businessName} ${'from_each_order_You_will_get_access_of_all'.tr}",
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.7)), textAlign: TextAlign.justify, textScaler: const TextScaler.linear(1.1),
                  ),
                ) : Column(children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                    child: Text(
                      'run_store_by_purchasing_subscription_packages'.tr,
                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.7)), textAlign: TextAlign.justify, textScaler: const TextScaler.linear(1.1),
                    ),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  SizedBox(
                    height: 350,
                    child: Swiper(
                      itemCount: 4,
                      viewportFraction: 0.60,
                      itemBuilder: (context, index) {
                        return PackageCardWidget(
                          currentIndex: businessController.activeSubscriptionIndex == index ? index : null,
                        );
                      },
                      onIndexChanged: (index) {
                        businessController.selectSubscriptionCard(index);
                      },

                    ),
                  ),

                ]),

              ]),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: const [BoxShadow(color: Colors.black12, spreadRadius: 1, blurRadius: 5)],
            ),
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeDefault),
            child: CustomButton(
              buttonText: businessController.businessIndex == 0 ? 'complete'.tr : 'next'.tr,
              onPressed: () {
                if(businessController.businessIndex == 0) {
                  Get.toNamed(RouteHelper.getSubscriptionSuccessRoute(fromSubscription: false, status: 'success'));
                } else {
                   Get.toNamed(RouteHelper.getSubscriptionPaymentRoute());
                }
              },
            ),
          ),

        ]),
      );
    });
  }
}
