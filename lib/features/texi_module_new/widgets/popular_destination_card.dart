import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/util/styles.dart';
import '../../../util/dimensions.dart';
import '../domain/models/recent_address_model.dart';

class PopularDestinationCard extends StatelessWidget {

  final RecentAddressModel recentAddressModel;

  const PopularDestinationCard({super.key, required this.recentAddressModel});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
      child: InkWell(
        onTap: (){},
        child: Row(children: [

          Padding(padding: const EdgeInsets.only(right: 18, left: Dimensions.paddingSizeDefault),
            child: CustomIconLayout(height: Dimensions.paddingSizeLarge, width: Dimensions.paddingSizeLarge, icon: Icons.navigation, boxColor: Colors.grey.shade50, iconColor: Colors.grey.shade400, iconSize: Dimensions.fontSizeSmall)
          ),

          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text(recentAddressModel.place ?? '', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
            Text(recentAddressModel.address ?? '', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey))

          ])
        ]),
      ),
    );
  }
}
