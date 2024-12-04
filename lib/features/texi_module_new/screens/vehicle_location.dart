import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/features/texi_module_new/controller/destination_visibility_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/map_popular_destination.dart';
import 'package:sixam_mart/util/styles.dart';

import '../custom/custom_floating_action_button.dart';
import '../custom/custom_vertical_dotted_line.dart';
import '../custom/taxi_common_button.dart';
import '../widgets/location_bottom_sheet_restriction.dart';
import '../widgets/map_bottom_sheet_trip_confirmation.dart';
import '../widgets/map_recent_saved_address.dart';


class VehicleLocation extends StatelessWidget {
  VehicleLocation({super.key}) {Get.put(DestinationVisibilityController());}

  static const LatLng _position = LatLng(23.837399217143393, 90.37569883141103);

  Set<Marker> get _markers => {
    Marker(
      markerId: const MarkerId('current_location'),
      position: _position,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      infoWindow: const InfoWindow(title: 'My Location'),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(children: [

        Container(padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(children: [Padding(padding: const EdgeInsets.only(right: 106),
              child: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 16), onPressed: () {}),
            ),

            Text('Location', style: robotoMedium.copyWith(fontSize: 16))],
          )
        ),

        // Map
        Expanded(child: Stack(children: [

          GoogleMap(
            myLocationEnabled: false,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            initialCameraPosition: const CameraPosition(target: _position, zoom: 20.0),
            markers: _markers,
          ),

          Padding(padding: const EdgeInsets.all(16.0),
            child: Align(alignment: Alignment.topCenter,
              child: Container(height: 105,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: Padding(padding: const EdgeInsets.only(top: 20, right: 16, bottom: 20),
                  child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [

                    Expanded(flex: 1,
                      child: Column(children: [

                        CustomIconLayout(height: 20, width: 20, icon: Icons.location_on_rounded, boxColor: Colors.grey.shade50, iconColor: Colors.black, iconSize: 12),

                        const CustomVerticalDottedLine(),

                        CustomIconLayout(height: 20, width: 20, icon: Icons.navigation, boxColor: Colors.grey.shade50, iconColor: Colors.grey, iconSize: 12)],
                      ),
                    ),

                    Expanded(flex: 5,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Jl Tirto Utomo No 41',
                            hintStyle: robotoRegular.copyWith(fontSize: 14),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onTap: () {
                            final controller = Get.find<DestinationVisibilityController>();
                            controller.togglePopularDestination();
                            },
                        ),

                        Padding(padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Container(height: 1, color: Colors.grey.withOpacity(0.2)),
                        ),

                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Enter your destination',
                            hintStyle: robotoRegular.copyWith(color: Colors.grey, fontSize: 14),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onTap: () {
                            final controller = Get.find<DestinationVisibilityController>();
                            controller.toggleRecentAddresses();
                            },
                        )]
                      ),
                    )],
                  ),
                ),
              ),
            ),
          ),

          GetBuilder<DestinationVisibilityController>(
            builder: (controller) {
              return controller.showRecentAddresses ? const MapRecentSavedAddress() : const SizedBox.shrink();
              },
          ),

          GetBuilder<DestinationVisibilityController>(
            builder: (controller) {
              return controller.showPopularDestination ? const MapPopularDestination() : const SizedBox.shrink();
              },
          ),

          Positioned(right: 16, bottom: 30,
            child: Column(children: [

              const CustomFloatingActionButton(icon: Icons.add, heroTag: 'add_button',),

              const CustomFloatingActionButton(icon: Icons.remove, heroTag: 'remove_button',),

              Container(width: 50, height: 50,
                decoration: BoxDecoration(shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: 0.5, offset: const Offset(0, 4))],
                ),
                child: FloatingActionButton(backgroundColor: Colors.white,
                  onPressed: () {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    context: context,
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.zero),),
                    builder: (BuildContext context) => const MapBottomSheetTripConfirmation(),
                  );
                  },
                  child: Icon(Icons.my_location, size: 35, color: Theme.of(context).primaryColor),
                ),
              )]
            ),
          )],
        )),

        // Confirm Button
        Padding(padding: const EdgeInsets.all(16.0),
          child:
          TaxiCommonButton(
              label: 'Rent This Vehicle',
              color: Theme.of(context).primaryColor,
              onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) => const LocationBottomSheetRestriction(),
                  );
              },
              minWidth: double.infinity,
              minHeight: 40
          )
        )],
      )),
    );
  }
}