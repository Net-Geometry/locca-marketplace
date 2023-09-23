import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/title_widget.dart';

class PopularStoreView extends StatelessWidget {
  const PopularStoreView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeDefault),
          child: TitleWidget(
            title: 'popular_stores'.tr,
            onTap: () {},
          ),
        ),

        SizedBox(
          height: 170,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeExtraSmall),
                child: Container(
                  width: 260,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 0))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    child: Stack(
                      children: [
                        const CustomImage(
                          image: '',
                          fit: BoxFit.cover, width: double.infinity, height: 170,
                        ),

                        Positioned(
                          bottom: 0, left: 0, right: 0,
                          child: Container(
                            width: double.infinity, height: 87,
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3), width: 1),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(100),
                                      child: const CustomImage(
                                        image: '',
                                        height: 40, width: 40,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: Dimensions.paddingSizeDefault),
                                  
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Royel Crown', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoMedium),
                                        Text('24th Street, avenue -2, Manhaten New York', maxLines: 1, overflow: TextOverflow.ellipsis, style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),

                                        Row(
                                          children: [
                                            Row(
                                              children: [
                                                Icon(Icons.star, color: Theme.of(context).primaryColor, size: 15),
                                                const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                                Text('4.5', style: robotoRegular),
                                                const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                                                Text('(25+)', style: robotoRegular.copyWith(color: Theme.of(context).disabledColor)),
                                              ],
                                            ),
                                            const SizedBox(width: Dimensions.paddingSizeDefault),
                                            Text('1245 + items', style: robotoRegular.copyWith(color: Theme.of(context).primaryColor)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

      ]),
    );
  }
}
