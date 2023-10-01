import 'package:flutter/material.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/basic_medicine_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/common_condition_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/middle_section_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/promotional_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/visit_again_view.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/category_view.dart';

class PharmacyHomeScreen extends StatelessWidget {
  const PharmacyHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      BannerView(isFeatured: false),
      CategoryView(),
      VisitAgainView(),
      ProductWithCategoriesView(),
      MiddleSectionBannerView(),
      BestStoreNearbyView(),
      JustForYouView(),
      NewOnMartView(isShop: false, isPharmacy: true),
      CommonConditionView(),
      PromotionalBannerView(),

    ]);
  }
}
