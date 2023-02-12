import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'widgets/car_cost.dart';
import 'widgets/car_info.dart';
import 'widgets/provider_details.dart';

class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomAppBar(title: 'car_details'.tr),
      body: Padding(
        padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Column(
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(Dimensions.PADDING_SIZE_SMALL)),
                        child: CustomImage(
                            height: 200,
                            width: double.infinity,
                            image: 'https://images.pexels.com/photos/210019/pexels-photo-210019.jpeg?auto=compress&cs=tinysrgb&w=800')),
                    SizedBox(height: 170,)
                  ],
                ),
                CarInfo(),
              ],
            ),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            CarCost(),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            ProviderDetails(),
          ],
        ),
      ),
      bottomSheet: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: kElevationToShadow[4],
        ),
        child: Padding(
          padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: context.width / 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          'total'.tr,
                          style: robotoRegular.copyWith(
                              color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.4),
                          ),),
                        Text(
                          '(6.3 km)',
                          style: robotoRegular.copyWith(
                              color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.4),
                          ),),

                      ],
                    ),
                    Text('\$689.87',style: robotoMedium.copyWith(
                      fontSize: Dimensions.fontSizeDefault,
                        color: Theme.of(context).primaryColor),)
                  ],
                ),
              ),
              CustomButton(
                width: 140,
                fontSize: Dimensions.fontSizeDefault,
                onPressed: () => Get.toNamed(RouteHelper.getBookingCheckoutScreen()),
                buttonText: 'rent_this_car'.tr,
              ),
            ],
          ),
        ),
      ),
    );
  }


}
