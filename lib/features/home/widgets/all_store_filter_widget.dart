// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:sixam_mart/features/home/widgets/filter_view.dart';
// import 'package:sixam_mart/features/home/widgets/store_filter_button_widget.dart';
// import 'package:sixam_mart/features/language/controllers/language_controller.dart';
// import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
// import 'package:sixam_mart/features/store/controllers/store_controller.dart';
// import 'package:sixam_mart/helper/responsive_helper.dart';
// import 'package:sixam_mart/util/dimensions.dart';
// import 'package:sixam_mart/util/styles.dart';
//
// class AllStoreFilterWidget extends StatelessWidget {
//   const AllStoreFilterWidget({super.key, });
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<StoreController>(
//       builder: (storeController) {
//         return Center(
//           child: Container(
//             transform: Matrix4.translationValues(0, -2, 0),
//             color: Theme.of(context).colorScheme.surface,
//             padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault),
//             child: Row(children: [
//               Expanded(child: Padding(
//                 padding: EdgeInsets.only(right: Get.find<LocalizationController>().isLtr ? 0 : 10),
//                 child: Text(
//                   '${storeController.storeModel?.totalSize ?? 0} ${Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText! ? 'restaurants'.tr : 'stores'.tr}',
//                   style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
//                 ),
//               )),
//
//               FilterView(storeController: storeController),
//             ]),
//             // child: Column(children: [
//             //
//             //   Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//             //     Text(
//             //     '${storeController.storeModel?.totalSize ?? 0} ${Get.find<SplashController>().configModel!.moduleConfig!.module!.showRestaurantText! ? 'restaurants'.tr : 'stores'.tr}',
//             //       // 'all_restaurants'.tr,
//             //       style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
//             //     ),
//             //     Flexible(
//             //       child: Text(
//             //         '${storeController.storeModel != null ? storeController.storeModel!.totalSize : 0} ${'restaurants_near_you'.tr}',
//             //         maxLines: 1, overflow: TextOverflow.ellipsis,
//             //         style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeSmall),
//             //       ),
//             //     ),
//             //   ]),
//             //   const SizedBox(height: Dimensions.paddingSizeSmall),
//             //
//             //   filter(context, storeController),
//             // ]),
//           ),
//         );
//       }
//     );
//   }
//
//   // Widget filter(BuildContext context, StoreController storeController) {
//   //   return SizedBox(
//   //     height: ResponsiveHelper.isDesktop(context) ? 40 : 30,
//   //     child: ListView(
//   //       scrollDirection: Axis.horizontal,
//   //       shrinkWrap: true,
//   //       children: [
//   //         ResponsiveHelper.isDesktop(context) ? const SizedBox() : FilterView(storeController: storeController),
//   //         const SizedBox(width: Dimensions.paddingSizeSmall),
//   //
//   //         StoreFilterButtonWidget(
//   //           buttonText: 'top_rated'.tr,
//   //           onTap: () => storeController.setStoreType('top_rated'),
//   //           isSelected: storeController.storeType == 'top_rated',
//   //         ),
//   //         const SizedBox(width: Dimensions.paddingSizeSmall),
//   //
//   //         StoreFilterButtonWidget(
//   //           buttonText: 'discounted'.tr,
//   //           onTap: () => storeController.setDiscount(),
//   //           isSelected: storeController.discount == 1,
//   //         ),
//   //         const SizedBox(width: Dimensions.paddingSizeSmall),
//   //
//   //         StoreFilterButtonWidget(
//   //           buttonText: 'veg'.tr,
//   //           onTap: () => storeController.setVeg(),
//   //           isSelected: storeController.veg == 1,
//   //         ),
//   //         const SizedBox(width: Dimensions.paddingSizeSmall),
//   //
//   //         StoreFilterButtonWidget(
//   //           buttonText: 'non_veg'.tr,
//   //           onTap: () => storeController.setNonVeg(),
//   //           isSelected: storeController.nonVeg == 1,
//   //         ),
//   //         const SizedBox(width: Dimensions.paddingSizeSmall),
//   //
//   //         ResponsiveHelper.isDesktop(context) ? FilterView(storeController: storeController) : const SizedBox(),
//   //
//   //       ],
//   //     ),
//   //   );
//   // }
// }
