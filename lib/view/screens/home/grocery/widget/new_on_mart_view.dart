import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/wishlist_controller.dart';
import 'package:sixam_mart/data/model/response/module_model.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/card_design/store_card.dart';
import 'package:sixam_mart/view/base/card_design/store_card_with_distance.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/not_available_widget.dart';
import 'package:sixam_mart/view/base/rating_bar.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/store/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:get/get.dart';

class NewOnMartView extends StatelessWidget {
  final bool isPharmacy;
  final bool isShop;
  final bool? isNewStore;
  const NewOnMartView({Key? key, required this.isPharmacy, required this.isShop, this.isNewStore = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreController>(builder: (storeController) {
      List<Store>? storeList = isShop ? [] : (isNewStore! || isPharmacy) ? storeController.latestStoreList : storeController.popularStoreList;

      return (storeList != null && storeList.isEmpty) ? const SizedBox() : Padding(
        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
        child: Column(children: [

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
            child: TitleWidget(
              title: '${'new_on'.tr} ${AppConstants.appName}',
              onTap: () => Get.toNamed(RouteHelper.getAllStoreRoute('latest')),
            ),
          ),
          // const SizedBox(height: Dimensions.paddingSizeSmall),

          (isPharmacy || isShop) ? SizedBox(
            height: 215,
            child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeExtraSmall),
                itemCount: storeList!.length,
                itemBuilder: (context, index){
                  return Padding(
                    padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault),
                    child: StoreCardWithDistance(store: storeList[index], storeController: storeController),
                    // child: Stack(
                    //   children: [
                    //     Container(
                    //       width: 245,
                    //       decoration: BoxDecoration(
                    //         color: Theme.of(context).cardColor,
                    //         borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    //         boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 7, offset: const Offset(0, 1))],
                    //       ),
                    //       child: Column(children: [
                    //         Expanded(
                    //           flex: 1,
                    //           child: ClipRRect(
                    //             borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusDefault), topRight: Radius.circular(Dimensions.radiusDefault)),
                    //             child: Stack(clipBehavior: Clip.none, children: [
                    //               const CustomImage(
                    //                 image: '',
                    //                 fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                    //               ),
                    //
                    //               Positioned(
                    //                 top: 15, left: 0,
                    //                 child: Container(
                    //                   padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                    //                   decoration: BoxDecoration(
                    //                     borderRadius: const BorderRadius.only(topRight: Radius.circular(Dimensions.radiusSmall), bottomRight: Radius.circular(Dimensions.radiusSmall)),
                    //                     color: Theme.of(context).colorScheme.error.withOpacity(0.8),
                    //                   ),
                    //                   child: Text('New'.tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
                    //                 ),
                    //               ),
                    //
                    //               Positioned(
                    //                 top: 15, right: 15,
                    //                 child: Container(
                    //                   padding: const EdgeInsets.all(2),
                    //                   decoration: BoxDecoration(
                    //                     shape: BoxShape.circle,
                    //                     color: Theme.of(context).cardColor.withOpacity(0.8),
                    //                   ),
                    //                   child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                    //                 ),
                    //               ),
                    //             ]),
                    //           ),
                    //         ),
                    //
                    //         Expanded(
                    //           flex: 1,
                    //           child: Column(children: [
                    //             Expanded(
                    //               flex: 2,
                    //               child: Padding(
                    //                 padding: const EdgeInsets.only(left: 95),
                    //                 child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    //                   Expanded(child: Text('Peoples Care Pharmacy', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium)),
                    //                   const SizedBox(height: 2),
                    //
                    //                   Row(children: [
                    //                     const Icon(Icons.location_on_outlined, color: Colors.blue, size: 15),
                    //                     const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    //                     Expanded(child: Text('76A eighth evenue, New', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeExtraSmall))),
                    //                   ]),
                    //                 ]),
                    //               ),
                    //             ),
                    //
                    //             Expanded(
                    //               flex: 3,
                    //               child: Padding(
                    //                 padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                    //                 child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    //                   Container(
                    //                     padding: const EdgeInsets.symmetric(vertical: 3, horizontal: Dimensions.paddingSizeExtraSmall),
                    //                     decoration: BoxDecoration(
                    //                       color: Theme.of(context).primaryColor.withOpacity(0.1),
                    //                       borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                    //                       boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.1), spreadRadius: 1, blurRadius: 3)],
                    //                     ),
                    //                     child: Row(children: [
                    //
                    //                       Image.asset(Images.distanceLine, height: 15, width: 15),
                    //                       const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    //
                    //                       Text("8 km", style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                    //                       const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                    //
                    //                       Text('from_you'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeExtraSmall)),
                    //                     ]),
                    //                   ),
                    //
                    //                   CustomButton(
                    //                     height: 30, width: 65,
                    //                     radius: Dimensions.radiusSmall,
                    //                     onPressed: () {},
                    //                     buttonText: 'visit'.tr,
                    //                     color: Theme.of(context).primaryColor,
                    //                     textColor: Theme.of(context).cardColor,
                    //                     fontSize: Dimensions.fontSizeSmall,
                    //                   ),
                    //                 ]),
                    //               ),
                    //             ),
                    //           ]),
                    //         ),
                    //       ]),
                    //     ),
                    //
                    //     Positioned(
                    //       top: 60, left: 15,
                    //       child: Stack(
                    //         clipBehavior: Clip.none,
                    //         children: [
                    //           Container(
                    //             height: 65, width: 65,
                    //             padding: const EdgeInsets.all(2),
                    //             decoration: BoxDecoration(
                    //               color: Theme.of(context).cardColor.withOpacity(0.5),
                    //               borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    //             ),
                    //             child: ClipRRect(
                    //               borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    //               child: const CustomImage(
                    //                 image: '',
                    //                 fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                    //               ),
                    //             ),
                    //           ),
                    //
                    //           Positioned(
                    //             bottom: -5, right: 5, left: 5,
                    //             child: Container(
                    //               decoration: BoxDecoration(
                    //                 color: Theme.of(context).cardColor,
                    //                 borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    //               ),
                    //               child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    //                 Text('4.5', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                    //                 const SizedBox(width: 3),
                    //
                    //                 Icon(Icons.star, color: Theme.of(context).primaryColor, size: 15),
                    //               ]),
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // ),
                  );
                }),
          ) : SizedBox(
            height: 130,
            child: storeList != null ? ListView.builder(
              controller: ScrollController(),
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
              itemCount: storeList.length > 10 ? 10 : storeList.length,
              itemBuilder: (context, index){
                return Padding(
                  padding: const EdgeInsets.only(right: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeSmall, top: Dimensions.paddingSizeSmall),
                  child: StoreCard(store: storeList[index]),
                );
              },
            ) : PopularStoreShimmer(storeController: storeController),
          ),
        ]),
      );
    });
  }
}
class PopularStoreShimmer extends StatelessWidget {
  final StoreController storeController;
  const PopularStoreShimmer({Key? key, required this.storeController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: Dimensions.paddingSizeSmall),
      itemCount: 10,
      itemBuilder: (context, index){
        return Container(
          height: 150, width: 200,
          margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, bottom: 5),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
              boxShadow: [BoxShadow(color: Colors.grey[300]!, blurRadius: 10, spreadRadius: 1)],
          ),
          child: Shimmer(
            duration: const Duration(seconds: 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Container(
                height: 90, width: 200,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(Dimensions.radiusSmall)),
                    color: Colors.grey[300],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [

                    Container(height: 10, width: 100, color: Colors.grey[300]),
                    const SizedBox(height: 5),

                    Container(height: 10, width: 130, color: Colors.grey[300]),
                    const SizedBox(height: 5),

                    const RatingBar(rating: 0.0, size: 12, ratingCount: 0),
                  ]),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }
}

