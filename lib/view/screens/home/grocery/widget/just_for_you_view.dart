import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/campaign_controller.dart';
import 'package:sixam_mart/controller/item_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';

class JustForYouView extends StatefulWidget {
  const JustForYouView({Key? key}) : super(key: key);

  @override
  State<JustForYouView> createState() => _JustForYouViewState();
}

class _JustForYouViewState extends State<JustForYouView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
      child: GetBuilder<CampaignController>(
        builder: (campaignController) {
          return (campaignController.itemCampaignList != null && campaignController.itemCampaignList!.isEmpty) ? const SizedBox() : Column(children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
              child: TitleWidget(
                title: 'just_for_you'.tr,
                onTap: () => Get.toNamed(RouteHelper.getItemCampaignRoute()),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
              child: SizedBox(
                height: 300, width: Get.width,
                child: Swiper(
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        Get.find<ItemController>().navigateToItemPage(campaignController.itemCampaignList![index], context, isCampaign: true);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          color: Theme.of(context).cardColor,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          child: CustomImage(
                            image: '${Get.find<SplashController>().configModel!.baseUrls!.campaignImageUrl}'
                                '/${campaignController.itemCampaignList![index].image}',
                            height: 300, width: 250,
                          ),
                        ),
                      ),
                    );
                  },
                  itemCount: campaignController.itemCampaignList!.length,
                  itemWidth: 250,
                  layout: SwiperLayout.STACK,
                  axisDirection: AxisDirection.right,
                ),
              ),
            ),
          ]);
        }
      ),
    );
  }
}
