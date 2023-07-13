import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/cart_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/response/cart_model.dart';
import 'package:sixam_mart/data/model/response/store_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/web_constrained_box.dart';
import 'package:sixam_mart/view/screens/cart/widget/cart_item_widget.dart';
import 'package:sixam_mart/view/screens/store/store_screen.dart';

class WebCardItemsWidget extends StatelessWidget {
  List<CartModel> cartList;
  WebCardItemsWidget({Key? key, required this.cartList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  GetBuilder<CartController>(
      builder: (cartController) {
        return Expanded(
          flex: 6,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const  BorderRadius.all(Radius.circular(Dimensions.radiusDefault)),
              color: Theme.of(context).cardColor,
              boxShadow: [BoxShadow(
                color: Theme.of(context).disabledColor.withOpacity(0.2),
                blurRadius: 5, spreadRadius: 1,
              )],
            ),

            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Product
              WebConstrainedBox(
                dataLength: cartList.length, minLength: 5, minHeight: 0.6,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: cartList.length,
                    padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                    itemBuilder: (context, index) {
                      return CartItemWidget(cart: cartList[index], cartIndex: index, addOns: cartController.addOnsList[index], isAvailable: cartController.availableList[index]);
                    },
                    separatorBuilder: (BuildContext context, int index) => const Divider(),
                  ),

                  const Divider(thickness: 0.5, height: 5),

                  Padding(
                    padding: const EdgeInsets.only(left: Dimensions.paddingSizeExtraSmall),
                    child: TextButton.icon(
                      onPressed: (){
                        cartController.forcefullySetModule(cartController.cartList[0].item!.moduleId!);
                        Get.toNamed(
                          RouteHelper.getStoreRoute(id: cartController.cartList[0].item!.storeId, page: 'item', moduleId: Get.find<SplashController>().module!.id, fromShare: false),
                          arguments: StoreScreen(store: Store(id: cartController.cartList[0].item!.storeId), fromModule: false, moduleId: Get.find<SplashController>().module!.id!, fromShare: false),
                        );
                      },
                      icon: Icon(Icons.add_circle_outline_sharp, color: Theme.of(context).primaryColor),
                      label: Text('add_more_items'.tr, style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeDefault)),
                    ),
                  ),


                ]),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),
            ]),
          ),
        );
      }
    );
  }
}
