import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/ripple_button.dart';
import 'rider_car_card.dart';

class RiderCarList extends StatelessWidget {
  const RiderCarList({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: UniqueKey(),
      padding: EdgeInsets.zero,
      gridDelegate:
      SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: Dimensions.PADDING_SIZE_LARGE,
        mainAxisSpacing: ResponsiveHelper.isDesktop(context) ?
        Dimensions.PADDING_SIZE_LARGE : 3,
        childAspectRatio: ResponsiveHelper.isMobile(context) ?  1.6 : 6,
        crossAxisCount: ResponsiveHelper.isMobile(context) ? 1 :2,
        mainAxisExtent:ResponsiveHelper.isMobile(context) ? 245 : 125,
      ),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 3,
      itemBuilder: (context,index){
        return Stack(
          children: [
            RiderCarCard(),
            Positioned.fill(child: RippleButton(onTap: () {
              Get.toNamed(RouteHelper.getCarDetailsScreen(),);
            }))
          ],
        );
      },
    );
  }
}
