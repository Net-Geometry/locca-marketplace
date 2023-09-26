import 'package:flutter/material.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/basic_medicine_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/common_condition_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/middle_section_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/promotional_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/visit_again_view.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/category_view.dart';

class PharmacyHomeScreen extends StatelessWidget {
  const PharmacyHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      BannerView(isFeatured: false),
      CategoryView(),
      VisitAgainView(),
      BasicMedicineNearbyView(),
      MiddleSectionBannerView(),
      BestStoreNearbyView(),
      JustForYouView(),
      NewOnMartView(isShop: false, isPharmacy: true),
      CommonConditionView(),
      PromotionalBannerView(),
    ]);
  }
}
