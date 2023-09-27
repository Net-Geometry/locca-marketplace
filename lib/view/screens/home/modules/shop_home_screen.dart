import 'package:flutter/material.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/basic_medicine_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_review_product_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/featured_categories_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/popular_store_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/store_wise_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/promo_code_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/flash_sale_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/item_that_you_love_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/just_for_you_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/most_popular_item_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/new_on_mart_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/middle_section_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/special_offer_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/promotional_banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/visit_again_view.dart';
import 'package:sixam_mart/view/screens/home/widget/banner_view.dart';
import 'package:sixam_mart/view/screens/home/widget/grocery/category_view.dart';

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
      // BestReviewedProductView(true),
      ProductWithCategoriesView(fromShop: true),
      JustForYouView(),
      FeaturedCategoriesView(),
      StoreWiseBannerView(),
      ItemThatYouLoveView(forShop: true,),
      NewOnMartView(isShop: true,isPharmacy: false),
      PromotionalBannerView(),
    ]);
  }
}
