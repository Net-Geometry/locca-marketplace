import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';

class WebBestStoreNearbyView extends StatelessWidget {
  const WebBestStoreNearbyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
      decoration: BoxDecoration(
        color: Theme.of(context).disabledColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
      ),
      child: Column(children: [

        Padding(
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          child: TitleWidget(
            title: 'best_store_nearby'.tr,
            onTap: () {},
          ),
        ),

        SizedBox(
          height: 160, width: Get.width,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                child: Container(
                  height: 160, width: 275,
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                    Expanded(
                      flex: 6,
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                        Container(
                          height: 70, width: 70,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
                          ),
                          child: Stack(children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              child: const CustomImage(
                                image: Images.placeholder,
                                fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                              ),
                            ),

                            //TODO: Place Offer Tag
                            Positioned(
                              top: 5, left: 5,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                                  color: Theme.of(context).colorScheme.error.withOpacity(0.3),
                                ),
                                child: Text("-23%", style: robotoBold.copyWith(color: Theme.of(context).colorScheme.error.withOpacity(0.6))),
                              ),
                            ),
                          ]),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeDefault),

                        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                          Row(children: [

                            Text('start_from'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall)),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                            Text('25', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall)),

                          ]),

                          Row(children: [

                            Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                            Text("4.5", style: robotoRegular),
                            const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                            Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),

                          ]),

                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                            ),
                            child: Row(children: [

                              Image.asset(Images.distanceLine, height: 15, width: 15),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                              Text("8 km", style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                              Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                            ]),
                          ),

                        ]),
                        const Spacer(),

                        Icon(Icons.favorite_border, color: Theme.of(context).disabledColor, size: 20),

                      ]),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                    Expanded(
                      flex: 2,
                      child: Text("Grocery Store", style: robotoMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
