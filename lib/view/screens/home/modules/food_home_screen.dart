import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_reviewed_item_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/category_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/item_that_you_love_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/most_popular_item_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/special_offer_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/visit_again_view.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';

class FoodHomeScreen extends StatelessWidget {
  const FoodHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = Get.find<AuthController>().isLoggedIn();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const BannerView(isFeatured: false),
      const CategoryView(),
      isLoggedIn ? const VisitAgainView(fromFood: true) : const SizedBox(),
      const SpecialOfferView(isFood: true, isShop: false),
      const BestReviewItemView(),
      const BestStoreNearbyView(),
      const ItemThatYouLoveView(forShop: false),
      const MostPopularItemView(isFood: true, isShop: false),
      const JustForYouView(),
      const NewOnMartView(isNewStore: true, isPharmacy: false, isShop: false),
    ]);
  }
}
