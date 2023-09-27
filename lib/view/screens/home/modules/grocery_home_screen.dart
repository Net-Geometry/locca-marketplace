import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/notification_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/store_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/item_view.dart';
import 'package:sixam_mart/view/base/paginated_list_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/store_wise_banner_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/best_store_nearby_view.dart';
import 'package:sixam_mart/view/screens/home/grocery/widget/category_view.dart';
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
import 'package:sixam_mart/view/screens/home/home_screen.dart';
import 'package:sixam_mart/view/screens/home/theme1/best_reviewed_item_view.dart';
import 'package:sixam_mart/view/screens/home/theme1/item_campaign_view1.dart';
import 'package:sixam_mart/view/screens/home/theme1/popular_item_view1.dart';
import 'package:sixam_mart/view/screens/home/theme1/popular_store_view1.dart';
import 'package:sixam_mart/view/screens/home/widget/filter_view.dart';
import 'package:sixam_mart/view/screens/home/widget/module_view.dart';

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
      BestReviewedItemView(),
      StoreWiseBannerView(),
      JustForYouView(),
      ItemThatYouLoveView(forShop: false),
      PromoCodeBannerView(),
      NewOnMartView(isPharmacy: false, isShop: false),
      PromotionalBannerView(),
    ]);
  }
}
