import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_time_picker.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/helper/date_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class DateTimePickerSheet extends StatefulWidget {
  final bool fromCart;
  const DateTimePickerSheet({super.key, required this.fromCart});

  @override
  State<DateTimePickerSheet> createState() => _DateTimePickerSheetState();
}

class _DateTimePickerSheetState extends State<DateTimePickerSheet> {

  DateTime? selectTripDate;
  DateTime? selectTripTime;

  @override
  void initState() {
    super.initState();

    selectTripDate = Get.find<TaxiLocationController>().selectedTripDate;
    selectTripTime = Get.find<TaxiLocationController>().selectedTripTime;
  }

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
        Text('set_date_and_time'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),),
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
            onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
              DateTime selectedDate = DateConverter.dateTimeStringToDate(args.value.toString());
              print('=====selected date: $selectedDate');
              Get.find<TaxiLocationController>().setTripDate(selectedDate);
              setState(() {
                selectTripDate = selectedDate;
              });
            },
            selectionMode: DateRangePickerSelectionMode.single,
            initialSelectedDate: selectTripDate ?? DateTime.now(),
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
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [

            Text('time'.tr, style: robotoMedium),

            CustomTimePicker(selectTripTime: selectTripTime),

          ]),
        ),
        const SizedBox(height: 20,),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeLarge),
            child: Row(children: [
              TextButton(
                onPressed: () {
                  Get.find<TaxiLocationController>().setTripTime(DateTime.now());
                  Get.find<TaxiLocationController>().setTripDate(DateTime.now());
                  Get.find<TaxiLocationController>().setFinalTripDateTime(DateTime.now());
                  Get.back();
                },
                style: TextButton.styleFrom(
                  side: BorderSide(color: Theme.of(context).primaryColor),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                ),
                child: Text(
                  'pickup_now'.tr,
                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).textTheme.bodyMedium!.color),
                ),
              ),
              const Spacer(),

              TextButton(
                onPressed: () => Get.back(),
                child: Text('cancel'.tr, style: robotoRegular.copyWith(fontSize:14, color: Colors.black),),
              ),
              const SizedBox(width: 9),

              CustomButton(
                buttonText: 'okay'.tr,
                height: 35, width: 80,
                onPressed: (){
                  DateTime date = DateConverter.formattingTripDateTime(Get.find<TaxiLocationController>().selectedTripTime!, Get.find<TaxiLocationController>().selectedTripDate!);
                  print('====date> $date');
                  if(widget.fromCart) {
                    Get.back(result: date);
                  } else {
                    Get.find<TaxiLocationController>().setFinalTripDateTime(date);
                    Get.back();
                  }
                  },
              ),

            ]),
          ),
        ),

      ]),
    );
  }
}