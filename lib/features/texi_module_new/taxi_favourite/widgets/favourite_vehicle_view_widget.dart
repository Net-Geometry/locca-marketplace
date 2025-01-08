import 'package:sixam_mart/features/favourite/controllers/favourite_controller.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/taxi_view.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_favourite/controllers/taxi_favourite_controller.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_favourite/widgets/favourite_vendor_card.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/common/widgets/footer_view.dart';
import 'package:sixam_mart/common/widgets/item_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouriteVehicleViewWidget extends StatelessWidget {
  final bool isProvider;
  final bool isSearch;
  const FavouriteVehicleViewWidget({super.key, required this.isProvider, this.isSearch = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      // FavouriteVendorCard()

      GetBuilder<TaxiFavouriteController>(builder: (taxiFavouriteController) {
        return RefreshIndicator(
          onRefresh: () async {
            await taxiFavouriteController.getFavouriteList();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: FooterView(
              child: SizedBox(
                width: Dimensions.webMaxWidth,
                child: Padding(
                  padding: EdgeInsets.only(bottom: ResponsiveHelper.isDesktop(context) ? 0 : 80.0),
                  child: TaxiView(isProvider: isProvider, vehicles: taxiFavouriteController.wishVehicleList, providers: taxiFavouriteController.wishProviderList,
                  noDataText: 'no_wish_data_found'.tr, isFeatured: true,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
