import 'package:flutter/material.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/auth/widgets/zone_selection_widget.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_vertical_dotted_line.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
class TripLocationCard extends StatelessWidget {
  final AddressModel fromAddress;
  final AddressModel toAddress;
  const TripLocationCard({super.key, required this.fromAddress, required this.toAddress});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).disabledColor.withOpacity(0.5), width: 0.5),
      ),
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Padding(
            padding: EdgeInsets.only(right: Dimensions.paddingSizeSmall),
            child: CustomIconLayout(height: 20, width: 20, icon: Icons.location_on_rounded),
          ),

          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text(fromAddress.addressType??'', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault)),

              Text(fromAddress.address ?? '', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
            ]),
          ),
        ]),

        const Padding(padding: EdgeInsets.only(left: 15),
          child: CustomVerticalDottedLine(),
        ),

        Row(children: [

          const Padding(
            padding: EdgeInsets.only(right: Dimensions.paddingSizeSmall),
            child: CustomIconLayout(height: 15, width: 15, iconImage: Images.navigationArrowIcon, paddingSize: Dimensions.paddingSizeSmall,),
          ),

          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text(toAddress.addressType??'', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault)),

              Text(toAddress.address ?? '', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
            ]),
          ),

          // Expanded(
          //     child: Text(toAddress.address??'', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
          // ),
        ]),

      ]),
    );
  }
}
