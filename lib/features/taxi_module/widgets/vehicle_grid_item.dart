import 'package:flutter/material.dart';

import '../../../util/styles.dart';

class VehicleGridItem extends StatelessWidget {

  final String label;
  final String? assetImage;

  const VehicleGridItem({super.key, required this.label, this.assetImage});

  @override
  Widget build(BuildContext context) {
    return Row(children: [

      Image.asset(assetImage!, height: 20, width: 20, color: Colors.grey),
      const SizedBox(width: 8),

      Flexible(child: Text(
        label, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: robotoRegular.copyWith(fontSize: 12, color: const Color(0xFF313F38)),
      )),

    ]);
  }
}
