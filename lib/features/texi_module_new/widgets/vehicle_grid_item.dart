import 'package:flutter/material.dart';

import '../../../util/styles.dart';

class VehicleGridItem extends StatelessWidget {

  final String label;
  final String? assetImage;

  const VehicleGridItem({super.key, required this.label, this.assetImage});

  @override
  Widget build(BuildContext context) {
    return Row(children: [

      Image.asset(assetImage!, height: 24, width: 24),
      const SizedBox(width: 8),

      Text(label, style: robotoRegular.copyWith(fontSize: 12, color: const Color(0xFF313F38)),),

    ]);
  }
}
