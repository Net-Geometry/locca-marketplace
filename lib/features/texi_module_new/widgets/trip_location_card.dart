import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';

import '../../../util/styles.dart';
import '../custom/custom_vertical_dotted_line.dart';

class TripLocationCard extends StatelessWidget {

  final bool isTripInfo;

  const TripLocationCard({super.key, required this.isTripInfo});

  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),border: Border.all(color: Colors.grey.shade100, width: 1)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

        isTripInfo?
        Padding(
          padding: const EdgeInsets.only(bottom: 10, left: 15, right: 15),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Text('Trip Info', style: robotoBold.copyWith(fontSize: 14),),

            GestureDetector(
              onTap: () {},
              child: const Icon(Icons.edit, size: 18, color: Color(0xFF039D55),),
            )],
          ),
        ): const SizedBox(),

        Row(children: [
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomIconLayout(height: 32, width: 32, icon: Icons.location_on_rounded, boxColor: Colors.grey.shade100, iconColor: Colors.grey.shade600, iconSize: 18)
          ),

          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text('Home', style: robotoMedium.copyWith(fontSize: 12),),

              Text('Road 9/a, house - 666, Dhaka', style: robotoRegular.copyWith(fontSize: 11, color: const Color(0xFF868FA1)))],
            ),
          )],
        ),
        const Padding(padding: EdgeInsets.only(left: 30),
          child: CustomVerticalDottedLine(),
        ),

        Row(children: [

          Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomIconLayout(height: 32, width: 32, icon: Icons.navigation, boxColor: Colors.grey.shade100, iconColor: Colors.grey.shade600, iconSize: 18)
          ),

          Expanded(
              child: Text('50 lake circus, kolabagan, Dhanmondi', style: robotoMedium.copyWith(color: Colors.black, fontSize: 12)))]
        )],
      ),
    );
  }
}
