import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'price_stack_tag.dart';

class TopRatedCars extends StatelessWidget {
  const TopRatedCars({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
        Text(
            'top_rated_cars'.tr,
            style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault)),
        SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
        Container(
          height: 177,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context,index){
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                width: Get.width / 2.6,
                decoration: BoxDecoration(
                  color:Theme.of(context).cardColor, borderRadius: BorderRadius.circular(5),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      offset: Offset(0, 3.75), blurRadius: 9.29,
                    )
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(Dimensions.PADDING_SIZE_EXTRA_SMALL),
                  child: Column(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Stack(
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.all(Radius.circular(5)),
                                    child: Image.asset(
                                      Images.demo_car,
                                      height: 130,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  ReviewStackTag(value: "5.0, (45 Review)")
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
                        Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Range Rover -2020",
                              style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),)),
                        SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
                        Row(
                          children: [
                            ClipRRect(
                                borderRadius: BorderRadius.all(Radius.circular(3)),
                                child: CustomImage(height: 18, width: 18, image: 'image')),
                            SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
                            Text("ABC rent a car",style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),)
                          ],
                        )
                      ]),
                ),
              ),
            );
          }),
        )


      ],
    );
  }
}
