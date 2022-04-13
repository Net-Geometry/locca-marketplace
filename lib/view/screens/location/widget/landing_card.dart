import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class LandingCard extends StatelessWidget {
  final String icon;
  final String title;
  const LandingCard({@required this.icon, @required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160, alignment: Alignment.center,
      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
        color: Theme.of(context).primaryColor.withOpacity(0.05),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

        Image.asset(icon, width: 55, height: 55),
        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

        Text(title, style: robotoRegular, textAlign: TextAlign.center),

      ]),
    );
  }
}
