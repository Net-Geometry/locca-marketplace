import 'package:sixam_mart/controller/banner_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/no_data_screen.dart';
import 'package:sixam_mart/view/screens/address/widget/address_widget.dart';
import 'package:sixam_mart/view/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';

class StoreCategoryWidget extends StatelessWidget {
  final SplashController splashController;
  StoreCategoryWidget({@required this.splashController});

  @override
  Widget build(BuildContext context) {
    return splashController.storeCategoryList != null ? splashController.storeCategoryList.length > 0 ? Ink(
      color: Theme.of(context).backgroundColor,
      child: Column(children: [

        GetBuilder<BannerController>(builder: (bannerController) {
          return bannerController.mainBannerList == null ? BannerView(
            bannerController: bannerController, bannerList: bannerController.mainBannerList,
          )
              : bannerController.mainBannerList.length == 0 ? SizedBox() : BannerView(
            bannerController: bannerController, bannerList: bannerController.mainBannerList,
          );
        }),

        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, mainAxisSpacing: Dimensions.PADDING_SIZE_SMALL,
            crossAxisSpacing: Dimensions.PADDING_SIZE_SMALL, childAspectRatio: (1/1),
          ),
          padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
          itemCount: splashController.storeCategoryList.length,
          shrinkWrap: true, physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () async {
                await Get.find<SplashController>().setStoreCategory(
                  splashController.storeCategoryList[index].id,
                  splashController.storeCategoryList[index].storeType,
                );
                HomeScreen.loadData(true);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                  color: Theme.of(context).cardColor,
                  boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 200], spreadRadius: 1, blurRadius: 5)],
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
                    child: CustomImage(
                      image: '${splashController.configModel.baseUrls.moduleImageUrl}/${splashController.storeCategoryList[index].image}',
                      height: 50, width: 50,
                    ),
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                  Center(child: Text(
                    splashController.storeCategoryList[index].name,
                    textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
                  )),

                ]),
              ),
            );
          },
        ),

        Text('deliver_to'.tr, style: robotoMedium),
        SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL),
        GetBuilder<LocationController>(builder: (locationController) {
          return locationController.addressList != null ? locationController.addressList.length > 0 ? SizedBox(
            height: 300,
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              itemCount: locationController.addressList.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Center(child: SizedBox(width: 700, child: AddressWidget(
                  address: locationController.addressList[index],
                  fromAddress: false,
                  onTap: () {},
                )));
              },
            ),
          ) : NoDataScreen(text: 'no_saved_address_found'.tr) : Expanded(child: Center(child: CircularProgressIndicator()));
        }),

      ]),
    ) : Center(child: Padding(
      padding: EdgeInsets.only(top: 50), child: Text('no_store_category_found'.tr),
    )) : Center(child: Padding(padding: EdgeInsets.only(top: 50), child: CircularProgressIndicator()));
  }
}
