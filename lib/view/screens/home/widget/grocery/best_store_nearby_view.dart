import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/card_design/store_card.dart';
import 'package:sixam_mart/view/base/card_design/store_card_with_distance.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';

class BestStoreNearbyView extends StatelessWidget {
  const BestStoreNearbyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPharmacy = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.pharmacy;
    bool isFood = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.food;

    return GetBuilder<StoreController>(builder: (storeController) {
      List<Store>? storeList = isPharmacy ? storeController.featuredStoreList : storeController.popularStoreList;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
        child: Container(
          color: isPharmacy ? null : Theme.of(context).disabledColor.withOpacity(0.1),
          child: Column(children: [

            Padding(
              padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault),
              child: TitleWidget(
                title: isPharmacy ? 'featured_store'.tr : 'best_store_nearby'.tr,
                onTap: () {},
              ),
            ),

            storeList != null ? isPharmacy ? SizedBox(
              height: 130, width: Get.width,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeExtraSmall),
                itemCount: storeList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, top: Dimensions.paddingSizeSmall),
                    child: StoreCard(store: storeList[index]),
                  );
                },
              ),
            ) : isFood ? SizedBox(
              height: 215,
              child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeDefault),
                  itemCount: storeList.length,
                  itemBuilder: (context, index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                      child: StoreCardWithDistance(store: storeList[index]),
                    );
                  }),
            ) : SizedBox(
              height: 160, width: Get.width,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                    child: Stack(clipBehavior: Clip.none, children: [
                      Container(
                        height: 155, width: 250,
                        margin: const EdgeInsets.only(top: 30),
                        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall),
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                          Expanded(
                            flex: 3,
                            child: Row(children: [

                              const Expanded(flex: 3, child: SizedBox()),

                              Expanded(
                                flex: 4,
                                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [

                                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                                    Row(children: [

                                      Text('start_from'.tr, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall)),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text('25', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall)),

                                    ]),
                                    const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                                    Row(children: [

                                      Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text("4.5", style: robotoRegular),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text("(25+)", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),

                                    ]),
                                  ]),
                                  const Spacer(),

                                  Icon(Icons.favorite_border, color: Theme.of(context).disabledColor, size: 20),

                                ]),
                              ),
                            ]),
                          ),

                          Expanded(
                            flex: 1,
                            child: Text("Grocery Store", style: robotoMedium),
                          ),

                        ]),
                      ),
                      Positioned(
                        top: -5, left: 15,
                        child: Container(
                          height: 90, width: 90,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(Dimensions.paddingSizeExtraSmall),
                              child: Stack(children: [

                                const CustomImage(
                                  image: Images.placeholder,
                                  fit: BoxFit.cover,
                                  height: double.infinity, width: double.infinity,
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

                                Positioned(
                                  bottom: 0, left: 0,
                                  child: Container(
                                    width: 80,
                                    padding: const EdgeInsets.symmetric(vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    ),
                                    child: Row(children: [

                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                      Text("8 km", style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                                      Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                                    ]),
                                  ),
                                ),
                              ]),
                            ),
                          ),
                        ),
                      ),
                    ]),
                  );
                },
              ),
            ) : const SizedBox(),
          ]),
        ),
      );
    });
  }
}
