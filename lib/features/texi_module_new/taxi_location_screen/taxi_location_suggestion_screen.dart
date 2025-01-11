import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_vertical_dotted_line.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/widgets/map_recent_saved_address.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_location_screen/widgets/rider_address_input_field.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
class TaxiLocationSuggestionScreen extends StatefulWidget {
  final GoogleMapController? mapController;
  const TaxiLocationSuggestionScreen({super.key, this.mapController});

  @override
  State<TaxiLocationSuggestionScreen> createState() => _TaxiLocationSuggestionScreenState();
}

class _TaxiLocationSuggestionScreenState extends State<TaxiLocationSuggestionScreen> {

  @override
  void initState() {
    super.initState();

    Get.find<TaxiLocationController>().getHistoryAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'location'.tr),
      body: Column(children: [

        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
            boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withValues(alpha: 0.3), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
          ),
          margin: const EdgeInsets.all(Dimensions.paddingSizeLarge),
          child: Row(children: [
            const Padding(
              padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: Column(children: [

                CustomIconLayout(height: 20, width: 20, icon: Icons.location_on_rounded),

                CustomVerticalDottedLine(dotCount: 6,),

                CustomIconLayout(height: 15, width: 15, iconImage: Images.navigationArrowIcon),
              ]),
            ),

            Expanded(child: Column(children: [
              RiderAddressInputField(isFormAddress: true, showInMapView: false, mapController: widget.mapController),

              const Divider(endIndent: 10),
              RiderAddressInputField(isFormAddress: false, showInMapView: false, mapController: widget.mapController),
            ])),

          ]),
        ),

        Expanded(child: MapRecentSavedAddress(mapController: widget.mapController)),
        

      ]),
    );
  }
}
