import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';

class WebRecommendedStoreView extends StatelessWidget {
  const WebRecommendedStoreView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isFood = Get.find<SplashController>().module != null && Get.find<SplashController>().module!.moduleType.toString() == AppConstants.food;

    return GetBuilder<StoreController>(builder: (storeController) {
      List<Store>? recommendedStoreList = storeController.recommendedStoreList;

      print('------data- : ${recommendedStoreList?.length}');

      return recommendedStoreList != null ? Container(
        margin: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
        width: Get.width, height: 402,
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        ),
        child: Column(children: [
          Text(isFood ? 'recommended_restaurants'.tr : 'recommended_stores'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
          const SizedBox(height: Dimensions.paddingSizeLarge),

          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            ),
            child: GridView.builder(
              itemCount: recommendedStoreList.length > 9 ? 9 : recommendedStoreList.length,
              shrinkWrap: true,
              padding: const EdgeInsets.all(Dimensions.paddingSizeExtraLarge),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: Dimensions.paddingSizeLarge,
                mainAxisSpacing: Dimensions.paddingSizeLarge,
                mainAxisExtent: 80,
              ),
              itemBuilder: (context, index) {
                print('------------------${Get.find<SplashController>().configModel!.baseUrls!.storeImageUrl}'
                    '/${recommendedStoreList[index].logo}');

                return Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    child: CustomImage(
                      image: '${Get.find<SplashController>().configModel!.baseUrls!.storeImageUrl}'
                          '/${recommendedStoreList[index].logo}',
                      fit: BoxFit.cover, height: 80, width: double.infinity,
                    ),
                  ),
                );
              },
            ),
          ),
        ]),
      ) : const SizedBox();
    });
  }
}
