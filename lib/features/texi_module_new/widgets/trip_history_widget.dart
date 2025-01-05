import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/controllers/taxi_order_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../common/widgets/headers_title_widget.dart';
import 'trip_history_card.dart';
import '../texi_module_repository/trip_history_repository_new.dart';

class TripHistoryWidget extends StatelessWidget {
  const TripHistoryWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return GetBuilder<TaxiOrderController>(
      builder: (taxiOrderController) {
        return taxiOrderController.tripModel != null && taxiOrderController.tripModel!.trips != null && taxiOrderController.tripModel!.trips!.isNotEmpty ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
              child: HeadersTitleWidget(title: 'trip_history'.tr, onSeeAllPressed: (){}),
            ),
            const SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: taxiOrderController.tripModel!.trips!.length,
              itemBuilder: (context, index) {
                return TripHistoryCard(trip: taxiOrderController.tripModel!.trips![index]);
              },
            )]
        ) : const SizedBox();
      }
    );
  }
}
