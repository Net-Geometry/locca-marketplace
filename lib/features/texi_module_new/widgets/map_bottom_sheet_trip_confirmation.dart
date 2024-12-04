import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/estimate_time_input.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/pickup_time_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_type_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_location_card.dart';
import '../../../util/styles.dart';

class MapBottomSheetTripConfirmation extends StatelessWidget {
  const MapBottomSheetTripConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.7),
      child: Column(children: [
        Flexible(child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(15))),
            child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 25),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                  Text('Trip Location', style: robotoBold.copyWith(fontSize: 14)),

                  GestureDetector(
                    onTap: () {},
                    child: Icon(Icons.edit, size: 18, color: Theme.of(context).primaryColor),
                  )],
                ),
                const SizedBox(height: 11),

                const TripLocationCard(isTripInfo: false),
                const SizedBox(height: 10),

                Text("Pickup Time", style: robotoBold.copyWith(fontSize: 14)),
                const SizedBox(height: 10),

                const PickupTimeCard(),
                const SizedBox(height: 10),

                Text("Trip Type", style: robotoBold.copyWith(fontSize: 14)),
                const SizedBox(height: 10),

                const SizedBox(height: 102,
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                    Expanded(child: TripTypeCard(tripType: 'Hourly', amount: '345', fareType: ' /hr', indicatorIcon: Icons.radio_button_checked, isVehicleDetailScene: false, isClockIcon: false,)),
                    SizedBox(width: 15),

                    Expanded(child: TripTypeCard(tripType: 'Distance Wise', amount: '45', fareType: ' /km', indicatorIcon: Icons.radio_button_off, isVehicleDetailScene: false, isClockIcon: false,))],
                  ),
                ),
                const SizedBox(height: 13),

                const EstimateTimeInput(),
                const SizedBox(height: 70)],
              ),
            ),
          ),
        )),

        Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TaxiCommonButton(
            label: 'Confirm & Search Vehicle',
            color: Theme.of(context).primaryColor,
            onPressed: () => Get.toNamed('/service-vehicle'),
          ),
        )],
      ),
    );
  }
}
