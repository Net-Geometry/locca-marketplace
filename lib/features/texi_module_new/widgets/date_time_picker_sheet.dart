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
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(children: [
          Container(
            margin: const EdgeInsets.only(top: 10),
            width: 33,
            height: 4.0,
            decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),
          ),

          //cross icon
          Container(
              padding: const EdgeInsets.only(right: 10),
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {Get.back();},
                child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
              )
          ),

          //heading
          Text('Set Date and Time', style: robotoMedium.copyWith(fontSize: 16),),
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
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            height: 90,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade100, width: 1),),
            child: Row(children: [

              Text('Time', style: robotoMedium.copyWith(fontSize: 14),),

              const Expanded(child:CustomTimePicker(),),
              const SizedBox(width: 15),

              Row(children: [
                TextButton(
                  onPressed: () {},
                  child: Text('AM', style: robotoRegular.copyWith (fontSize:14, color: Colors.grey.shade600),),
                ),

                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                  ),
                  child: Text('PM', style: robotoBold.copyWith(color: Colors.white, fontSize: 14)),
                )],
              ),],
            ),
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