import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/cart_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/view/screens/search/widget/search_field.dart';

class WebMenuBar extends StatefulWidget implements PreferredSizeWidget {
  @override
  State<WebMenuBar> createState() => _WebMenuBarState();

  @override
  Size get preferredSize => Size(Dimensions.WEB_MAX_WIDTH, 70);
}

class _WebMenuBarState extends State<WebMenuBar> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Center(child: Container(
      width: Dimensions.WEB_MAX_WIDTH,
      color: Theme.of(context).cardColor,
      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
      child: Row(children: [

        InkWell(
          onTap: () => Get.toNamed(RouteHelper.getInitialRoute()),
          child: Image.asset(Images.logo, width: 100),
        ),

        Get.find<LocationController>().getUserAddress() != null ? Expanded(child: InkWell(
          onTap: () => Get.toNamed(RouteHelper.getAccessLocationRoute('home')),
          child: Padding(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
            child: GetBuilder<LocationController>(builder: (locationController) {
              return Row(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    locationController.getUserAddress().addressType == 'home' ? Icons.home_filled
                        : locationController.getUserAddress().addressType == 'office' ? Icons.work : Icons.location_on,
                    size: 20, color: Theme.of(context).textTheme.bodyText1.color,
                  ),
                  SizedBox(width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                  Flexible(
                    child: Text(
                      locationController.getUserAddress().address,
                      style: robotoRegular.copyWith(
                        color: Theme.of(context).textTheme.bodyText1.color, fontSize: Dimensions.fontSizeSmall,
                      ),
                      maxLines: 1, overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: Theme.of(context).primaryColor),
                ],
              );
            }),
          ),
        )) : Expanded(child: SizedBox()),
        SizedBox(width: 20),

        Get.find<LocationController>().getUserAddress() == null ? Row(children: [
          MenuButton(title: 'home'.tr, onTap: () => Get.toNamed(RouteHelper.getInitialRoute())),
          SizedBox(width: 20),
          MenuButton(title: 'about_us'.tr, onTap: () => Get.toNamed(RouteHelper.getHtmlRoute('about-us'))),
          SizedBox(width: 20),
          MenuButton(title: 'privacy_policy'.tr, onTap: () => Get.toNamed(RouteHelper.getHtmlRoute('privacy-policy'))),
          SizedBox(width: 40),
        ]) : SizedBox(width: 300, child: SearchField(
          controller: _searchController,
          hint: Get.find<SplashController>().configModel.moduleConfig.module.showRestaurantText
              ? 'search_food_or_restaurant'.tr : 'search_item_or_store'.tr,
          suffixIcon: Icons.search,
          filledColor: Theme.of(context).backgroundColor,
          iconPressed: () {
            Get.toNamed(RouteHelper.getSearchRoute(queryText: _searchController.text.trim()));
            _searchController.text = '';
          },
          onSubmit: (text) {
            Get.toNamed(RouteHelper.getSearchRoute(queryText: _searchController.text.trim()));
            _searchController.text = '';
          },
        )),

        MenuIconButton(icon: Icons.notifications, onTap: () => Get.toNamed(RouteHelper.getNotificationRoute())),
        SizedBox(width: 20),
        MenuIconButton(icon: Icons.favorite, onTap: () => Get.toNamed(RouteHelper.getMainRoute('favourite'))),
        SizedBox(width: 20),
        MenuIconButton(icon: Icons.shopping_cart, isCart: true, onTap: () => Get.toNamed(RouteHelper.getCartRoute())),
        SizedBox(width: 20),
        MenuIconButton(icon: Icons.menu_open, onTap: () {
          Scaffold.of(context).openEndDrawer();
        }),
        SizedBox(width: 20),
        GetBuilder<AuthController>(builder: (authController) {
          return InkWell(
            onTap: () {
              Get.toNamed(authController.isLoggedIn() ? RouteHelper.getMainRoute('order') : RouteHelper.getSignInRoute(RouteHelper.main));
            },
            child: Container(
              height: 40,
              padding: EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_LARGE),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL),
                color: Theme.of(context).primaryColor,
              ),
              child: Row(children: [
                Icon(authController.isLoggedIn() ? Icons.person : Icons.lock, size: 20, color: Colors.white),
                SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                Text(authController.isLoggedIn() ? 'profile'.tr : 'sign_in'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeLarge, color: Colors.white)),
              ]),
            ),
          );
        }),

      ]),
    ));
  }
}

class MenuButton extends StatelessWidget {
  final String title;
  final Function onTap;
  MenuButton({@required this.title, @required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(title, style: robotoRegular),
    );
  }
}

class MenuIconButton extends StatelessWidget {
  final IconData icon;
  final bool isCart;
  final Function onTap;
  const MenuIconButton({@required this.icon, this.isCart = false, @required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: GetBuilder<CartController>(builder: (cartController) {
        return Stack(children: [
          Icon(icon, color: Theme.of(context).textTheme.bodyText1.color),
          (isCart && cartController.cartList.length > 0) ? Positioned(
            top: -5, right: -5,
            child: Container(
              height: 15, width: 15, alignment: Alignment.center,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).primaryColor),
              child: Text(
                cartController.cartList.length.toString(),
                style: robotoRegular.copyWith(fontSize: 12, color: Theme.of(context).cardColor),
              ),
            ),
          ) : SizedBox()
        ]);
      }),
    );
  }
}

