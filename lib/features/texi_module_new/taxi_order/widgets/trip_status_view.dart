import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/common/enums/trip_status_enum.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
class TripStatusView extends StatelessWidget {
  final String status;
  const TripStatusView({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return status == TripStatusEnum.pending.name ? Column(spacing: Dimensions.paddingSizeLarge, children: [
      const SizedBox(),

      Image.asset(Images.taxiPending, height: 80),

      RichText(text: TextSpan(children: <TextSpan>[

        TextSpan(text: 'your_booking_is'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor)),

        TextSpan(text: ' ${'pending'.tr},\n', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).textTheme.bodyLarge!.color)),

        TextSpan(text: 'please_wait_for_vendor_confirmation'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor))

      ]),textAlign: TextAlign.center),
    ]) : const SizedBox();
  }
}
