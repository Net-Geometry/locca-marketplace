import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../util/images.dart';
import '../../../util/styles.dart';
import '../custom/taxi_common_button.dart';

class ConfirmBookingRequestBottomSheet extends StatelessWidget {

  final bool isScheduleBooking;
  final bool isBooking;

  const ConfirmBookingRequestBottomSheet({super.key, required this.isScheduleBooking, required this.isBooking});

  @override
  Widget build(BuildContext context) {
    return Wrap(children: [
      Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(15.0), topRight: Radius.circular(15.0))),
        child: Padding(padding: const EdgeInsets.only(top: 10),
          child: Column(children: [

            Container(width: 33, height: 4.0,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0)),
            ),

            Container(padding: const EdgeInsets.only(right: 10, bottom: 15),
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {Get.back();},
                child: Icon(Icons.close, size: 24, color: Colors.grey[300]),
              ),
            ),

            Image.asset(Images.success,height: 60, width: 60),

            Padding(padding: const EdgeInsets.only(bottom: 17, top: 30),
              child: isBooking? Text('Booking Request Successful!', style: robotoBold.copyWith(fontSize: 16, color: Colors.black)):
              Text('Schedule Booking Request Successful!', style: robotoBold.copyWith(fontSize: 16, color: Colors.black)),
            ),

            Padding(padding: const EdgeInsets.symmetric(horizontal: 45,vertical: 10),
              child:
              isBooking? Text('Your Vehicle will arrive soon. Please stay close to your pickup point for avoiding trip delay.\n\n'
                  'To know others information you may contact with provider from order details',
                style: robotoRegular.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              )
                  : Text('Your request has been submitted successfully. your preferable Vehicle will be arrived on time after confirmation.\n\n'
                  'To know others information you may contact with provider from order details',
                style: robotoRegular.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),

            //Okay Button
            Container(
                padding: const EdgeInsets.only(bottom: 20, right: 100, left: 100, top: 20),
                child:
                TaxiCommonButton(label: 'Okay', color: Theme.of(context).primaryColor, onPressed: () {Get.toNamed('/taxi-order-page');},minHeight: 45)
            ),
          ]),
        ),
      ),
    ]);
  }
}
