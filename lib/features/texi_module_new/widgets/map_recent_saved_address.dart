import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/recent_address_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/saved_address_card.dart';
import 'package:sixam_mart/util/styles.dart';
import '../texi_module_repository/recent_address_repository.dart';
import '../texi_module_repository/saved_address_repository.dart';

class MapRecentSavedAddress extends StatelessWidget {
  const MapRecentSavedAddress({super.key});

  @override
  Widget build(BuildContext context) {
    final recentAddress = RecentAddressRepository().getRecentAddress();
    final savedAddress = SavedAddressRepository().getSavedAddress();

    return Positioned(top: 127, bottom: 275, left: 16, right: 16,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 4, offset: const Offset(0, 2))]
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            child: ListView(children: [

              Padding(padding: const EdgeInsets.only(left: 7),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Padding(padding: const EdgeInsets.only(top: 18, left: 18, right: 18, bottom: 13),
                    child: Text('Recent address', style: robotoBold.copyWith(fontSize: 12)),
                  ),

                  ListView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: recentAddress.length,
                    itemBuilder: (context, index) {return RecentAddressCard(recentAddressModel: recentAddress[index]);},
                  ),

                  Padding(padding: const EdgeInsets.only(top: 3, left: 18),
                    child: Text('Saved address', style: robotoBold.copyWith(fontSize: 12)),
                  ),

                  ListView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: savedAddress.length,
                    itemBuilder: (context, index) {return SavedAddressCard(savedAddressModel: savedAddress[index]);},
                  )]
                ),
              )],
            ),
          ),

          Padding(padding: const EdgeInsets.only(right: 20, left: 20, bottom: 8, top: 15),
            child: Container(
              height: 1,
              color: Colors.grey.shade300,
              width: double.infinity,
            ),
          ),

          Padding(padding: const EdgeInsets.only(top: 5, left: 22, bottom: 22),
            child: InkWell(onTap: () {},
              child: Row(children: [
                const Icon(Icons.my_location_outlined, color: Color(0xFF039D55), size: 12),
                const SizedBox(width: 20),

                Text('Use current location', style: robotoRegular.copyWith(fontSize: 12))]
              ),
            ),
          )],
        ),
      ),
    );
  }
}