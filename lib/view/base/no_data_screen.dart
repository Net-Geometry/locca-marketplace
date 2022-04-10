import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/view/base/footer_web_view.dart';

class NoDataScreen extends StatelessWidget {
  final bool isCart;
  final String text;
  NoDataScreen({@required this.text, this.isCart = false});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
            constraints: BoxConstraints(minHeight: ResponsiveHelper.isDesktop(context) ? MediaQuery.of(context).size.height*0.65 : 0.0),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.stretch, children: [

              Image.asset(
                isCart ? Images.empty_cart : Images.no_data_found,
                width: MediaQuery.of(context).size.height*0.15, height: MediaQuery.of(context).size.height*0.15,
              ),
              SizedBox(height: MediaQuery.of(context).size.height*0.03),

              Text(
                isCart ? 'cart_is_empty'.tr : text,
                style: robotoMedium.copyWith(fontSize: MediaQuery.of(context).size.height*0.0175, color: Theme.of(context).disabledColor),
                textAlign: TextAlign.center,
              ),

            ]),
          ),

          ResponsiveHelper.isDesktop(context) ? FooterView() : SizedBox.shrink()
        ],
      ),
    );
  }
}
