import 'package:flutter/material.dart';
import 'package:sixam_mart/util/styles.dart';

import '../../../util/dimensions.dart';

class HeadersNew extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAllPressed;

  const HeadersNew({super.key, required this.title, required this.onSeeAllPressed,});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

      Text(title, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

      TextButton(onPressed: onSeeAllPressed, child: Text('See All', style: TextStyle(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeDefault))),

    ]);
  }
}
