import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class FilterCarSortingWidget extends StatelessWidget {
   FilterCarSortingWidget({Key key}) : super(key: key);

  int _groupValue = -1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        _myRadioButton(
          title: 'top_rated'.tr,
          value: 0,
          onChanged: null,
        ),
        _myRadioButton(
          title: "Km/h1",
          value: 1,
          onChanged: null,
        ),
      ],
    );
  }

  Widget _myRadioButton({String title, int value, Function onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_LARGE),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),),
          Radio(value: true, groupValue: _groupValue, onChanged: onChanged)
        ],
      ),
    );
  }
}
