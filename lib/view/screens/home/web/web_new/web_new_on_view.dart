import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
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

      Stack(children: [
        SizedBox(
          height: 215,
          child: ListView.builder(
            controller: scrollController,
            physics: const BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
            itemCount: 10,
            itemBuilder: (context, index){
              return Padding(
                padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeExtraSmall),
                child: Stack(
                  children: [
                    OnHover(
                      isItem: true,
                      child: Container(
                        width: 245,
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                        ),
                        child: Column(children: [
                          Expanded(
                            flex: 1,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusDefault), topRight: Radius.circular(Dimensions.radiusDefault)),
                              child: Stack(clipBehavior: Clip.none, children: [
                                const CustomImage(
                                  image: '',
                                  fit: BoxFit.cover, height: double.infinity, width: double.infinity,
                                ),

                                Positioned(
                                  top: 15, left: 0,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.only(topRight: Radius.circular(Dimensions.radiusSmall), bottomRight: Radius.circular(Dimensions.radiusSmall)),
                                      color: Theme.of(context).colorScheme.error.withOpacity(0.8),
                                    ),
                                    child: Text('New'.tr, style: robotoBold.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
                                  ),
                                ),

                                Positioned(
                                  top: 15, right: 15,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Theme.of(context).cardColor.withOpacity(0.8),
                                    ),
                                    child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                                  ),
                                ),
                              ]),
                            ),
                          ),

                          Expanded(
                            flex: 1,
                            child: Column(children: [
                              Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 95),
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    Expanded(child: Text('Peoples Care Pharmacy', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium)),
                                    const SizedBox(height: 2),

                                    Row(children: [
                                      const Icon(Icons.location_on_outlined, color: Colors.blue, size: 15),
                                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                      Expanded(child: Text('76A eighth evenue, Newfffffff', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor, fontSize: Dimensions.fontSizeExtraSmall))),
                                    ]),
                                  ]),
                                ),
                              ),

                              Expanded(
                                flex: 3,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).primaryColor.withOpacity(0.1),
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


                                    CustomButton(
                                      height: 40, width: 65,
                                      radius: Dimensions.radiusSmall,
                                      onPressed: () {},
                                      buttonText: 'visit'.tr,
                                      color: Theme.of(context).primaryColor,
                                      textColor: Theme.of(context).cardColor,
                                      fontSize: Dimensions.fontSizeSmall,
                                    ),
                                  ]),
                                ),
                              ),
                            ]),
                          ),
                        ]),
                      ),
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
      ]),
    ]);
  }
}
