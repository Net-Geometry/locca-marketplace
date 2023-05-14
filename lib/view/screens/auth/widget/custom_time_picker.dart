import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/auth/widget/min_max_time_picker.dart';
class CustomTimePicker extends StatelessWidget {
  final TextEditingController minTimeController;
  final TextEditingController maxTimeController;
  final FocusNode minTimeFocus;
  final FocusNode maxTimeFocus;
  const CustomTimePicker({Key? key, required this.minTimeController, required this.maxTimeController, required this.minTimeFocus, required this.maxTimeFocus}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<String> time = [];
    for(int i = 1; i < 60 ; i++){
      time.add(i.toString());
    }
    List<String> unit = ['min', 'hour', 'days'];

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge)),
      insetPadding: const EdgeInsets.all(30),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
        child: GetBuilder<AuthController>(
          builder: (authController) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('estimated_delivery_time'.tr , style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                  child: Text(
                    'this_item_will_be_shown_in_the_user_app_website'.tr,
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge,color: Theme.of(context).disabledColor),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  Text(
                    'minimum'.tr,
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge,color: Theme.of(context).disabledColor),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'maximum'.tr,
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge,color: Theme.of(context).disabledColor),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'unit'.tr,
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge,color: Theme.of(context).disabledColor),
                    textAlign: TextAlign.center,
                  ),
                ]),
                const SizedBox(height: Dimensions.paddingSizeDefault),

                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  // SizedBox(
                  //   width: 75,
                  //   child: CustomTextField(
                  //     hintText: 'minimum_delivery_time'.tr,
                  //     controller: minTimeController,
                  //     focusNode: minTimeFocus,
                  //     nextFocus: maxTimeFocus,
                  //     inputType: TextInputType.number,
                  //     isNumber: true,
                  //   ),
                  // ),

                  MinMaxTimePicker(
                    times: time, onChanged: (int index)=> authController.minTimeChange(index),
                  ),

                  MinMaxTimePicker(
                    times: time, onChanged: (int index)=> authController.maxTimeChange(index),
                  ),

                  MinMaxTimePicker(
                    times: unit, onChanged: (int index) => authController.maxTimeChange(index),
                  ),

                ]),

              ],
            );
          }
        ),
      ),
    );
  }
}
