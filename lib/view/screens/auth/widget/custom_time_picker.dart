import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/base/time_picker_snipper.dart';
class CustomTimePicker extends StatelessWidget {
  final TextEditingController minTimeController;
  final TextEditingController maxTimeController;
  final FocusNode minTimeFocus;
  final FocusNode maxTimeFocus;
  const CustomTimePicker({Key? key, required this.minTimeController, required this.maxTimeController, required this.minTimeFocus, required this.maxTimeFocus}) : super(key: key);

  @override
  Widget build(BuildContext context) {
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
                  SizedBox(
                    width: 75,
                    child: CustomTextField(
                      hintText: 'minimum_delivery_time'.tr,
                      controller: minTimeController,
                      focusNode: minTimeFocus,
                      nextFocus: maxTimeFocus,
                      inputType: TextInputType.number,
                      isNumber: true,
                    ),
                  ),

                  SizedBox(
                    width: 75,
                    child: CustomTextField(
                      hintText: 'maximum_delivery_time'.tr,
                      controller: maxTimeController,
                      focusNode: maxTimeFocus,
                      inputType: TextInputType.number,
                      isNumber: true,
                      inputAction: TextInputAction.done,
                    ),
                  ),

                  SizedBox(
                    width: 75,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                      decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                      ),
                      child: DropdownButton<String>(
                        value: authController.deliveryTimeTypeList[authController.deliveryTimeTypeIndex],
                        items: authController.deliveryTimeTypeList.map((String? value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value!.tr),
                          );
                        }).toList(),
                        onChanged: (value) {
                          authController.setDeliveryTimeTypeIndex(value, true);
                        },
                        isExpanded: true,
                        underline: const SizedBox(),
                      ),
                    ),
                  ),

                ]),



                TimePickerSpinner(
                  is24HourMode: false,
                  normalTextStyle: robotoRegular.copyWith(color: Theme.of(context).hintColor,fontSize: Dimensions.fontSizeSmall),
                  highlightedTextStyle: robotoMedium.copyWith(
                    fontSize: Dimensions.fontSizeLarge*1, color: Theme.of(context).colorScheme.primary,
                  ),
                  spacing: Dimensions.paddingSizeDefault,
                  itemHeight: Dimensions.fontSizeLarge+2,
                  itemWidth: 50,
                  alignment: Alignment.topCenter,
                  isForce2Digits: true,
                  onTimeChange: (time) {
                    // createPostController.selectedTime = "${time.hour}:${time.minute}:${time.second}";
                  },
                ),
              ],
            );
          }
        ),
      ),
    );
  }
}
