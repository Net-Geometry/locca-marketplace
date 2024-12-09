import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../helper/time_picker_spinner.dart';

class CustomTimePicker extends StatelessWidget {
  const CustomTimePicker({super.key}) ;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(Dimensions.paddingSizeDefault ),
      child: Row(children: [

        // Text('time'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge,color: Theme.of(Get.context!).colorScheme.primary)),
        // const SizedBox(width: Dimensions.paddingSizeLarge,),
        TimePickerSpinner(
          is24HourMode: true,
          normalTextStyle: robotoRegular.copyWith(color: Colors.black54, fontSize: Dimensions.fontSizeSmall),
          highlightedTextStyle: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge*1, color: Colors.black,),
          spacing: Dimensions.paddingSizeDefault,
          itemHeight: Dimensions.fontSizeLarge + 2,
          itemWidth: 50,
          alignment: Alignment.topCenter,
          isForce2Digits: true,
          onTimeChange: (time) {
            print('=====time : ${time.hour}:${time.minute}:${time.second}');
            //createPostController.selectedTime = "${time.hour}:${time.minute}:${time.second}";
            //createPostController.buildSchedule(scheduleType: ScheduleType.schedule);
          },
        ),
      ]),
    );
  }
}