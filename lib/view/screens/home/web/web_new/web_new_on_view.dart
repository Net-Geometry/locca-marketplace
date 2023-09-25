import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/card_design/store_card_with_distance.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/hover/on_hover.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';

class WebNewOnView extends StatelessWidget {
  const WebNewOnView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return Column(children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
        child: TitleWidget(
          title: '${'new_on'.tr} ${AppConstants.appName}',
          onTap: () => Get.toNamed(RouteHelper.getAllStoreRoute('latest')),
        ),
      ),

      GetBuilder<StoreController>(
        builder: (storeController) {
          List<Store>? storeList = storeController.popularStoreList;
          return storeList != null && storeList.isNotEmpty ? Stack(children: [
            SizedBox(
              height: 215,
              child: ListView.builder(
                controller: scrollController,
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
                itemCount: storeList.length,
                itemBuilder: (context, index){
                  return Padding(
                    padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeExtraSmall),
                    child: Stack(
                      children: [
                        OnHover(
                          isItem: true,
                          child: StoreCardWithDistance(store: storeList[index], storeController: storeController),
                        ),

                        Positioned(
                            top: 60, left: 15,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  height: 65, width: 65,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor.withOpacity(0.5),
                                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                    child: const CustomImage(
                                      image: '',
                                      fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  bottom: -5, right: 5, left: 5,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                    ),
                                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                      Text('4.5', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                                      const SizedBox(width: 3),

                                      Icon(Icons.star, color: Theme.of(context).primaryColor, size: 15),
                                    ]),
                                  ),
                                ),
                              ],
                            ),
                        ),
                      ],
                    ),
                  );
                }),
            ),

            Positioned(
              top: 70, right: 0,
              child: ArrowIconButton(
                onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
              ),
            ),
          ]) : const SizedBox();
        }
      ),
    ]);
  }
}
