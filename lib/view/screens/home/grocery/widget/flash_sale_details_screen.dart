import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/timer_widget.dart';

class FlashSaleDetailsScreen extends StatelessWidget {
  const FlashSaleDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'flash_sale'.tr),

      body: Center(
        child: Column(children: [
          SizedBox(height: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeDefault : 0),
          Container(
            width: Dimensions.webMaxWidth,
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(ResponsiveHelper.isDesktop(context) ? Dimensions.radiusDefault : 0),
              border: Border.symmetric(horizontal: BorderSide(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                  vertical: BorderSide(color: ResponsiveHelper.isDesktop(context) ? Theme.of(context).primaryColor.withOpacity(0.2) : Theme.of(context).primaryColor.withOpacity(0.2), width: 2 )),
            ),
            child: Row(children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('flash_sale'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                Text('limited_time_offer'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
              ]),
              const Spacer(),

              Row(children: [
                TimerWidget(
                  timeCount: '06',
                  timeUnit: 'days'.tr,
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                TimerWidget(
                  timeCount: '12',
                  timeUnit: 'hours'.tr,
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                TimerWidget(
                  timeCount: '45',
                  timeUnit: 'mins'.tr,
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                TimerWidget(
                  timeCount: '30',
                  timeUnit: 'sec'.tr,
                ),
              ]),
            ]),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: FooterView(
                child: SizedBox(
                  width: Dimensions.webMaxWidth,
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.isDesktop(context) ? 5 : ResponsiveHelper.isTab(context) ? 3 : 2,
                      crossAxisSpacing: Dimensions.paddingSizeSmall,
                      mainAxisSpacing: Dimensions.paddingSizeSmall,
                      mainAxisExtent: ResponsiveHelper.isDesktop(context) ? 340 : 240,
                    ),
                    physics: const BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 10,
                    padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.isDesktop(context) ? 0 : Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeDefault),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0))],
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Expanded(
                            flex: ResponsiveHelper.isDesktop(context) ? 5 : 1,
                            child: Stack(clipBehavior: Clip.none, children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                child: const CustomImage(
                                  image: '',
                                  fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                                ),
                              ),

                              Positioned(
                                top: 5, left: 5,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeExtraSmall),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.error.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                                  ),
                                  child: Text(
                                    '- 23%',
                                    style: robotoMedium.copyWith(color: Theme.of(context).colorScheme.error, fontSize: Dimensions.fontSizeSmall),
                                  ),
                                ),
                              ),

                              Positioned(
                                top: 5, right: 5,
                                child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor),
                              ),

                              ResponsiveHelper.isDesktop(context) ? Positioned(
                                bottom: -15, left: 0, right: 0,
                                child: Center(
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 65, height: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(112),
                                      color: Theme.of(context).cardColor,
                                      boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
                                    ),
                                    child: Text("add".tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor)),
                                  ),
                                ),
                              ) : const SizedBox(),
                            ]),
                          ),
                          SizedBox(height: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeDefault : 0),

                          Expanded(
                            flex: ResponsiveHelper.isDesktop(context) ? 3 : 1,
                            child: Padding(
                              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Fresh lettuce Imported 1 Kg (± 50 gm)", maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: ResponsiveHelper.isDesktop(context) ? TextAlign.start : TextAlign.center, style: robotoMedium),

                                  ResponsiveHelper.isDesktop(context) ? const SizedBox() : Text("500 Gram", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                                  Row(mainAxisAlignment: ResponsiveHelper.isDesktop(context) ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center, children: [
                                    ResponsiveHelper.isMobile(context) ? const SizedBox() : Text("500 Gram", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                                    Row(
                                      children: [
                                        Text(
                                            PriceConverter.convertPrice(23),
                                            style: robotoRegular.copyWith(
                                              fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                                              decoration: TextDecoration.lineThrough,
                                            ),
                                        ),
                                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                        Text(
                                          PriceConverter.convertPrice(40, discount: 23, discountType: ""),
                                          style: robotoMedium, textDirection: TextDirection.ltr,
                                        ),
                                      ],
                                    ),
                                  ]),

                                  ResponsiveHelper.isMobile(context) ? const SizedBox() : Row(children: [
                                    Text('${'available'.tr} : ', style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),
                                    Text('23 item', style: robotoRegular.copyWith(color: Theme.of(context).primaryColor)),
                                  ]),

                                  SizedBox(
                                    width: Get.width * 0.7,
                                    child: LinearProgressIndicator(
                                      borderRadius: const BorderRadius.all(Radius.circular(Dimensions.radiusDefault)),
                                      minHeight: ResponsiveHelper.isDesktop(context) ? 3 : 12,
                                      value: 70 / 100,
                                      valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                                      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.25),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ]),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
