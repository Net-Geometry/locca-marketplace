import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/arrow_icon_button.dart';
import 'package:sixam_mart/view/screens/home/web/widgets/sorting_text_button.dart';

class BasicMedicineNearbyView extends StatelessWidget {
  const BasicMedicineNearbyView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();

    return Column(children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraLarge),
        child: Row(children: [
          Text('basic_medicine_nearby'.tr, style: robotoMedium.copyWith(fontSize: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeExtraLarge : Dimensions.fontSizeLarge)),
          const Spacer(),

          SortingTextButton(
            title: 'all'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'New'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'fever'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'baby_care'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'woman_care'.tr,
            onTap: () {},
          ),
          const SizedBox(width: Dimensions.paddingSizeExtraSmall),

          SortingTextButton(
            title: 'mens'.tr,
            onTap: () {},
          ),
        ]),
      ),

      Stack(children: [
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          ),
          child: SizedBox(
            height: 250, width: Get.width,
            child: ListView.builder(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              itemCount: 10,
              itemBuilder: (context, index) {
                const int cartQty = 0;
                return Padding(
                  padding: EdgeInsets.only(left: index == 0 ? 0 : Dimensions.paddingSizeDefault),
                  child: Container(
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      color: Theme.of(context).cardColor,
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Expanded(
                        flex: 5,
                        child: Stack(children: [
                          const Padding(
                            padding: EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall, left: Dimensions.paddingSizeExtraSmall, right: Dimensions.paddingSizeExtraSmall),
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(Dimensions.radiusSmall)),
                              child: CustomImage(
                                placeholder: Images.placeholder,
                                image: '',
                                fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                              ),
                            ),
                          ),

                          //ToDo favorite icon
                          Positioned(
                            top: 15, right: 15,
                            child: InkWell(
                              onTap: () {

                              },
                              child: Container(
                                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).cardColor,
                                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 1))],
                                ),
                                child: Icon(Icons.favorite_border, color: Theme.of(context).primaryColor, size: 20),
                              ),
                            ),
                          ),

                          //TODO: Place Offer Tag
                          Positioned(
                            top: 15, left: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: 2),
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(topRight: Radius.circular(Dimensions.radiusSmall), bottomRight: Radius.circular(Dimensions.radiusSmall)),
                                color: Theme.of(context).colorScheme.error.withOpacity(0.8),
                              ),
                              child: Text("-23%", style: robotoBold.copyWith(color: Theme.of(context).cardColor)),
                            ),
                          ),


                          //TODO: Place Add to cart button
                          Positioned(
                            bottom: 10, right: 20,
                            child: cartQty == 1 ? Container(
                              height: 24, width: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(context).cardColor,
                              ),
                              child: Icon(Icons.add, color: Theme.of(context).primaryColor, size: 20),
                            ) : Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                              ),
                              child: Row(children: [
                                InkWell(
                                  onTap: () {

                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                    child: Icon(
                                      Icons.remove, size: 16, color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                                  child: Text(
                                    cartQty.toString(),
                                    style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor),
                                  ),
                                ),

                                InkWell(
                                  onTap: () {

                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                    child: Icon(
                                      Icons.add, size: 16, color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ),
                              ]),
                            ),
                          ),
                        ],
                        ),
                      ),

                      Expanded(
                        flex: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                            Text("Beximco", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                            Text("Napa 5000mg", style: robotoBold),

                            Row( children: [
                              Flexible(child: Text(
                                  PriceConverter.convertPrice(23),
                                  style: robotoRegular.copyWith(
                                    fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).disabledColor,
                                    decoration: TextDecoration.lineThrough,
                                  ))),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                              Text(
                                PriceConverter.convertPrice(40, discount: 23, discountType: ""),
                                style: robotoMedium, textDirection: TextDirection.ltr,
                              ),
                              const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                              Text("10 pcs", style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                            ]),
                          ],
                          ),
                        ),
                      ),
                    ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        Positioned(
          top: 100, right: 0,
          child: ArrowIconButton(
            onTap: () => scrollController.animateTo(scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut),
          ),
        ),

      ]),

    ]);
  }
}


