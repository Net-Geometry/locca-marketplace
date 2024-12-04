import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/add_address_widget_new.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/banner_widget_new.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/coupons_widget_new.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/my_address_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/refer_and_earn_new.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/searchbar_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/top_rated_vehicle_widget.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/trip_history_widget.dart';

class TaxiModuleHomeScreen extends StatefulWidget {
  const TaxiModuleHomeScreen({super.key});

  @override
  State<TaxiModuleHomeScreen> createState() => _TaxiModuleHomeScreenState();
}

class _TaxiModuleHomeScreenState extends State<TaxiModuleHomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Container(color: Theme.of(context).cardColor,
      child: const SingleChildScrollView(
        child: SafeArea(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // Banner Image
            BannerWidgetNew(),
            SizedBox(height: 20),

            // Search Bar
            SearchbarWidget(),
            SizedBox(height: 20),

            // Add Address Section
            AddAddressWidgetNew(),

            //My Address Section
            MyAddressWidget(),

            //Trip History Section
            TripHistoryWidget(),

            // Top Rated Cars Section
            TopRatedVehicleWidget(),

            //Coupon Section
            CouponWidgetNew(),

            //Refer&Earn
            ReferAndEarnCard(),
            SizedBox(height: 60)

          ],),
        ),
      ),
    );
  }
}




