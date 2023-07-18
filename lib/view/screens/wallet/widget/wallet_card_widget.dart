import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/screens/wallet/widget/add_fund_dialogue.dart';

class WalletCardWidget extends StatelessWidget {
  final bool fromWallet;
  const WalletCardWidget({Key? key, required this.fromWallet}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tooltipController = JustTheController();
    return GetBuilder<UserController>(
      builder: (userController) {
        return Column(
          children: [
            Stack(children: [
              Container(
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraLarge),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                  color: fromWallet ? Theme.of(context).primaryColor : Theme.of(context).primaryColor.withOpacity(0.2),
                ),
                child:  Row(mainAxisAlignment: fromWallet ? MainAxisAlignment.start : MainAxisAlignment.center, children: [

                  !fromWallet ? Image.asset(Images.loyal , height: 60, width: 60, color: fromWallet ? Theme.of(context).cardColor : null) : const SizedBox(),
                  SizedBox(width: !fromWallet ? Dimensions.paddingSizeExtraLarge : 0),

                  fromWallet ? Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text('wallet_amount'.tr,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor)),
                    const SizedBox(height: Dimensions.paddingSizeSmall),

                    Row(children: [
                      Text(
                        PriceConverter.convertPrice(userController.userInfoModel!.walletBalance), textDirection: TextDirection.ltr,
                        style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Theme.of(context).cardColor),
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),

                      JustTheTooltip(
                        backgroundColor: Colors.black87,
                        controller: tooltipController,
                        preferredDirection: AxisDirection.right,
                        tailLength: 14,
                        tailBaseWidth: 20,
                        content: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'if_you_want_to_add_fund_to_your_wallet_then_click_add_fund_button'.tr,
                            style: robotoRegular.copyWith(color: Colors.white),
                          ),
                        ),
                        child: InkWell(
                          onTap: () => tooltipController.showTooltip(),
                          child: Icon(Icons.info_outline, color: Theme.of(context).cardColor),
                        ),
                      ),
                    ]),
                  ]) : Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [

                    Text(
                      '${'loyalty_points'.tr} !',
                      style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).textTheme.bodyLarge!.color),
                    ),

                    Text(
                      userController.userInfoModel!.loyaltyPoint == null ? '0' : userController.userInfoModel!.loyaltyPoint.toString(),
                      style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Theme.of(context).textTheme.bodyLarge!.color),
                    ),

                    const SizedBox(height: Dimensions.paddingSizeSmall),
                  ])
                ]),
              ),

              fromWallet ? Positioned(
                top: 30, right: 20,
                child: InkWell(
                  onTap: (){
                    Get.dialog(
                      const Dialog(backgroundColor: Colors.transparent, child: AddFundDialogue()),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).cardColor),
                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                    child: const Icon(Icons.add),
                  ),
                ),
              ) : const SizedBox(),

              // ResponsiveHelper.isDesktop(context) && !widget.fromWallet ? Positioned(
              //   top: 30, right: 20,
              //   child: InkWell(
              //     onTap: (){
              //       Get.dialog(
              //         Dialog(backgroundColor: Colors.transparent, child: WalletBottomSheet(
              //           fromWallet: widget.fromWallet, amount: Get.find<UserController>().userInfoModel!.loyaltyPoint == null ? '0' : Get.find<UserController>().userInfoModel!.loyaltyPoint.toString(),
              //         )),
              //       );
              //     },
              //     child: Container(
              //       decoration: BoxDecoration(
              //         color: Theme.of(context).primaryColor,
              //         borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              //       ),
              //       padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
              //       child:  Text('convert_to_wallet_money'.tr, style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeSmall)),
              //     ),
              //   ),
              // ) : const SizedBox(),
            ]),
          ],
        );
      }
    );
  }
}
