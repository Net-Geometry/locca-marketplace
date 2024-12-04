import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';

import '../../../util/images.dart';
import '../../../util/styles.dart';

class BookingCancelBottomSheet extends StatelessWidget {
  const BookingCancelBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(children: [

      Column(children: [

        Container(width: 33, height: 4.0,
          margin: const EdgeInsets.only(top: 17),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),
        ),

        Container(padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(children: [
            Container(padding: const EdgeInsets.only(right: 10),
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {Get.back();},
                  child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
                )
            ),

            Image.asset(Images.cancellationIcon, width: 55, height: 55,),

            Padding(padding: const EdgeInsets.only(top: 30, bottom: 10, right: 30, left: 30),
              child: Text('Are you sure, want to cancel the booking?', style: robotoBold.copyWith(fontSize: 16), textAlign: TextAlign.center),
            ),

            Padding(padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text('Once you cancel the booking, Vendor will no longer get the booking request for this trip',
                style: robotoRegular.copyWith(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),

            //Button
            Padding(padding: const EdgeInsets.only(bottom: 21, top: 30),

              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                TaxiCommonButton(label: 'Yes, Cancel', color: Theme.of(context).primaryColor, onPressed: (){}, minHeight: 40, minWidth: 175),
                ElevatedButton(
                  onPressed: () {Get.back();},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade50,
                    minimumSize: const Size(175, 40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5),side: BorderSide(color: Colors.grey.shade50, width: 1)),
                  ),
                  child: Text('Not Now', style: robotoBold.copyWith(color: Colors.grey.shade700, fontSize: 14)),
                ),
              ]),
            )
          ]),
        ),
      ]),
    ]);
  }
}
