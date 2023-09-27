import 'package:flutter/material.dart';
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
    return const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      BannerView(isFeatured: false),
      CategoryView(),
      VisitAgainView(fromFood: true),
      SpecialOfferView(isFood: true, isShop: false),
      BestReviewedItemView(),
      BestStoreNearbyView(),
      ItemThatYouLoveView(forShop: false),
      MostPopularItemView(isFood: true, isShop: false),
      JustForYouView(),
      NewOnMartView(isNewStore: true, isPharmacy: false, isShop: false),
    ]);
  }
}
