import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class RideAddressInfo extends StatelessWidget {
  String title;
  String subTitle;
  bool isInsideCity;

  RideAddressInfo({
    Key key,
    @required this.title,
    @required this.isInsideCity,
    @required this.subTitle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                  text: title,
                  style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
              TextSpan(
                  text: isInsideCity ?  '(inside city)' : '(outside city)',
                  style: robotoRegular.copyWith(
                      color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.5),
                      fontSize: Dimensions.fontSizeSmall)),
            ],
          ),
        ),
        Text(subTitle,
            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall))
      ],
    );
  }
}
