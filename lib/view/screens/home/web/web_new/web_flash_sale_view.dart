import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/flash_sale_card.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/components/timer_widget.dart';

class WebFlashSaleView extends StatefulWidget {
  const WebFlashSaleView({Key? key}) : super(key: key);

  @override
  State<WebFlashSaleView> createState() => _WebFlashSaleViewState();
}

class _WebFlashSaleViewState extends State<WebFlashSaleView> {

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      margin: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
      ),
      child: Column(children: [

        Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          child: Row(children: [
            InkWell(
              onTap: () => Get.toNamed(RouteHelper.getFlashSaleDetailsScreen()),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('flash_sale'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                Text('limited_time_offer'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
              ]),
            ),
            const Spacer(),

            Row(children: [
                TimerWidget(
                  timeCount: '06',
                  timeUnit: 'days'.tr
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                TimerWidget(
                  timeCount: '12',
                  timeUnit: 'hours'.tr
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                TimerWidget(
                  timeCount: '45',
                  timeUnit: 'mins'.tr
                ),
                const SizedBox(width: Dimensions.paddingSizeDefault),

                TimerWidget(
                  timeCount: '30',
                  timeUnit: 'sec'.tr
                ),
              ],
            ),
            ],
          ),
        ),

        const FlashSaleCard(),
        
        Text("Fresh lettuce Imported 1 Kg (± 50 gm)", style: robotoRegular),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),

        Text("500 Gram", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),

        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Flexible(child: Text(
              PriceConverter.convertPrice(23),
              style: robotoRegular.copyWith(
                fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                decoration: TextDecoration.lineThrough,
              ))),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall ),

          Text(
            PriceConverter.convertPrice(40, discount: 23, discountType: ""),
            style: robotoMedium, textDirection: TextDirection.ltr,
          ),
        ]),
        const SizedBox(height: Dimensions.paddingSizeExtraSmall),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtremeLarge),
          child: LinearProgressIndicator(
            borderRadius: const BorderRadius.all(Radius.circular(Dimensions.radiusDefault)),
            minHeight: 5,
            value: 70 / 100,
            valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
            backgroundColor: Theme.of(context).primaryColor.withOpacity(0.25),
          ),
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),
        ],
      ),
    );
  }
}

