import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
class SelectedVehiclesView extends StatelessWidget {
  final List<TripDetails> tripDetailsList;
  const SelectedVehiclesView({super.key, required this.tripDetailsList});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withValues(alpha: 0.1), blurRadius: 10)],
      ),
      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeLarge),
      child: Column(spacing: Dimensions.paddingSizeSmall, children: [

        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

          Text('selected_vehicle'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Theme.of(context).primaryColor),
            child: Icon(Icons.keyboard_arrow_down, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).cardColor),
          )
        ]),

        ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount: tripDetailsList.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
              child: Row(children: [

                Container(
                  height: 75, width: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    border: Border.all(color: Theme.of(context).cardColor, width: 2),
                    boxShadow: [BoxShadow(color: Colors.grey.shade50.withOpacity(1), blurRadius: 1, offset: const Offset(0.005, 0.005))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    child: CustomImage(image: tripDetailsList[index].vehicleDetails!.thumbnailFullUrl??''),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Padding(padding: const EdgeInsets.only(bottom: 8),
                    child: Text('${tripDetailsList[index].vehicleDetails!.name}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault), maxLines: 1, overflow: TextOverflow.ellipsis,),
                  ),

                  RichText(text: TextSpan(children: <TextSpan>[

                    TextSpan(text: '${'quantity'.tr}: ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade800)),

                    TextSpan(text: '${'selected Car quantity'}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.black))
                  ]))

                ]),
              ]),
            );
          },

        ),

      ]),
    );
  }
}
