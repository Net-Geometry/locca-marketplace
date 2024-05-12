import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/footer_view.dart';
import 'package:sixam_mart/common/widgets/menu_drawer.dart';
import 'package:sixam_mart/common/widgets/web_page_title_widget.dart';
import 'package:sixam_mart/features/auth/widgets/web_registration_stepper_widget.dart';
import 'package:sixam_mart/features/business/controllers/business_controller.dart';
import 'package:sixam_mart/features/business/widgets/base_card_widget.dart';
import 'package:sixam_mart/features/business/widgets/package_card_widget.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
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

    bool isDesktop = ResponsiveHelper.isDesktop(context);

    return GetBuilder<BusinessController>(builder: (businessController) {
      return Scaffold(
        appBar: isDesktop ? CustomAppBar(title: 'business_plan'.tr, backButton: false) : null,
        endDrawer: const MenuDrawer(), endDrawerEnableOpenDragGesture: false,

        body: Column(children: [

          WebScreenTitleWidget(title: 'join_as_store'.tr),

          const SizedBox(height: Dimensions.paddingSizeExtraOverLarge),

          isDesktop ? SizedBox(
            width: Dimensions.webMaxWidth,
            child: RegistrationStepperWidget(status: businessController.businessPlanStatus),
          ) : Padding(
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
          SizedBox(height: isDesktop ? Dimensions.paddingSizeDefault : 0),

          Expanded(
            child: SingleChildScrollView(
              child: FooterView(
                minHeight: 0.5,
                child: SizedBox(
                  width: Dimensions.webMaxWidth,
                  child: isDesktop ? const WebBusinessPlan() : Column(children: [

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
            ),
          ),

          !isDesktop ? Container(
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
          ) : const SizedBox(),

        ]),
      );
    });
  }
}

class WebBusinessPlan extends StatelessWidget {
  const WebBusinessPlan({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessController>(builder: (businessController) {
      return Column(children: [

        Container(
          width: Dimensions.webMaxWidth,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 50),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            boxShadow: const [BoxShadow(color: Colors.black12, spreadRadius: 1, blurRadius: 5)],
          ),
          child: Column(children: [

            Text('choose_your_business_plan'.tr, style: robotoBold),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Row(children: [

              Expanded(
                child: BaseCardWidget(businessController: businessController, title: 'commission_base'.tr,
                  description: "${'store_will_pay'.tr} ${/*Get.find<SplashController>().configModel!.adminCommission*/20}% ${'commission_to'.tr} ${Get.find<SplashController>().configModel!.businessName} ${'from_each_order_You_will_get_access_of_all'.tr}",
                  index: 0, onTap: ()=> businessController.setBusiness(0),
                ),
              ),
              const SizedBox(width: Dimensions.paddingSizeLarge),

              Expanded(
                child: BaseCardWidget(businessController: businessController, title: 'subscription_base'.tr,
                  description: 'run_store_by_purchasing_subscription_packages'.tr,
                  index: 1, onTap: ()=> businessController.setBusiness(1),
                ),
              ),

            ]),

            businessController.businessIndex == 1 ? Column(children: [

              const SizedBox(height: 50),
              Text('choose_subscription_package'.tr, style: robotoBold),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              SizedBox(
                height: 350, width: 700,
                child: Swiper(
                  itemCount: 4,
                  viewportFraction: 0.34,
                    scale: 0.8,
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

            ]) : const SizedBox(),

          ]),
        ),
        const SizedBox(height: Dimensions.paddingSizeExtremeLarge),

        Row(mainAxisAlignment: MainAxisAlignment.end, children: [

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.3)),
            ),
            width: 120,
            child: CustomButton(
              transparent: true,
              textColor: Theme.of(context).disabledColor,
              radius: Dimensions.radiusSmall,
              onPressed: () {

              },
              buttonText: 'back'.tr,
              isBold: false,
              fontSize: Dimensions.fontSizeSmall,
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeLarge),

          CustomButton(
            textColor: Theme.of(context).cardColor,
            radius: Dimensions.radiusSmall,
            color: Theme.of(context).disabledColor.withOpacity(0.9),
            width: 140,
            onPressed: () {
              if(businessController.businessIndex == 0) {
                Get.toNamed(RouteHelper.getSubscriptionSuccessRoute(fromSubscription: false, status: 'success'));
              } else {
                Get.toNamed(RouteHelper.getSubscriptionPaymentRoute());
              }
            },
            buttonText: businessController.businessIndex == 0 ? 'complete'.tr : 'next'.tr,
            isBold: false,
            fontSize: Dimensions.fontSizeSmall,
          ),

        ]),

      ]);
    });
  }
}
