import 'package:flutter/material.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/best_reviewed_item_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/category_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/item_that_you_love_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/most_popular_item_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/special_offer_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/visit_again_view.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';

class FoodHomeScreen extends StatelessWidget {
  const FoodHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
