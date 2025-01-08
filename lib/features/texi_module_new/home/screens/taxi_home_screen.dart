import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_favourite/screens/vehicle_favourite_screen.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_favourite/widgets/favourite_vendor_card.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/add_address_widget_new.dart';
import 'package:sixam_mart/features/texi_module_new/home/widgets/banner_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/coupons_widget.dart';
import 'package:sixam_mart/features/texi_module_new/home/widgets/my_address_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/refer_and_earn_new.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/searchbar_widget.dart';
import 'package:sixam_mart/features/texi_module_new/home/widgets/top_rated_vehicle_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_history_widget.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';

class TaxiHomeScreen extends StatefulWidget {
  const TaxiHomeScreen({super.key});

  @override
  State<TaxiHomeScreen> createState() => _TaxiHomeScreenState();
}

class _TaxiHomeScreenState extends State<TaxiHomeScreen> {

  @override
  void initState() {
    super.initState();

    Get.find<TaxiHomeController>().getTopRatedCarList(1, false);
    Get.find<TaxiHomeController>().getTaxiBannerList(false);
    if (AuthHelper.isLoggedIn()) {
      Get.find<AddressController>().getAddressList();
    }
    Get.find<TaxiHomeController>().getTaxiCouponList(false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(color: Theme.of(context).cardColor,
      child: SingleChildScrollView(
        child: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // Banner Image
            const BannerWidget(),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            // Search Bar
            const SearchbarWidget(),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            // Add Address Section
            // AddAddressWidgetNew(),

            //My Address Section
            const MyAddressWidget(),

            //Trip History Section
            const TripHistoryWidget(),

            // Top Rated Cars Section
            const TopRatedVehicleWidget(),

            Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(
                  buttonText: 'Favourite',
                onPressed: (){
                    Get.to(() => VehicleFavouriteScreen());
                },
              ),
            ),
            SizedBox(height: 10,),

            // Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
            //   child: CustomButton(
            //     buttonText: 'Favourite Vendor',
            //     onPressed: (){
            //       Get.to(() => FavouriteVendorCard());
            //     },
            //   ),
            // ),

            //Coupon Section
            const CouponWidget(),

            //Refer&Earn
            const ReferAndEarnCard(),
            const SizedBox(height: 60)

          ],),
        ),
      ),
    );
  }
}




