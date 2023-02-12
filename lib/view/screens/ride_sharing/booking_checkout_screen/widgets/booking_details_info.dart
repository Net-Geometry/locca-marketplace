import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/screens/ride_sharing/select_map_location/widgets/dotted_line.dart';
import 'package:sixam_mart/view/screens/ride_sharing/select_map_location/widgets/pick_and_destination_address_info.dart';

class BookingDetailsInfo extends StatelessWidget {
  const BookingDetailsInfo({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
              child: Row(
                children: [
                  Image.asset(
                    Images.demo_car,
                    width: 48,
                    height: 46,),
                  SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Range Rover-2020',style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
                      Row(
                        children: [
                          Image.asset(Images.demo_brand_car),
                          Text("ABC rent a car",style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall),)
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),

          ),
          SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tuesday, 16 Auust 2022, 10.45 am',style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
                      Image.asset(
                        Images.edit,
                        width: 16,
                        height: 16,),

                    ],
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
                  Container(
                    height: 90,
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Container(
                              height: 33,
                              width: 33,
                              alignment: Alignment.center,
                              decoration: riderContainerDecoration.copyWith(color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.08)),
                              child: Stack(
                                alignment: AlignmentDirectional.center,
                                children: [
                                  Container(
                                    height: 18,
                                    width: 18,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).primaryColor,
                                      borderRadius: BorderRadius.all(Radius.circular(2)),
                                    ),
                                  ),
                                  Container(
                                    height: 4,
                                    width: 4,
                                    decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                        borderRadius: BorderRadius.all(Radius.circular(20))),
                                  ),
                                ],
                              ),
                            ),
                            DottedLine(
                              lineLength: 20,
                              direction: Axis.vertical,
                              dashLength: 3,
                              dashGapLength: 1  ,
                              dashColor: Theme.of(context).primaryColor,
                            ),
                            Container(
                              height: 33,
                              width: 33, alignment: Alignment.center,
                              decoration: riderContainerDecoration.copyWith(color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.08)),
                              child: Icon(Icons.location_on_sharp,color: Theme.of(context).primaryColor,),
                            ),
                          ],
                        ),
                        SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: RideAddressInfo(
                                title: "Mirpur DOHS",
                                subTitle: 'Road 9/a,house-666,Dhaka',
                                isInsideCity:true,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: RideAddressInfo(
                                title: "Mirpur DOHS",
                                subTitle: 'Road 9/a,house-666,Dhaka',
                                isInsideCity:true,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
                  Row(
                    children: [
                      Container(
                        height: 33,
                        width: 33, alignment: Alignment.center,
                        decoration: riderContainerDecoration.copyWith(color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.08)),
                        child: Image.asset(Images.hour_cost,width: 20,height: 20,),
                      ),
                      SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('rent_type'.tr,style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall,),),
                          Text('hourly'.tr,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
                  Row(
                    children: [
                      Container(
                        height: 33,
                        width: 33, alignment: Alignment.center,
                        decoration: riderContainerDecoration.copyWith(color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.08)),
                        child: Image.asset(Images.ride_return,width: 20,height: 20,),
                      ),
                      SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('return'.tr,style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall,),),
                          Text('N/A'.tr,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),
                        ],
                      )
                    ],
                  ),

                ],
              ),
            ),

          ),
          SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('have_any_promo_code'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
                  Text('add_promo_code'.tr,style: robotoBold.copyWith(
                      color: Theme.of(context).primaryColor,
                      decoration: TextDecoration.underline,
                      fontSize: Dimensions.fontSizeDefault),),
                ],
              ),
            ),
          ),
          SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
          Container(
            width: double.infinity,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('add_special_note'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
                  SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      border: Border.all(color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.09))
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      child: CustomTextField(
                        hintText: 'type_here'.tr,
                        inputType: TextInputType.emailAddress,
                      ),
                    ),
                  ),

                ],
              ),

            ),
          ),
          SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE),
              child:Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('bill_details'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal:Dimensions.PADDING_SIZE_EXTRA_SMALL),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL,),
                        billDetailsItem('subtotal'.tr,"600.00"),
                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(text: 'vat'.tr),
                                  TextSpan(
                                    text: ' (15%)',
                                    style: robotoRegular.copyWith(color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.5)),
                                  ),
                                ],
                              ),
                            ),
                            Text('\$ 79%'),
                          ],
                        ),
                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL,),
                        billDetailsItem('service_fee'.tr,"30.00"),
                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL,),
                        billDetailsItem('advance_booking_fee'.tr,"30.00",isPrimary: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],),
            child: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_EXTRA_LARGE),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.star,color: Theme.of(context).primaryColor,size: 8,),
                      SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                      Expanded(child: Text('advanced_booking_free_should_be_pay'.tr,style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.5)
                      ),))
                    ],
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_SMALL,),
                  Row(
                    children: [
                      Icon(Icons.star,color: Theme.of(context).primaryColor,size: 8,),
                      SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('by_placing_the_order_you'.tr,style: robotoRegular.copyWith(
                            fontSize: Dimensions.fontSizeSmall,
                            color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.5)
                          ),),
                          Row(
                            children: [
                              Text('terms_and_conditions'.tr,style: robotoRegular.copyWith(
                                  fontSize: Dimensions.fontSizeSmall,
                                  color: Theme.of(context).primaryColor),),
                            ],
                          ),

                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 200),
        ],
      ),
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
              color:isPrimary ?Theme.of(Get.context).primaryColor:Theme.of(Get.context).textTheme.bodyLarge.color),
        ),
        Text(
          '\$ $price',
          style: robotoRegular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color:isPrimary ?Theme.of(Get.context).primaryColor:Theme.of(Get.context).textTheme.bodyLarge.color),
        ),
      ],
    );
  }
}
