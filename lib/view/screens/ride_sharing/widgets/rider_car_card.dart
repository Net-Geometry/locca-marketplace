import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_image.dart';

class RiderCarCard extends StatelessWidget {
  const RiderCarCard({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_EXTRA_SMALL),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
          boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],

        ),
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(Dimensions.RADIUS_SMALL)),
                  child: CustomImage(image: 'https://images.pexels.com/photos/210019/pexels-photo-210019.jpeg?auto=compress&cs=tinysrgb&w=800',height: 130,width: Get.width,)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal:Dimensions.PADDING_SIZE_SMALL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                    Text("Range Rover-2020",style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault),),
                    SizedBox(height: 8,),
                    Row(
                      children: [
                        Image.asset(Images.star_fill,height: 10,width: 10,),
                        SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
                        Text('5.0,',style: robotoRegular.copyWith(
                          fontSize: Dimensions.fontSizeSmall,
                        ),),
                        Text(
                          "(45 Review)",
                          style: robotoRegular.copyWith(
                            fontSize: Dimensions.fontSizeSmall,
                            color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.5),
                          ),)
                      ],
                    ),
                    SizedBox(height: 8,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              carFeatureItem(Images.rider_seat, 'Four'),
                              SizedBox(width: Dimensions.PADDING_SIZE_LARGE,),
                              carFeatureItem(Images.ac_icon, 'Ac'),
                              SizedBox(width: Dimensions.PADDING_SIZE_LARGE,),
                              carFeatureItem(Images.rider_km, '220km/h'),
                            ],
                          ),
                        ),
                        SizedBox(height: 8,),

                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                  text: '\$',
                                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                              TextSpan(
                                  text: '85',
                                  style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge)),
                              TextSpan(
                                  text: '/hr',
                                  style: robotoBold.copyWith(
                                      color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.5),
                                      fontSize: Dimensions.fontSizeSmall)),
                            ],
                          ),
                        ),

                      ],
                    ),


                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget carFeatureItem(String imagePath,String title){
    return Row(
      children: [
        Image.asset(imagePath,height: 13,),
        SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
        Text(title),
      ],
    );
  }
}
