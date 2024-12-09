import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_time_picker.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class DateTimePickerSheet extends StatelessWidget {
  // const DateTimePickerSheet({super.key});

  String _selectedDate = '';

  String _dateCount = '';

  String _range = '';

  String _rangeCount = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(Dimensions.radiusLarge), topRight: Radius.circular(Dimensions.radiusLarge)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
      child: Column(mainAxisSize: MainAxisSize.min, children: [

          Container(
            margin: const EdgeInsets.only(top: 10),
            width: 33, height: 4.0,
            decoration: BoxDecoration(
              color: Theme.of(context).disabledColor, borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            ),
          ),

          //cross icon
          Container(
              padding: const EdgeInsets.only(right: 10),
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
              )
          ),

          //heading
          Text('set_date_and_time'.tr, style: robotoMedium.copyWith(fontSize: 16),),
          const SizedBox(height: 16),

          //calender
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade100, width: 1)),
            height: 250,
            padding: const EdgeInsets.only(top: 15, right: 15, left: 15),
            child: SfDateRangePicker(
              backgroundColor: Colors.white,
              headerStyle: DateRangePickerHeaderStyle(
                backgroundColor: Colors.transparent,
                textAlign: TextAlign.center,
                textStyle: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
              ),
              selectionMode: DateRangePickerSelectionMode.single,
              initialSelectedDate: DateTime.now(),
            ),
          ),


          //TimePicker
          Container(
            margin: const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.grey.shade100, width: 1),
            ),
            alignment: Alignment.center,
            child: Row(mainAxisSize: MainAxisSize.min, children: [

              Text('time'.tr, style: robotoMedium),


              CustomTimePicker(),
              // const Expanded(child:CustomTimePicker()),
              const SizedBox(width: 15),

              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).disabledColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                child: Row(mainAxisSize: MainAxisSize.min, children: [

                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    ),
                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                    child: Text(
                      'am'.tr, style: robotoMedium.copyWith(color: Theme.of(context).textTheme.bodyMedium!.color),
                    ),
                  ),
                  const SizedBox(width: Dimensions.paddingSizeSmall),

                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    ),
                    padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                    child: Text(
                      'pm'.tr, style: robotoMedium.copyWith(color: Theme.of(context).textTheme.bodyMedium!.color),
                    ),
                  ),
                  // TextButton(
                  //   onPressed: () {},
                  //   child: Text('AM', style: robotoRegular.copyWith (fontSize:14, color: Colors.grey.shade600),),
                  // ),
                  //
                  // ElevatedButton(
                  //   onPressed: () {},
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: Theme.of(context).primaryColor,
                  //     padding: const EdgeInsets.symmetric(vertical: 8),
                  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  //   ),
                  //   child: Text('PM', style: robotoBold.copyWith(color: Colors.white, fontSize: 14)),
                  // ),

                ]),
              ),
            ]),
          ),
          const SizedBox(height: 20,),

          Row(children: [
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                side: BorderSide(color: Theme.of(context).primaryColor),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              ),
              child: Text('Pickup Now', style: TextStyle(fontSize: 14, color: Theme.of(context).primaryColor),),
            ),
            const Spacer(),

            TextButton(
              onPressed: () {Get.back();},
              child: const Text('Cancel', style: TextStyle(fontSize:14, color: Colors.black),),
            ),
            const SizedBox(width: 9),

            TaxiCommonButton(label: 'Okay', color: Theme.of(context).primaryColor, onPressed: (){}, minHeight: 35, minWidth: 68,)
          ],),
        ],
      ),
    );
  }
}