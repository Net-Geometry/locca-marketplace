import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_type_card.dart';
import 'package:sixam_mart/util/styles.dart';
import 'estimate_time_input.dart';

class EditTripType extends StatelessWidget {
  const EditTripType({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Column(
          children: [
            Container(width: 33, height: 4.0,
              margin: const EdgeInsets.only(top: 17),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),
            ),
            Container(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      padding: const EdgeInsets.only(right: 10),
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {Get.back();},
                        child: Icon(Icons.close, size: 24, color: Colors.grey[300],),
                      )
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Center(child: Text('Edit Trip Type', style: robotoMedium.copyWith(fontSize: 16),)),
                  ),
                  const SizedBox(height: 102,
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      
                      Expanded(child: TripTypeCard(tripType: 'Hourly', amount: '345', fareType: ' /hr', indicatorIcon: Icons.radio_button_checked, isVehicleDetailScene: false, isClockIcon: false,)),
                      SizedBox(width: 15),

                      Expanded(child: TripTypeCard(tripType: 'Distance Wise', amount: '45', fareType: ' /km', indicatorIcon: Icons.radio_button_off, isVehicleDetailScene: false, isClockIcon: false,))]
                    ),
                  ),
                  const SizedBox(height: 25,),

                  const EstimateTimeInput(),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 21, top: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Get.back();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade200,
                            minimumSize: const Size(170, 40),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5),side: BorderSide(color: Colors.grey.shade300, width: 1)),
                          ),
                          child: Text('Cancel', style: robotoBold.copyWith(color: Colors.grey.shade700, fontSize: 14)),
                        ),
                        
                        TaxiCommonButton(label: 'Update', color: Theme.of(context).primaryColor, onPressed: (){}, minWidth: 170, minHeight: 40,)
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ]
    );
  }
}
