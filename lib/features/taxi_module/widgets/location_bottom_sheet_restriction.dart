import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/styles.dart';

import '../../../util/images.dart';
import '../custom/taxi_common_button.dart';

class LocationBottomSheetRestriction extends StatelessWidget {
  const LocationBottomSheetRestriction({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 364,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(15.0), topRight: Radius.circular(15.0),),
      ),
      child: Padding(padding: const EdgeInsets.only(top: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(width: 33, height: 4.0,
                decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),
            ),

            Container(
              padding: const EdgeInsets.only(right: 10),
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () {Get.back();},
                child: Icon(Icons.close, size: 24, color: Colors.grey[300]),
              )
            ),

            Container(height: 80, width:80,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage(Images.errorIcon), fit: BoxFit.cover,),
              ),
            ),

            //title
            Padding(
              padding: const EdgeInsets.only(bottom: 10, top: 20),
              child: Text('Pickup Area Restriction!', style: robotoBold.copyWith(fontSize: 16)),
            ),

            //subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text('Your pickup location is not our available service area zone. Please ensure your pickup location is within the available service zones before confirming your booking.',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ),

            //Okay Button
            Padding(padding: const EdgeInsets.only(top: 30, bottom: 20),
              child: TaxiCommonButton(label: 'Okay', color: Theme.of(context).primaryColor, onPressed: (){}, minWidth: 150, minHeight: 40)
            ),
          ],
        ),
      ),
    );
  }
}