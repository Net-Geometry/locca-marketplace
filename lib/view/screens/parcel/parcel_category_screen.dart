import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/screens/home/web/module_widget.dart';
import 'package:sixam_mart/view/screens/parcel/widget/deliver_item_card.dart';
import 'package:sixam_mart/view/screens/parcel/widget/get_service_video.dart';
import 'package:sixam_mart/view/screens/parcel/widget/sevice_info_list.dart';

class ParcelCategoryScreen extends StatefulWidget {
  const ParcelCategoryScreen({Key? key}) : super(key: key);

  @override
  State<ParcelCategoryScreen> createState() => _ParcelCategoryScreenState();
}

class _ParcelCategoryScreenState extends State<ParcelCategoryScreen> {

  @override
  void initState() {
    super.initState();

    if(Get.find<AuthController>().isLoggedIn() && Get.find<UserController>().userInfoModel == null) {
      Get.find<UserController>().getUserInfo();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResponsiveHelper.isDesktop(context) ? null : CustomAppBar(
        title: 'parcel'.tr, leadingIcon: Images.moduleIcon,
        onBackPressed: () => Get.find<SplashController>().setModule(null),
        backButton: (Get.find<SplashController>().module != null && Get.find<SplashController>().configModel!.module == null),
      ),
      body: GetBuilder<ParcelController>(builder: (parcelController) {
        return Stack(clipBehavior: Clip.none, children: [

          SingleChildScrollView(
            padding: ResponsiveHelper.isDesktop(context) ? null : const EdgeInsets.all(Dimensions.paddingSizeLarge),
            child: FooterView(child: SizedBox(width: Dimensions.webMaxWidth,
                child: Column(crossAxisAlignment: ResponsiveHelper.isDesktop(context) ? CrossAxisAlignment.center : CrossAxisAlignment.start, children: [

                  Center(child: ClipRRect(
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      child: Container(
                          color: Theme.of(context).primaryColor.withOpacity(0.1),
                          child: Image.asset(Images.parcel, height: ResponsiveHelper.isDesktop(context) ? 395 : 150, width: Get.width)))),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  Text('what_deliver_everything'.tr,
                      style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),

                  Text('what_are_you_wish_to_send'.tr, style: robotoRegular),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  parcelController.parcelCategoryList != null ? parcelController.parcelCategoryList!.isNotEmpty ? GridView.builder(
                    controller: ScrollController(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.isDesktop(context) ? 3 : 2,
                      childAspectRatio: ResponsiveHelper.isDesktop(context) ? (1/0.25) : (1/0.40),
                      crossAxisSpacing: Dimensions.paddingSizeSmall, mainAxisSpacing: Dimensions.paddingSizeSmall,
                    ),
                    itemCount: parcelController.parcelCategoryList!.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => Get.toNamed(RouteHelper.getParcelLocationRoute(parcelController.parcelCategoryList![index])),
                        child: DeliverItemCard(
                          isDeliverItem: true,
                          image: '${Get.find<SplashController>().configModel!.baseUrls!.parcelCategoryImageUrl}'
                              '/${parcelController.parcelCategoryList![index].image}',
                          itemName: parcelController.parcelCategoryList![index].name!,
                          description: parcelController.parcelCategoryList![index].description!,
                        ),
                      );
                    },
                  ) : Center(child: Text('no_parcel_category_found'.tr)) : ParcelShimmer(isEnabled: parcelController.parcelCategoryList == null),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  parcelController.parcelCategoryList != null ? parcelController.parcelCategoryList!.isNotEmpty ? GridView.builder(
                    controller: ScrollController(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.isDesktop(context) ? 3 : ResponsiveHelper.isTab(context) ? 2 : 1,
                      childAspectRatio: ResponsiveHelper.isDesktop(context) ? (1/0.25) : (1/0.20),
                      crossAxisSpacing: Dimensions.paddingSizeSmall, mainAxisSpacing: Dimensions.paddingSizeSmall,
                    ),
                    itemCount: parcelController.parcelCategoryList!.length - 1,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () => Get.toNamed(RouteHelper.getParcelLocationRoute(parcelController.parcelCategoryList![index])),
                        child: DeliverItemCard(
                          image: '${Get.find<SplashController>().configModel!.baseUrls!.parcelCategoryImageUrl}'
                              '/${parcelController.parcelCategoryList![index].image}',
                          itemName: parcelController.parcelCategoryList![index].name!,
                          description: parcelController.parcelCategoryList![index].description!,
                        ),
                      );
                    },
                  ) : Center(child: Text('no_parcel_category_found'.tr)) : ParcelShimmer(isEnabled: parcelController.parcelCategoryList == null),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text('easiest_way_to_get_services'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge))),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  ResponsiveHelper.isDesktop(context) ? const Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    Expanded(child: GetServiceVideo()),
                    SizedBox(width: 125),
                    Expanded(child: ServiceInfoList()),
                  ]) : const Column(children: [
                    GetServiceVideo(),
                    SizedBox(height: Dimensions.paddingSizeLarge),
                    ServiceInfoList(),
                    ],
                  ),

                  SizedBox(height: ResponsiveHelper.isDesktop(context) ? 0 : 100),
                ]))),
              ),

              ResponsiveHelper.isDesktop(context) ? const Positioned(top: 150, right: 0, child: ModuleWidget()) : const SizedBox(),

        ]);
      }),
    );
  }
}


class ParcelShimmer extends StatelessWidget {
  final bool isEnabled;
  const ParcelShimmer({Key? key, required this.isEnabled}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveHelper.isDesktop(context) ? 3 : ResponsiveHelper.isTab(context) ? 2 : 1,
        childAspectRatio: (1/(ResponsiveHelper.isMobile(context) ? 0.20 : 0.20)),
        crossAxisSpacing: Dimensions.paddingSizeSmall, mainAxisSpacing: Dimensions.paddingSizeSmall,
      ),
      itemCount: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ),
          child: Shimmer(
            duration: const Duration(seconds: 2),
            enabled: isEnabled,
            child: Row(children: [

              Container(
                height: 50, width: 50, alignment: Alignment.center,
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                decoration: BoxDecoration(color: Colors.grey[300], shape: BoxShape.circle),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(height: 15, width: 200, color: Colors.grey[300]),
                const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                Container(height: 15, width: 100, color: Colors.grey[300]),
              ])),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              //const Icon(Icons.keyboard_arrow_right),

            ]),
          ),
        );
      },
    );
  }
}

