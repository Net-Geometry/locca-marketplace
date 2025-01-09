import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/texi_module_new/home/controllers/taxi_home_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_favourite/controllers/taxi_favourite_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/controllers/taxi_order_controller.dart';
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

    Get.find<TaxiHomeController>().getTaxiBannerList(false);
    Get.find<TaxiHomeController>().getTopRatedCarList(1, false);
    if (AuthHelper.isLoggedIn()) {
      Get.find<AddressController>().getAddressList();
      Get.find<TaxiHomeController>().getTaxiCouponList(false);
      // Get.find<TaxiHomeController>().getHistoryTripList(1, false);
      Get.find<TaxiOrderController>().getTripList(1, isRunning: false);
      Get.find<TaxiFavouriteController>().getFavouriteTaxiList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(color: Theme.of(context).cardColor,
      child: const SingleChildScrollView(
        child: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // Banner Image
            BannerWidget(),
            SizedBox(height: Dimensions.paddingSizeLarge),

            SearchbarWidget(),
            SizedBox(height: Dimensions.paddingSizeLarge),

            MyAddressWidget(),

            TripHistoryWidget(),

            TopRatedVehicleWidget(),

            CouponWidget(),

            ReferAndEarnCard(),
            SizedBox(height: 60)

          ],),
        ),
      ),
    );
  }
}




