import 'package:flutter/cupertino.dart';
import 'package:sixam_mart/features/review/controllers/review_controller.dart';
import 'package:sixam_mart/features/review/widgets/review_widget.dart';
import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/controllers/taxi_provider_review_controller.dart';
import 'package:sixam_mart/features/texi_module_new/vehicle_details_screen/widgets/taxi_review_widget.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';

class TaxiProviderReviewListWidget extends StatelessWidget {
  final TaxiProviderReviewController taxiProviderReviewController;
  final String? providerName;
  const TaxiProviderReviewListWidget({super.key, required this.taxiProviderReviewController, this.providerName});

  @override
  Widget build(BuildContext context) {
    // if (taxiProviderReviewController.providerReviewList == null) {
    //   return const Center(child: CircularProgressIndicator());
    // }
    //
    // if (taxiProviderReviewController.providerReviewList!.isEmpty) {
    //   return const Center(child: Text('No reviews found'));
    // }

    return taxiProviderReviewController.providerReviewList != null ? ListView.builder(
      itemCount: taxiProviderReviewController.providerReviewList!.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return TaxiReviewWidget(
          hasDivider: index != taxiProviderReviewController.providerReviewList!.length - 1,
          storeName: providerName,
          review: taxiProviderReviewController.providerReviewList![index],
        );
      },
    ) : const CircularProgressIndicator();
  }

}
