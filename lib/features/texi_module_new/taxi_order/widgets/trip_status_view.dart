import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/common/enums/trip_status_enum.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
class TripStatusView extends StatelessWidget {
  final TripDetailsModel tripDetailsModel;
  const TripStatusView({super.key, required this.tripDetailsModel});

  @override
  Widget build(BuildContext context) {
    print('=====xx====> ${DateConverter.durationFromNow(tripDetailsModel.estimatedTripEndTime!)}');
    return Column(spacing: Dimensions.paddingSizeLarge, children: [
      const SizedBox(),

      Image.asset(Images.taxiPending, height: 80),

      tripDetailsModel.tripStatus == TripStatusEnum.pending.name ? RichText(textAlign: TextAlign.center, text: TextSpan(children: <TextSpan>[

        TextSpan(text: 'your_booking_is'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor)),

        TextSpan(text: ' ${'pending'.tr},\n', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).textTheme.bodyLarge!.color)),

        TextSpan(text: 'please_wait_for_vendor_confirmation'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor))

      ])) : tripDetailsModel.tripStatus == TripStatusEnum.confirmed.name ? RichText(textAlign: TextAlign.center, text: TextSpan(children: <TextSpan>[

        TextSpan(text: 'your_booking_is'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor)),

        TextSpan(text: ' ${'confirmed'.tr},\n', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).textTheme.bodyLarge!.color)),

        TextSpan(text: 'driver_will_arrive_soon_to_the_pickup_location'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).disabledColor))

      ])) : tripDetailsModel.tripStatus == TripStatusEnum.ongoing.name ? Column(spacing: Dimensions.paddingSizeSmall, children: [
        Text('you_will_be_reached_your_destination_approximately'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500), textAlign: TextAlign.center,),

        Text(
          DateConverter.durationFromNow(tripDetailsModel.estimatedTripEndTime!) < 20
              ? DateConverter.durationFromNow(tripDetailsModel.estimatedTripEndTime!) > 0
              ? '${DateConverter.durationFromNow(tripDetailsModel.estimatedTripEndTime!) - 5} - ${DateConverter.durationFromNow(tripDetailsModel.estimatedTripEndTime!)}'
              : '1 - 5 ${'min'.tr}'
              : DateConverter.dateTimeStringToDateTime(tripDetailsModel.estimatedTripEndTime!),
          style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
        ),

      ]) : const SizedBox(),

    ]);
  }
}
