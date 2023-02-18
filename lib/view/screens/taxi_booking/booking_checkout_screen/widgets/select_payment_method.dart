import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

class SelectPaymentMethod extends StatelessWidget {
  const SelectPaymentMethod({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),


        Image.asset(Images.digitalPay, scale: 2),
        SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),

        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'you_have_to_pay_minimum'.tr),
                  TextSpan(text: " ${'booking_fee'.tr}",style: robotoRegular.copyWith(color: Theme.of(context).primaryColor)),
                ],
              ),
            ),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
            Text(
              '\$10',
              style: robotoBold.copyWith(
                fontSize: Dimensions.fontSizeExtraLarge,
                color: Theme.of(context).primaryColor),
            ),
            SizedBox(height: Dimensions.PADDING_SIZE_LARGE,),
          ],
        ),
        ListView.builder(
          itemCount: 3,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_LARGE),
            itemBuilder: (context,index){
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_EXTRA_SMALL),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(5)),
                color: Theme.of(context).cardColor,
                boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
              child: Padding(
                padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(Images.paypal,width: 15,height: 18.30,),
                        SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_LARGE,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('paypal'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
                            SizedBox(height: Dimensions.PADDING_SIZE_EXTRA_SMALL,),
                            Text('faster_and_safer_way_to_send_money'.tr,style: robotoRegular.copyWith(
                                color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.4),
                                fontSize: Dimensions.fontSizeDefault),),
                          ],
                        ),
                      ],
                    ),
                    if(index == 1)
                    Container(
                      decoration: BoxDecoration(color: Theme.of(context).primaryColor, shape: BoxShape.circle),
                      padding: EdgeInsets.all(2),
                      child: Icon(Icons.check, size: 14, color: Colors.white),
                    )

                  ],
                ),
              ),
            ),
          );
        }),
        SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),





      ],
    );
  }

  Widget billDetailsItem(String billName,String price,{bool isPrimary = false}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          billName,
          style: robotoRegular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color:isPrimary ?Theme.of(Get.context).primaryColor:Theme.of(Get.context).textTheme.bodyText1.color),
        ),
        Text(
          '\$ $price',
          style: robotoRegular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color:isPrimary ?Theme.of(Get.context).primaryColor:Theme.of(Get.context).textTheme.bodyText1.color),
        ),
      ],
    );
  }
}
