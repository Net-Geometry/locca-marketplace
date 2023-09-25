import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/screens/store/store_screen.dart';


class VisitAgainCard extends StatelessWidget {
  final Store store;
  final bool fromFood;
  const VisitAgainCard({Key? key, required this.store, required this.fromFood}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(builder: (splashController) {
      bool isPharmacy = splashController.module != null && splashController.module!.moduleType.toString() == 'pharmacy';
      bool isFood = splashController.module != null && splashController.module!.moduleType.toString() == 'food';

      return InkWell(
        onTap: () {
          Get.toNamed(
            RouteHelper.getStoreRoute(id: store.id, page: 'store'),
            arguments: StoreScreen(store: store, fromModule: false),
          );
        },
        child: Stack(children: [
          Container(
            height: 150, width: double.infinity,
            margin: const EdgeInsets.only(top: Dimensions.paddingSizeLarge),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                color: Theme.of(context).cardColor,
                border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2)
            ),
            child:  Padding(
              padding: const EdgeInsets.only(top: 40, bottom: Dimensions.paddingSizeSmall),
              child: Column(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text(store.name ?? '', style: robotoBold),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.star, size: 15, color: Theme.of(context).primaryColor),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                  Text(store.avgRating.toString(), style: robotoRegular),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                  Text("(${store.ratingCount})", style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                ],
                ),

                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.storefront_outlined, size: 20, color: Theme.of(context).disabledColor),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                  Flexible(
                    child: Text(
                      store.address ?? '',
                      overflow: TextOverflow.ellipsis, maxLines: 1,
                      style: robotoRegular.copyWith(color: Theme.of(context).disabledColor),
                    ),
                  ),
                ],
                ),

                Container(
                  alignment: Alignment.center,
                  height: 25, width: 200,
                  child: ListView.builder(
                    itemCount: store.items!.length,
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraSmall),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular((isPharmacy || isFood) ? 100 : Dimensions.radiusSmall),
                              child: CustomImage(
                                image: '${Get.find<SplashController>().configModel!.baseUrls!.itemImageUrl}'
                                  '/${store.items![index].image}',
                                  fit: BoxFit.cover, height: 25, width: 25,
                              ),
                            ),

                           index == store.items!.length -1 ? Positioned(
                              top: 0, left: 0,right: 0, bottom: 0,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.black.withOpacity(0.5),
                                ),
                                child: Center(child: Text(
                                  (store.itemCount! > 20) ? '20+' : '${store.itemCount}', style: robotoMedium.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeExtraSmall),
                                )),
                              ),
                            ) : const SizedBox(),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.topCenter,
            child: Container(
              height: 54, width: 54,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(fromFood ? 100 : Dimensions.radiusDefault),
                color: Theme.of(context).cardColor,
                border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.2), width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(fromFood ? 100 : Dimensions.radiusDefault),
                child: CustomImage(
                  image: '${Get.find<SplashController>().configModel!.baseUrls!.storeCoverPhotoUrl}'
                      '/${store.coverPhoto}',
                  fit: BoxFit.cover, height: 54, width: 54,
                ),
              ),
            ),
          ),

          Positioned(
            top: 30, right: 10,
            child: InkWell(
                onTap: (){},
                child: Icon(Icons.favorite_border, size: 20, color: Theme.of(context).disabledColor),),
          ),
        ],
        ),
      );
    });
  }
}
