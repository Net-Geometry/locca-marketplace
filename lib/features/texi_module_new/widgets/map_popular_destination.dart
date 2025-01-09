import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/popular_destination_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/recent_address_card.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/recent_address_model.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/recent_address_repository.dart';

import '../../../util/styles.dart';

class MapPopularDestination extends StatelessWidget {

  // final RecentAddressModel recentAddressModel;
  const MapPopularDestination({super.key,});

  @override
  Widget build(BuildContext context) {

    final popularDestinations = RecentAddressRepository().getPopularDestinations();

    return Positioned(top: 130, bottom: 320, left: 16, right: 16,
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            child: ListView(children: [Padding(padding: const EdgeInsets.only(left: 7),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(padding: const EdgeInsets.only(top: 18, left: 18, bottom: 13),
                  child: Text('Popular Destination', style: robotoBold.copyWith(fontSize: 12)),
                ),

                ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: popularDestinations.length,
                  itemBuilder: (context, index) {
                    return PopularDestinationCard(recentAddressModel: popularDestinations[index]);},
                )],
              ),
            )],
            ),
          ),

            //Straight Line
            Padding(padding: const EdgeInsets.only(right: 20, left: 20, bottom: 8, top: 15),
              child: Container(
                height: 1,
                color: Colors.grey.shade300,
                width: double.infinity,
              ),
            ),

            //Use Current Location
            Padding(
              padding: const EdgeInsets.only(top: 5, left: 22, bottom: 22),
              child: InkWell(onTap: () {},
                child: Row(children: [
                  Icon(Icons.my_location_outlined, color: Theme.of(context).primaryColor, size: 15),
                  const SizedBox(width: 20),

                  Text('Use current location', style: robotoRegular.copyWith(fontSize: 12))],
                ),
              ),
            )],
        ),
      ),
    );
  }
}
