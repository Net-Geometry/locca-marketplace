import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../helper/time_picker_spinner.dart';

class CustomTimePicker extends StatelessWidget {
  final DateTime? selectTripTime;
  const CustomTimePicker({super.key, this.selectTripTime}) ;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(Dimensions.paddingSizeDefault ),
      child: TimePickerSpinner(
        time: selectTripTime,
        is24HourMode: false,
        normalTextStyle: robotoRegular.copyWith(color: Colors.black54, fontSize: Dimensions.fontSizeSmall),
        highlightedTextStyle: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge*1, color: Colors.black,),
        spacing: Dimensions.paddingSizeDefault,
        itemHeight: Dimensions.fontSizeLarge + 2,
        itemWidth: 50,
        alignment: Alignment.topCenter,
        isForce2Digits: true,
        onTimeChange: (time) {
          print('=====time : ${time.hour}:${time.minute}:${time.second} // => $time');
          Get.find<TaxiLocationController>().setTripTime(time);
        },
      ),
    );
  }
}