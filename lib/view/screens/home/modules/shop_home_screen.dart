import 'package:flutter/material.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/best_review_product_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/featured_categories_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/popular_store_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/store_wise_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/promo_code_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/flash_sale_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/item_that_you_love_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/most_popular_item_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/middle_section_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/special_offer_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/promotional_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/visit_again_view.dart';
import 'package:sixam_mart/view/screens/home/theme1/best_reviewed_item_view.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/category_view.dart';
class ShopHomeScreen extends StatelessWidget {
  const ShopHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      BannerView(isFeatured: false),
      CategoryView(),
      VisitAgainView(),
      MostPopularItemView(isFood: false, isShop: true),
      FlashSaleView(),
      MiddleSectionBannerView(),
      PopularStoreView(),
      SpecialOfferView(isFood: false, isShop: true),
      BestReviewedProductView(),
      JustForYouView(),
      FeaturedCategoriesView(),
      StoreWiseBannerView(),
      ItemThatYouLoveView(forShop: true,),
      NewOnMartView(isShop: true,isPharmacy: false),
      PromotionalBannerView(),
    ]);
  }
}
