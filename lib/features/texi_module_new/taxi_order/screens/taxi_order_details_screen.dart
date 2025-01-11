import 'package:flutter/material.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/common/enums/trip_status_enum.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/controller/taxi_location_controller.dart';
import 'package:sixam_mart/features/texi_module_new/custom/custom_icon_layout.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/controllers/taxi_order_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/additional_note.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/deliveryman_view.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/provider_view.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/selected_vehicles_view.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/trip_calculation_view.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/trip_details_widget.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/trip_status_view.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/bill_details_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/booking_cancel_bottomsheet.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/widgets/taxi_payment_bottom_sheet.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/pickup_time_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/confirm_booking_request_bottom_sheet.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/rent_type_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/review_bottom_sheet.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_from_to_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/vendor_profile_card.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/route_helper.dart';

import '../../../../util/dimensions.dart';
import '../../../../util/images.dart';
import '../../../../util/styles.dart';
import '../../widgets/overflow_container_widget.dart';

class TaxiOrderDetailsScreen extends StatefulWidget {
  final int tripId;
  final bool? fromCheckout;
  const TaxiOrderDetailsScreen({super.key, required this.tripId, this.fromCheckout = false});

  @override
  State<TaxiOrderDetailsScreen> createState() => _TaxiOrderDetailsScreenState();
}

class _TaxiOrderDetailsScreenState extends State<TaxiOrderDetailsScreen> {

