import 'package:flutter/material.dart';
import '../../../../../util/styles.dart';
import '../../../util/dimensions.dart';
import '../../../util/images.dart';

class TripTypeCard extends StatelessWidget {

  final String tripType;
  final String amount;
  final String fareType;
  final IconData indicatorIcon;
  final bool isVehicleDetailScene;
  final bool isClockIcon;

  const TripTypeCard({super.key, required this.tripType, required this.amount, required this.fareType, required this.indicatorIcon, required this.isVehicleDetailScene, required this.isClockIcon,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade100, width: 1)),
      child: Column(children: [

        Expanded(flex: 4,
          child: Container(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade100, width: 1)),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              Text(tripType, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),

              GestureDetector(
                onTap: () {},
                child: isVehicleDetailScene ? Image.asset( isClockIcon? Images.clockDark : Images.distancePath, height: 22, width: 22,) :Icon(indicatorIcon, size: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor)
              )
            ]),
          ),
        ),

        Expanded(flex: 6,
          child: Container(padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeDefault),
            alignment: Alignment.centerLeft,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text('Start From', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: const Color(0xFF868FA1))),

              RichText(text: TextSpan(children: <TextSpan>[

                TextSpan(text: '\$ ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black)),

                TextSpan(text: amount, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.black)),

                TextSpan(text: fareType, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: const Color(0xFF868FA1)))

              ]))
            ]),
          ),
        )
      ]),
    );
  }
}