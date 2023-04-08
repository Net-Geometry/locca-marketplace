import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/screens/order/widget/custom_stepper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrackingStepperWidget extends StatelessWidget {
  final String? status;
  final bool takeAway;
  const TrackingStepperWidget({Key? key, required this.status, required this.takeAway}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int status = -1;
    if(status == 'pending') {
      status = 0;
    }else if(status == 'accepted' || status == 'confirmed') {
      status = 1;
    }else if(status == 'processing') {
      status = 2;
    }else if(status == 'handover') {
      status = takeAway ? 3 : 2;
    }else if(status == 'picked_up') {
      status = 3;
    }else if(status == 'delivered') {
      status = 4;
    }

    return Container(
      padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
      ),
      child: Row(children: [
        CustomStepper(
          title: 'order_placed'.tr, isActive: status > -1, haveLeftBar: false, haveRightBar: true, rightActive: status > 0,
        ),
        CustomStepper(
          title: 'order_confirmed'.tr, isActive: status > 0, haveLeftBar: true, haveRightBar: true, rightActive: status > 1,
        ),
        CustomStepper(
          title: 'preparing_item'.tr, isActive: status > 1, haveLeftBar: true, haveRightBar: true, rightActive: status > 2,
        ),
        CustomStepper(
          title: takeAway ? 'ready_for_handover'.tr : 'delivery_on_the_way'.tr, isActive: status > 2, haveLeftBar: true, haveRightBar: true, rightActive: status > 3,
        ),
        CustomStepper(
          title: 'delivered'.tr, isActive: status > 3, haveLeftBar: true, haveRightBar: false, rightActive: status > 4,
        ),
      ]),
    );
  }
}