  @override
  void initState() {
    super.initState();

    Get.find<TaxiOrderController>().getTripDetails(widget.tripId, willUpdate: false);
    if(widget.fromCheckout!) {
      Future.delayed(const Duration(microseconds: 600), () {
        showModalBottomSheet(
          context: Get.context!,
          builder: (BuildContext context) => const ConfirmBookingRequestBottomSheet(isScheduleBooking: false, isBooking: true),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxiOrderController>(
      builder: (taxiOrderController) {
        TripDetailsModel? tripDetailsModel = taxiOrderController.tripDetailsModel;
        bool tripCompleted = false;
        bool halfCompleted = false;
        bool tripCanceled = tripDetailsModel?.tripStatus == TripStatusEnum.canceled.name;
        double discount = 0;
        double couponDiscount = 0;
        double tax = 0;
        double additionalCharge = 0;
        double tripCost = 0;
        double subTotal = 0;
        double total = 0;
        if(tripDetailsModel != null) {
          halfCompleted = tripDetailsModel.tripStatus == TripStatusEnum.completed.name && tripDetailsModel.paymentStatus != 'paid';
          tripCompleted = tripDetailsModel.tripStatus == TripStatusEnum.completed.name && tripDetailsModel.paymentStatus == 'paid';
          discount = tripDetailsModel.discountOnTrip??0;
          couponDiscount = tripDetailsModel.couponDiscountAmount??0;
          tax = tripDetailsModel.taxAmount??0;
          additionalCharge = tripDetailsModel.additionalCharge??0;
          total = tripDetailsModel.tripAmount??0;
          tripCost = total + discount;
          subTotal = tripCost - discount;
        }

        return tripDetailsModel != null ? Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: () {
                if(widget.fromCheckout!) {
                  Get.offAllNamed(RouteHelper.getInitialRoute());
                } else {
                  Navigator.pop(context);
                }
              },
            ),
            title: Column(children: [
              Text('${'order'.tr} # ${widget.tripId}', style: robotoMedium),
              Text(
                tripDetailsModel.tripStatus == TripStatusEnum.completed.name
                  ? tripDetailsModel.paymentStatus != 'paid' ? 'trip_cost'.tr : tripDetailsModel.tripStatus!.tr
                  : tripDetailsModel.tripStatus!.tr, style: robotoMedium,
              ),
            ]),
            centerTitle: true,
          ),

          body: Column(children: [
            Expanded(child: SingleChildScrollView(
              child: Column(spacing: Dimensions.paddingSizeSmall, children: [

                TripStatusView(tripDetailsModel: tripDetailsModel),
                SizedBox(height: tripCanceled ? 0 : Dimensions.paddingSizeLarge),

                if(halfCompleted)
                  TripCalculationView(
                    tripCost: tripCost, discount: discount, couponDiscount: couponDiscount,
                    subTotal: subTotal, tax: tax, total: total, isCompleted: halfCompleted,
                    serviceFee: additionalCharge,
                  ),

                if(!halfCompleted)
                  SelectedVehiclesView(tripDetailsList: tripDetailsModel.tripDetails!),

                if(!halfCompleted)
                  ProviderView(provider: tripDetailsModel.provider!, tripId: tripDetailsModel.id!),

                TripDetailsWidget(tripDetailsModel: tripDetailsModel),

                if(tripDetailsModel.tripNote != null)
                  AdditionalNote(note: tripDetailsModel.tripNote),

                if(!halfCompleted && tripDetailsModel.vehicleIdentity != null && tripDetailsModel.vehicleIdentity!.isNotEmpty)
                  DeliverymanView(vehicleIdentity: tripDetailsModel.vehicleIdentity),

                if(!halfCompleted)
                  TripCalculationView(
                    tripCost: tripCost, discount: discount, couponDiscount: couponDiscount,
                    subTotal: subTotal, tax: tax, total: total, serviceFee: additionalCharge,
                  ),

              ]),
            )),

            bottomView(tripDetailsModel, total),
          ]),


          /*body: SingleChildScrollView(child: Column(children: [

            Column(children: [
              Padding(padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeLarge, left: 125, right: 125, top: Dimensions.paddingSizeExtremeLarge),
                child: Image.asset(Images.carOrder, height: 81),
              ),

              //booking pending
              Padding(padding: const EdgeInsets.symmetric(horizontal: 51.5),
                child: RichText(text: TextSpan(children: <TextSpan>[

                  TextSpan(text: 'Your Booking is', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500)),

                  TextSpan(text: ' Pending ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.black)),

                  TextSpan(text: 'Please Wait for Provider Confirmation', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500))

                ]),textAlign: TextAlign.center),
              ),

              //vehicle will arrive
              Padding(padding: const EdgeInsets.only(right: 51.5, left: 51.5, top: Dimensions.paddingSizeDefault),
                child: RichText(text: TextSpan(children: <TextSpan>[

                  TextSpan(text: 'Your Vehicle will arrived', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500)),

                  TextSpan(text: ' 22 Aug, 6:30pm ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.black)),

                  TextSpan(text: ', at the pickup location on time', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500))

                ]),textAlign: TextAlign.center,),
              ),

              //vehicle confirmed
              Padding(padding: const EdgeInsets.only(right: 51.5, left: 51.5, top: Dimensions.paddingSizeDefault),
                child: RichText(text: TextSpan(children: <TextSpan>[

                  TextSpan(text: 'Your Vehicle is', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500)),

                  TextSpan(text: ' Confirmed', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.black)),

                  TextSpan(text: ', Driver will arrived soon to the pickup location', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500))

                ]),textAlign: TextAlign.center,),
              ),

              //reached destination approximately
              Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
                child: Column(children: [

                  Text('You’ll be reached your destination approximately', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500), textAlign: TextAlign.center,),

                  Padding(padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                    child: Text(' 15 - 20 mins', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Colors.black)),
                  ),

                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [

                    Image.asset(Images.locationDistance, height: Dimensions.paddingSizeExtremeLarge, width: Dimensions.paddingSizeExtremeLarge),

                    Text('  2.2 km away', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault))

                  ])
                ])
              ),

              //driver has arrived
              Container(padding:const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtremeLarge),
                color: Theme.of(context).primaryColor.withValues(alpha: 0.01),
                  child: Column(children: [

                    Text('The Driver Has Arrived', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),

                    Image.asset(Images.pendingForAllGIF, height: 100),

                    Padding(padding: const EdgeInsets.symmetric(horizontal: 51.5),
                      child: RichText(text: TextSpan(children: <TextSpan>[

                        TextSpan(text: 'Your trip will be start at hourly rent. Waiting for driver to ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500)),
                        TextSpan(text: 'Start the Trip', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.black))

                      ]),textAlign: TextAlign.center),
                    )
                  ]),
                ),

              //driver reached destination
              Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
                child: Column(children: [

                  Image.asset(Images.finalLocation, height: 50, width: 50,),

                  Text('The driver has reached the destination', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.black), textAlign: TextAlign.center,),

                  Padding(padding: const EdgeInsets.only(left: 50, right: 50, top: Dimensions.paddingSizeSmall, bottom: Dimensions.paddingSizeExtremeLarge),
                    child: Text('You just reached the destination, please make payment to complete the trip ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade600), textAlign: TextAlign.center,),
                  )

                ])
              ),

              //trip has been completed
              Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
                child: Column(children: [

                  Row(mainAxisAlignment: MainAxisAlignment.center ,children: [

                    Text('Your Trip has been ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.black), textAlign: TextAlign.center,),

                    Text('completed', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.black), textAlign: TextAlign.center,),

                  ]),

                  Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeExtraSmall),
                    child: Text('Total trip cost', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade600), textAlign: TextAlign.center,),
                  ),

                  Text('\$935.75', style: robotoBold.copyWith(fontSize: 26, color: Theme.of(context).primaryColor), textAlign: TextAlign.center,),

                  Container(height: Dimensions.paddingSizeExtraLarge,
                    margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(3), color: Theme.of(context).primaryColor.withValues(alpha: 0.03)),
                    child: Padding(padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeSmall, top: 3),
                      child: Text('13 Aug, 2022, 11:30 pm - 14 Aug, 2022, 05:30 am', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black),),
                    ),
                  ),

                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [

                    Icon(Icons.hourglass_empty_outlined, size: Dimensions.fontSizeExtraLarge, color: Colors.grey.shade600),

                    Text('Total Hour', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade600)),

                    Text(' - 06', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black))

                  ]),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  Container(height: 24, margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(3), color: Theme.of(context).primaryColor.withValues(alpha: 0.03)),
                    child: Padding(padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeSmall, top: 3),
                      child: Text('13 Aug, 2022, 11:45 am - 12:30 pm', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black),),
                    ),
                  ),

                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [

                    Icon(Icons.line_axis, size: Dimensions.fontSizeExtraLarge, color: Colors.grey.shade600),

                    Text('Total distance', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.grey.shade600)),

                    Text(' - 13', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.black))

                  ]),
                ])
              ),

              //Your Payment Completed Successfully
              Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
                child: Column(children: [

                  Image.asset(Images.paymentCompleteGIF, height: 114, width: 114,),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  RichText(text: TextSpan(children: <TextSpan>[

                    TextSpan(text: 'Your Payment ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.grey.shade700)),
                    TextSpan(text: 'Completed Successfully', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.black))

                  ])),
                  const SizedBox(height: 20)
                ])
              )
            ]),


            //selected vehicles
            Container(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                  Text('Selected Vehicle', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                  Container(padding: const EdgeInsets.all(1),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Theme.of(context).primaryColor),
                    child: Icon(Icons.keyboard_arrow_down, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).cardColor),
                  )
                ]),

                //selected vehicle
                Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, bottom: Dimensions.paddingSizeLarge),
                  child: Row(children: [
                    Expanded(child: Stack(children: [

                      OverFlowContainerWidget(image: imagePaths[0]),

                      imagePaths.length > 1 ? Positioned(
                        left: 40, bottom: 0,
                        child: Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), color: Theme.of(context).cardColor,),
                          padding: const EdgeInsets.only(left: 1) ,
                          child: OverFlowContainerWidget(image: imagePaths[1]),
                        )
                      ) : const SizedBox(),

                      imagePaths.length > 2 ? Positioned(
                        left: 85, bottom: 0,
                          child: Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), color:Colors.white,),
                            padding: const EdgeInsets.only(left: 1),
                            child: OverFlowContainerWidget(image: imagePaths[2])),
                        ) : const SizedBox(),

                        imagePaths.length > 4 ? Positioned(
                          left: 88, bottom: 2,
                          child: Container(height: 55, width: 55,
                            padding: const EdgeInsets.only(left: 3, bottom: 1),
                            decoration:  BoxDecoration(color: Colors.black.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(Dimensions.radiusDefault),),
                            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                                Text(
                                  '${imagePaths.length > 11 ? '12 +' : imagePaths.length-3} ',
                                  style: robotoBold.copyWith(fontSize: Dimensions.fontSizeExtraLarge, color: Theme.of(context).cardColor),
                                ),
                                Text('+', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeExtraLarge, color: Theme.of(context).cardColor)),
                              ],
                            ),
                          ),
                        ) : const SizedBox()
                    ])),
                    Text('Total ${imagePaths.length > 11 ? '12 +' : imagePaths.length} Vehicle\nSelected', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade800),)]
                  ),
                )
              ]),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 13, right: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeLarge),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('Selected Vehicle', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                Container(padding: const EdgeInsets.all(1),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Theme.of(context).primaryColor),
                  child: Icon(Icons.keyboard_arrow_up, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).cardColor),
                )

              ]),
            ),

            //selected vehicles list
            Container(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              constraints: const BoxConstraints(minHeight: 95),
              child: Column(children: [

                ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(padding: const EdgeInsets.only(bottom: 12),
                      child: Row(children: [

                        Expanded(flex: 7,
                          child: Container(height: 75,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).cardColor, width: 2),
                              boxShadow: [BoxShadow(color: Colors.grey.shade50.withValues(alpha: 1), blurRadius: 1, offset: const Offset(0.005, 0.005))],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              child: CustomImage(image: 'https://t4.ftcdn.net/jpg/05/37/32/57/360_F_537325726_GtgjRiyc37BLPn9OmisBVVZec9frLaL0.jpg'),
                            ),
                          ),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeSmall),

                        Expanded( flex: 25, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                          Padding(padding: const EdgeInsets.only(bottom: 8),
                            child: Text('${'selected car Name'}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault), maxLines: 1, overflow: TextOverflow.ellipsis,),
                          ),

                          RichText(text: TextSpan(children: <TextSpan>[

                            TextSpan(text: 'Quantity: ', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade800)),

                            TextSpan(text: '${'selected Car quantity'}', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.black))
                          ]))

                        ])),
                      ]),
                    );
                  },

                ),

                Container(height: 30, margin: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: Theme.of(context).primaryColor.withValues(alpha: 0.03)),
                  child: Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                      Text('Vehicle License Number', style: robotoRegular.copyWith(fontSize: 14, color: Colors.black),),

                      InkWell(
                        onTap: (){},
                        child: Container(height: 20, width: 20,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), color: Colors.white,),
                            child: const Icon(Icons.arrow_forward_ios, size: 10, color: Color(0xFF039D55),)
                        ),
                      )
                    ]),
                  ),
                )
              ]),
            ),

            Container(height: Dimensions.paddingSizeExtraSmall,
              margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
              color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
            ),

            //company_contact
            const VendorProfileCard(isOrderScreen: true),

            Container(height: Dimensions.paddingSizeExtraSmall,
                margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
            ),

            //Trip Details
            Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeLarge, right: Dimensions.paddingSizeLarge),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('Trip Details', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                GestureDetector(
                  onTap: () {},
                  child: Icon(Icons.edit, size: Dimensions.fontSizeExtraLarge, color: Theme.of(context).primaryColor),
                )
              ]),
            ),
            const SizedBox(height: 8),

            Padding(padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeLarge, right: Dimensions.paddingSizeLarge),
              child: TripFromToCard(fromAddress: AddressModel(), toAddress: AddressModel()),
            ),

            //pickup Now
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: PickupTimeCard(taxiLocationController: Get.find<TaxiLocationController>()),
            ),
            const SizedBox(height: 10),

            //Rent type
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
              child: RentTypeCard(),
            ),
            const SizedBox(height: 15,),

            //Trip Distance
            Container( height: 79,
              padding: const EdgeInsets.only(top: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeDefault, right: Dimensions.paddingSizeLarge),
              margin: const EdgeInsets.only(bottom: 7, right: Dimensions.paddingSizeLarge, left: Dimensions.paddingSizeLarge),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radiusDefault), border: Border.all(color: Colors.grey.shade100, width: 1)),
              child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [

                Row(children: [

                  Expanded(flex: 1,
                    child: CustomIconLayout(height: Dimensions.paddingSizeExtremeLarge, width: Dimensions.paddingSizeExtremeLarge, icon: Icons.location_on_rounded)
                  ),
                  const SizedBox(width: 15),

                  Expanded(flex: 8,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Text('Trip Distance', style: robotoMedium.copyWith(fontSize: 12)),
                      const SizedBox(height: 3),

                      RichText(text: TextSpan(children: <TextSpan>[

                        TextSpan(text: 'Total', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade500, height: 1.5)),
                        TextSpan(text: ' - 406.65 km, ', style: robotoMedium.copyWith(fontSize: 12, color: Colors.grey.shade700, height: 1.5)),
                        TextSpan(text: 'Inside city', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade500, height: 1.5)),
                        TextSpan(text: ' - 210 km, ', style: robotoMedium.copyWith(fontSize: 12, color: Colors.grey.shade700, height: 1.5)),
                        TextSpan(text: 'Outside City', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade500, height: 1.5)),
                        TextSpan(text: ' - 196.65 km', style: robotoMedium.copyWith(fontSize: 12, color: Colors.grey.shade700, height: 1.5))
                      ]),

                        softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis, // Handle overflow
                      )]
                    ),
                  )
                ])
              ]),
            ),
            const SizedBox(height: 8),

            //Return Trip
            Container(height: 62,
              padding: const EdgeInsets.only(top: 12, left: 15, right: 20),
              margin: const EdgeInsets.only(bottom: 10, right: 20, left: 20),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1)),
              child: Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [

                Row(children: [

                  Expanded(flex: 1,
                    child: CustomIconLayout(height: 32, width: 32, icon: Icons.keyboard_return)
                  ),
                  const SizedBox(width: 16),

                  Expanded(flex: 8,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Text('Return Trip', style: robotoMedium.copyWith(fontSize: 12)),
                      const SizedBox(height: 5),

                      Text('Not Available', style: robotoRegular.copyWith(fontSize: 11, color: Colors.grey.shade700))]
                    ),
                  )
                ])
              ]),
            ),
            const SizedBox(height: 8),

            Container(height: 5,
              color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
            ),

            //Additional Notes
            Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Align(alignment: Alignment.centerLeft,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Text('Additional Notes', style: robotoBold.copyWith(fontSize: 14)),
                  const SizedBox(height: 10),

                  Text('Please provide good conditioned vehicle', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700))

                ]),
              ),
            ),

            Container(height: 5,
              margin: const EdgeInsets.only(bottom: 10),
              color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
            ),

            //Driver Contact
            Padding(padding: const EdgeInsets.only(left: 20),
              child: Align(alignment: Alignment.topLeft, child: Text('Additional Notes', style: robotoBold.copyWith(fontSize: 14),)),
            ),

            Container(height: 95, padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(children: [

                Expanded(flex: 8,
                  child: Container(height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: Theme.of(context).cardColor, width: 2),
                      boxShadow: [BoxShadow(color: Colors.grey.shade50.withValues(alpha: 1), blurRadius: 1, offset: const Offset(0.005, 0.005))],
                    ),
                    child: ClipRRect(borderRadius: BorderRadius.circular(50), child: Image.asset(Images.user, fit: BoxFit.cover),),
                  ),
                ),
                const SizedBox(width: 10),

                Expanded( flex: 25, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  Padding(padding: const EdgeInsets.only(bottom: 5, top: 22),
                    child: Text('Cameron Williamson', style: robotoBold.copyWith(fontSize: 14, color: Colors.black)),
                  ),

                  Text('+880 12365 45213', style: robotoRegular.copyWith(fontSize: 12, color: Colors.black)),

                ])),

                Image.asset(Images.phoneOrderDetails, height: 24, width: 24)

              ]),
            ),

            Container(height: 5,
              margin: const EdgeInsets.only(bottom: 10),
              color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
            ),

            //Bill Details
            Padding(padding: const EdgeInsets.only(right: 20, left: 20, top: 5, bottom: 15),
              child: Column(children: [

                BillDetailsWidget(tripCost: 200, tripDiscountCost: 10, couponDiscountCost: 0, serviceFee: 0, subtotal: 0, vat: 0),

                Padding(padding: const EdgeInsets.only(top: 10),
                  child: Container(height: 1,
                    margin: const EdgeInsets.only(bottom: 10),
                    color: Theme.of(context).primaryColor.withValues(alpha: 0.08),
                  ),
                ),

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                    Text('Total', style: robotoBold.copyWith(fontSize: 14, color: Colors.grey.shade700),),

                    Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text('Wallet Payment', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),
                    ),

                    Text('Due Payment', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700))],

                  ),

                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [

                    Text('\$500.00', style: robotoBold.copyWith(fontSize: 14, color: Colors.grey.shade700),),

                    Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text('-\$100.00', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),
                    ),

                    Text('\$400.00', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),]
                  )
                ]),
              ])
            )
          ])),*/

          /*bottomNavigationBar: BottomAppBar(height: 350,
            child: Container(padding: const EdgeInsets.only(right: 26, left: 26, top: 5),
              child: Column(children: [

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Row(children: [

                    RichText(text: TextSpan(children: <TextSpan>[
                      TextSpan(text: 'Estimated ', style: robotoMedium.copyWith(fontSize: 14, color: Colors.black)),
                      TextSpan(text: '(inc. VAT/TAX)', style: robotoMedium.copyWith(fontSize: 10, color: Colors.grey.shade600))
                    ]))
                  ]),

                  Text('\$28.55', style: robotoBold.copyWith(fontSize: 18)),
                ]),

                //Cancel Booking Button
                Container(padding: const EdgeInsets.only(top: 5),
                  child: ElevatedButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) => const BookingCancelBottomSheet(),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF4F4F4),
                      minimumSize: const Size(double.infinity, 45),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                    child: Text('Cancel Booking', style: robotoBold.copyWith(color: Colors.grey.shade700, fontSize: 16)),
                  ),
                ),

                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Row(children: [

                    RichText(text: TextSpan(children: <TextSpan>[
                      TextSpan(text: 'Total ', style: robotoMedium.copyWith(fontSize: 14, color: Colors.black)),
                      TextSpan(text: '(inc. VAT/TAX)', style: robotoMedium.copyWith(fontSize: 10, color: Colors.grey.shade600))
                    ]))
                  ]),

                  Text('\$28.55', style: robotoBold.copyWith(fontSize: 18)),
                ]),

                //Swipe to Complete


                SwipeButton(
                  height: 45,
                  thumbPadding: const EdgeInsets.all(3),
                  thumb: Icon(Icons.arrow_forward_ios_outlined, color: Theme.of(context).primaryColor,),
                  activeThumbColor: Colors.white,
                  activeTrackColor: Theme.of(context).primaryColor,
                  onSwipe: () {
                    Get.toNamed('/vehicle-provider-details');
                  },
                  child: Text('Swipe to Complete', style: robotoMedium.copyWith(color: Colors.white, fontSize: 16)),
                ),

                //Complete Button
                Container(padding: const EdgeInsets.only(top: 5),
                  child: TaxiCommonButton(label: 'Complete', color: Theme.of(context).primaryColor, onPressed: () {}, minHeight: 45, minWidth: double.infinity)
                ),

                //Pay Now Button
                Container(padding: const EdgeInsets.only(top: 5),
                  child: TaxiCommonButton(label: 'Pay Now', color: Theme.of(context).primaryColor,
                    onPressed: () {
                      showModalBottomSheet(
                        isScrollControlled: true,
                        context: context,
                        builder: (BuildContext context) => const PaymentMethodBottomSheet(),
                      );
                    },
                  )
                ),

                //Give Review, Book Again Button
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Container(padding: const EdgeInsets.only(top: 5),
                    child: ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (BuildContext context) => const ReviewBottomSheet(),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(174, 45),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5), side: BorderSide(color: Theme.of(context).primaryColor, width: 1.0),),
                      ),
                      child: Text('Give Review', style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(width: 10),

                  Container(padding: const EdgeInsets.only(top: 5),
                    child: TaxiCommonButton(label: 'Book Again', color: Theme.of(context).primaryColor, onPressed: () {}, minHeight: 45, minWidth: 174)
                  )
                ])
              ]),
            ),
          ),*/
        ) : const Center(child: CircularProgressIndicator());
      }
    );
  }

  Widget bottomView(TripDetailsModel tripDetailsModel, double total) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withValues(alpha: 0.3), blurRadius: 10)],
      ),
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault, vertical: Dimensions.paddingSizeSmall),
      child: SafeArea(
        child: tripDetailsModel.tripStatus == TripStatusEnum.pending.name ? Column(spacing: Dimensions.paddingSizeSmall, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            RichText(text: TextSpan(children: <TextSpan>[
              TextSpan(text: 'estimated'.tr, style: robotoMedium.copyWith(fontSize: 14, color: Colors.black)),
              TextSpan(text: '(inc. VAT/TAX)', style: robotoMedium.copyWith(fontSize: 10, color: Colors.grey.shade600))
            ])),

            Text(PriceConverter.convertPrice(total), style: robotoBold.copyWith(fontSize: 18)),
          ]),

          //Cancel Booking Button
          ElevatedButton(
            onPressed: () {
              showModalBottomSheet(context: context,
                builder: (BuildContext context) => BookingCancelBottomSheet(tripId: tripDetailsModel.id!),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF4F4F4),
              minimumSize: const Size(double.infinity, 45),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
              elevation: 0,
            ),
            child: Text('cancel_booking'.tr, style: robotoBold.copyWith(color: Colors.grey.shade700)),
          ),
        ]) : tripDetailsModel.tripStatus == TripStatusEnum.completed.name && tripDetailsModel.paymentStatus != 'paid' ? CustomButton(
          buttonText: 'pay_now'.tr,
          onPressed: (){
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              builder: (BuildContext context) => TaxiPaymentBottomSheet(id: tripDetailsModel.id!, totalPrice: total),
            ).then((success) {
              if(success != null && success) {
                Get.find<TaxiOrderController>().getTripDetails(tripDetailsModel.id!, willUpdate: false);
              }
            });
          },
        ) : tripDetailsModel.tripStatus == TripStatusEnum.completed.name && tripDetailsModel.paymentStatus == 'paid'? Row(children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                if(tripDetailsModel.vehicleIdentity!.isNotEmpty) {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    context: context,
                    builder: (BuildContext context) => ReviewBottomSheet(vehicleList: tripDetailsModel.vehicleIdentity!),
                  );
                } else {
                  showCustomSnackBar('not_found_any_assigned_vehicle'.tr);
                }

              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(174, 45),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5), side: BorderSide(color: Theme.of(context).primaryColor, width: 1.0),),
              ),
              child: Text('give_review'.tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: 16)),
            ),
          ),
          // const SizedBox(width: Dimensions.paddingSizeSmall),
          //
          // Expanded(
          //   child: CustomButton(
          //     height: 45, radius: Dimensions.radiusSmall,
          //     buttonText: 'book_again'.tr,
          //     onPressed: (){},
          //   ),
          // )
        ]) : const SizedBox(width: double.infinity),
      ),
    );
  }

}
