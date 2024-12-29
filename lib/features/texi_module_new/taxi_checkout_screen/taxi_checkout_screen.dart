import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/controllers/taxi_cart_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_checkout_screen/widgets/checkout_vehicle_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/checkout_terms_and_condition.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/confirm_booking_request_bottom_sheet.dart';
import 'package:sixam_mart/util/images.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../widgets/bill_details_widget.dart';

class TaxiCheckoutScreen extends StatelessWidget {

  const TaxiCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'checkout'.tr),
      body: SingleChildScrollView(scrollDirection: Axis.vertical,
        child: Column(children: [

          //Selected Vehicle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
            child: Column(children: [

              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('selected_vehicle'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                CustomInkWell(
                  onTap: ()=> Get.back(),
                  radius: Dimensions.radiusSmall,
                  child: Image.asset(Images.taxiEditIcon, height: 20, width: 20),
                ),
              ]),

              GetBuilder<TaxiCartController>(
                builder: (taxiCartController) {
                  return ListView.builder(
                    itemCount: taxiCartController.cartList.length,
                    padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeDefault),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return CheckoutVehicleCard(cart: taxiCartController.cartList[index]);
                    },
                  );
                }
              ),
            ]),
          ),

          Container(height: Dimensions.paddingSizeExtraSmall,
            margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
            color: Theme.of(context).primaryColor.withOpacity(0.08),
          ),

          //promo code
          Column(children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('Promo Code', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),

                Text('Add Voucher +', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey),),
              ]),
            ),

            Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeDefault),
              child: SizedBox(height: 46,
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.discount_outlined, size: Dimensions.fontSizeLarge,),
                    hintText: 'Enter Coupon',
                    hintStyle: robotoRegular.copyWith (color: Colors.grey[400], fontSize: Dimensions.fontSizeDefault),
                    filled: true,
                    suffixIcon: Padding(padding: const EdgeInsets.only(right: 6, top: 6, bottom: 6),
                      child: TaxiCommonButton(
                        label: 'Apply',
                        color: Theme.of(context).primaryColor,
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) => const ConfirmBookingRequestBottomSheet(isScheduleBooking: true, isBooking: true,),
                          );
                        },
                        minWidth: 77, minHeight: 34,
                      )
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      borderSide: const BorderSide(color: Color(0xff039d5533), width: 1,),
                    ),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      borderSide: BorderSide(color: Colors.grey[300]!, width: 1,),
                    ),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      borderSide: BorderSide(color: Colors.grey[400]!, width: 1.5,),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 13),
                  ),
                ),
              ),
            )
          ]),

          Container(
            height: Dimensions.paddingSizeExtraSmall,
            margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
            color: Theme.of(context).primaryColor.withOpacity(0.08),
          ),

          //Additional Notes
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: Text('Additional Notes', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault),),
            ),

            Padding(padding: const EdgeInsets.only(right: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeLarge, top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeLarge),
              child: TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Ex: Please provide good conditioned vehicle',
                  hintStyle: robotoRegular.copyWith (color: Colors.grey[400], fontSize: Dimensions.fontSizeDefault,),
                  filled: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    borderSide: const BorderSide(color: Color(0xff039d5533), width: 1,),
                  ),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    borderSide: BorderSide(color: Colors.grey[300]!, width: 1,),
                  ),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                    borderSide: BorderSide(color: Colors.grey[400]!, width: 1.5,),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                ),
              ),
            )
          ]),

          Container(height: Dimensions.paddingSizeExtraSmall,
            margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
            color: Theme.of(context).primaryColor.withOpacity(0.08),
          ),

          //Bill Details
          const Padding(
            padding: EdgeInsets.only(right: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeLarge, top: Dimensions.paddingSizeExtraSmall, bottom: Dimensions.paddingSizeDefault),
            child: BillDetailsWidget(),
          ),

          //Terms & Condition
          Container(height: 65,
            margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
            color: Theme.of(context).primaryColor.withOpacity(0.02),
            child: Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('*', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor),),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Text('By placing the booking you are agreed to the', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall),),

                  InkWell(
                    onTap: (){
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) => const CheckoutTermsAndCondition(),
                      );
                    },
                    child: Row(children: [
                      Text('Terms & Conditions', style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: Theme.of(context).primaryColor,
                        decoration: TextDecoration.underline,
                        decorationColor: Theme.of(context).primaryColor,
                        decorationThickness: 1.5, // Adjust thickness
                        height: 1.5,
                      )),
                      const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                      Icon(Icons.info_outline, color: Theme.of(context).primaryColor, size: Dimensions.fontSizeSmall,)
                    ]),
                  )
                ])
              ]),
            ),
          ),
        ]),
      ),

      bottomNavigationBar: BottomAppBar(height: 103,
        child: Container(padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraLarge, left: Dimensions.paddingSizeExtraLarge, top: Dimensions.paddingSizeExtraSmall),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              Row(children: [
                Text('Estimated ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                Text('5 hrs ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault)),
                Text('(inc. VAT/TAX)', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraSmall)),
              ]),

              Text('\$28.55', style: robotoBold.copyWith(fontSize: 18),),
            ]),

            Container(
              padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
              child: TaxiCommonButton(
                label: 'Confirm Booking',
                color: const Color(0xFF93A2AE),
                onPressed: () {
                  // showModalBottomSheet(
                  //   context: context,
                  //   builder: (BuildContext context) => const ConfirmBookingRequestBottomSheet(isScheduleBooking: false, isBooking: false),
                  // );
                },
                minHeight: 45,
                minWidth: double.infinity,
              ),
            ),

          ]),
        ),
      ),
    );
  }
}
