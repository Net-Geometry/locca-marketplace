import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';

class RentTypeCard extends StatelessWidget {
  const RentTypeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 63,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1),),
      child: Row(children: [

        CustomIconLayout(height: 32, width: 32, icon: Icons.hourglass_empty_outlined, boxColor: Colors.grey.shade100, iconColor: Colors.grey.shade600, iconSize: 18),
        const SizedBox(width: 16),

        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Text('Rent Type', style: robotoMedium.copyWith(fontSize: 12, color: Colors.black,)),
            const SizedBox(height: 5),

            Text('Hourly (Estimated 5hr)', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade800),),

          ]),
        ),

        GestureDetector(onTap: () {}, child: Icon(Icons.edit, size: 18, color: Theme.of(context).primaryColor))

      ]),
    );
  }
}
