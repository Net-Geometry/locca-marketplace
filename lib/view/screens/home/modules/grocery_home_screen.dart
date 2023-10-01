import 'package:flutter/material.dart';
import 'package:sixam_mart/view/screens/flash_sale/flash_sale_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_reviewed_item_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/store_wise_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/category_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/promo_code_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/item_that_you_love_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/most_popular_item_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/middle_section_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/special_offer_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/promotional_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/visit_again_view.dart';


class GroceryHomeScreen extends StatelessWidget {
  const GroceryHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      BannerView(isFeatured: false),
      CategoryView(),
      VisitAgainView(),
      SpecialOfferView(isFood: false, isShop: false),
      FlashSaleView(),
      BestStoreNearbyView(),
      MostPopularItemView(isFood: false, isShop: false),
      MiddleSectionBannerView(),
      BestReviewItemView(),
      StoreWiseBannerView(),
      JustForYouView(),
      ItemThatYouLoveView(forShop: false),
      PromoCodeBannerView(),
      NewOnMartView(isPharmacy: false, isShop: false),
      PromotionalBannerView(),
    ]);
  }
}
