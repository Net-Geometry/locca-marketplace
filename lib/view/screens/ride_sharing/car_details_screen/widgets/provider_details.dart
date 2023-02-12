import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class ProviderDetails extends StatelessWidget {
  const ProviderDetails({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.all(Radius.circular(8)),
        boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('provider_details'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            _providerDetailsItem("provider".tr,'ABC rent a car'),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            _providerDetailsItem("name".tr,'Jone doe'),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            _providerDetailsItem("contact".tr,'01701111111'),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            _providerDetailsItem("address".tr,'House 666/668, Road 09 Dhaka, 1216')
          ],
        ),
      ),
    );
  }

  Widget _providerDetailsItem(String title,String subTitle,){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),),
        Text(subTitle,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),),
      ],
    );

  }

}
