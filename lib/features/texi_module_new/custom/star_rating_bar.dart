import 'package:flutter/material.dart';
import 'package:sixam_mart/util/styles.dart';

import '../../../util/dimensions.dart';

class StarRatingBar extends StatelessWidget {
  final List<Map<String, dynamic>> ratings = [
    {'stars': 5, 'percentage': 40},
    {'stars': 4, 'percentage': 30},
    {'stars': 3, 'percentage': 20},
    {'stars': 2, 'percentage': 07},
    {'stars': 1, 'percentage': 03},
  ];

  StarRatingBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: ratings.map((rating) {
        return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [

          Text('${rating['stars']}', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraLarge),),
          const SizedBox(width: Dimensions.paddingSizeSmall),

          // Progress bar
          Expanded(
            child: LinearProgressIndicator(
              value: rating['percentage'] / 100,
              minHeight: 4,
              color: Theme.of(context).primaryColor,
              backgroundColor: Colors.grey[200],
            ),
          ),
          const SizedBox(width: 8),

            // Percentage
          Text('${rating['percentage'].toString().padLeft(2, '0')}%', style: TextStyle(fontSize: 14, color: Colors.grey[700]))
        ]);
      }).toList(),
    );
  }
}
