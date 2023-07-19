import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_the_tooltip/just_the_tooltip.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/controller/wallet_controller.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/base/menu_drawer.dart';
import 'package:sixam_mart/view/base/no_data_screen.dart';
import 'package:sixam_mart/view/base/not_logged_in_screen.dart';
import 'package:sixam_mart/view/base/title_widget.dart';
import 'package:sixam_mart/view/base/web_page_title_widget.dart';
import 'package:sixam_mart/view/screens/wallet/widget/add_fund_dialogue.dart';
import 'package:sixam_mart/view/screens/wallet/widget/bonus_banner.dart';
import 'package:sixam_mart/view/screens/wallet/widget/history_item.dart';
import 'package:sixam_mart/view/screens/wallet/widget/wallet_bottom_sheet.dart';
import 'package:sixam_mart/view/screens/wallet/widget/wallet_card_widget.dart';
import 'package:sixam_mart/view/screens/wallet/widget/wallet_history_widget.dart';

class WalletScreen extends StatefulWidget {
  final bool fromWallet;
  final String? fundStatus;
  const WalletScreen({Key? key, required this.fromWallet, this.fundStatus}) : super(key: key);

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final ScrollController scrollController = ScrollController();
  final tooltipController = JustTheController();

  @override
  void initState() {
    super.initState();

    print('------------fund status : ${widget.fundStatus}');

    if(widget.fundStatus == 'success' || widget.fundStatus == 'fail' || widget.fundStatus == 'cancel'){
      Future.delayed(const Duration(seconds: 2), () => Get.dialog(Center(child: AddFundDialogue(status: widget.fundStatus))));
    }


    initCall();

  }

  void initCall(){
    if(Get.find<AuthController>().isLoggedIn()){
      Get.find<UserController>().getUserInfo();
      if(widget.fromWallet){
        Get.find<WalletController>().getWalletBonusList();
      }
      Get.find<WalletController>().getWalletTransactionList('1', false, widget.fromWallet);

      Get.find<WalletController>().setOffset(1);

      scrollController.addListener(() {
        if (scrollController.position.pixels == scrollController.position.maxScrollExtent
            && Get.find<WalletController>().transactionList != null
            && !Get.find<WalletController>().isLoading) {
          int pageSize = (Get.find<WalletController>().popularPageSize! / 10).ceil();
          if (Get.find<WalletController>().offset < pageSize) {
            Get.find<WalletController>().setOffset(Get.find<WalletController>().offset + 1);
            if (kDebugMode) {
              print('end of the page');
            }
            Get.find<WalletController>().showBottomLoader();
            Get.find<WalletController>().getWalletTransactionList(Get.find<WalletController>().offset.toString(), false, widget.fromWallet);
          }
        }
      });
    }
  }
  @override
  void dispose() {
    super.dispose();

    scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = Get.find<AuthController>().isLoggedIn();

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      endDrawer: const MenuDrawer(),endDrawerEnableOpenDragGesture: false,
      appBar: CustomAppBar(title: widget.fromWallet ? 'wallet'.tr : 'loyalty_points'.tr, backButton: true),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: isLoggedIn && !ResponsiveHelper.isDesktop(context) && !widget.fromWallet ? FloatingActionButton.extended(
        backgroundColor: Theme.of(context).primaryColor,
        label: Text(
          'convert_to_wallet_money'.tr,
          style: robotoBold.copyWith(color: Colors.white, fontSize: Dimensions.fontSizeDefault),
        ),
        onPressed: (){
          Get.dialog(
            Dialog(backgroundColor: Colors.transparent, child: WalletBottomSheet(
                fromWallet: widget.fromWallet, amount: Get.find<UserController>().userInfoModel!.loyaltyPoint == null ? '0' : Get.find<UserController>().userInfoModel!.loyaltyPoint.toString(),
            )),
          );
        },
      ) : null,
      body: GetBuilder<UserController>(
          builder: (userController) {
            return isLoggedIn ? userController.userInfoModel != null ? SafeArea(
              child: RefreshIndicator(
                onRefresh: () async{
                  Get.find<WalletController>().getWalletTransactionList('1', true, widget.fromWallet);
                  Get.find<UserController>().getUserInfo();
                },
                child: SingleChildScrollView(
                  controller: scrollController,
                  // padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.isDesktop(context) ? 0.0 : Dimensions.paddingSizeLarge),
                  child: Column(
                    children: [
                      WebScreenTitleWidget(title:  widget.fromWallet ? 'wallet'.tr : 'loyalty_points'.tr),
                      FooterView(
                        child: SizedBox(width: Dimensions.webMaxWidth,
                          child: GetBuilder<WalletController>(
                              builder: (walletController) {
                                return ResponsiveHelper.isDesktop(context) ? Padding( padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
                                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Expanded ( flex: 4 , child: Column(children: [
                                          Container(
                                            decoration: ResponsiveHelper.isDesktop(context) ? BoxDecoration(
                                              color: Theme.of(context).cardColor,
                                              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
                                            ) : null,
                                            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                                            child: WalletCardWidget( fromWallet: widget.fromWallet)
                                          ),
                                        ],
                                      )),
                                      const SizedBox(width: Dimensions.paddingSizeDefault),

                                      Expanded (flex: 6, child: Column(children: [
                                        Container(
                                          decoration: ResponsiveHelper.isDesktop(context) ? BoxDecoration(
                                            color: Theme.of(context).cardColor,
                                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
                                          ) : null,
                                          padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                                          child: WalletHistoryWidget(fromWallet: widget.fromWallet))],
                                      )),
                                    ]),
                                )
                             : Column(children: [

                                // Padding(
                                //   padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.isDesktop(context) ? 0.0 : Dimensions.paddingSizeLarge),
                                //   child: Stack(children: [
                                //     Container(
                                //       padding: const EdgeInsets.all(Dimensions.paddingSizeExtraLarge),
                                //       decoration: BoxDecoration(
                                //         borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                //         color: widget.fromWallet ? Theme.of(context).primaryColor : Theme.of(context).primaryColor.withOpacity(0.2),
                                //       ),
                                //       child:  Row(mainAxisAlignment: widget.fromWallet ? MainAxisAlignment.start : MainAxisAlignment.center, children: [
                                //
                                //           !widget.fromWallet ? Image.asset(Images.loyal , height: 60, width: 60, color: widget.fromWallet ? Theme.of(context).cardColor : null) : const SizedBox(),
                                //           SizedBox(width: !widget.fromWallet ? Dimensions.paddingSizeExtraLarge : 0),
                                //
                                //           widget.fromWallet ? Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                //             Text('wallet_amount'.tr,style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor)),
                                //             const SizedBox(height: Dimensions.paddingSizeSmall),
                                //
                                //             Row(children: [
                                //               Text(
                                //                 PriceConverter.convertPrice(userController.userInfoModel!.walletBalance), textDirection: TextDirection.ltr,
                                //                 style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Theme.of(context).cardColor),
                                //               ),
                                //               const SizedBox(width: Dimensions.paddingSizeSmall),
                                //
                                //               JustTheTooltip(
                                //                 backgroundColor: Colors.black87,
                                //                 controller: tooltipController,
                                //                 preferredDirection: AxisDirection.right,
                                //                 tailLength: 14,
                                //                 tailBaseWidth: 20,
                                //                 content: Padding(
                                //                   padding: const EdgeInsets.all(8.0),
                                //                   child: Text(
                                //                     'if_you_want_to_add_fund_to_your_wallet_then_click_add_fund_button'.tr,
                                //                     style: robotoRegular.copyWith(color: Colors.white),
                                //                   ),
                                //                 ),
                                //                 child: InkWell(
                                //                   onTap: () => tooltipController.showTooltip(),
                                //                   child: Icon(Icons.info_outline, color: Theme.of(context).cardColor),
                                //                 ),
                                //               ),
                                //             ]),
                                //           ]) : Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                                //
                                //             Text(
                                //               '${'loyalty_points'.tr} !',
                                //               style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).textTheme.bodyLarge!.color),
                                //             ),
                                //
                                //             Text(
                                //               userController.userInfoModel!.loyaltyPoint == null ? '0' : userController.userInfoModel!.loyaltyPoint.toString(),
                                //               style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge, color: Theme.of(context).textTheme.bodyLarge!.color),
                                //             ),
                                //
                                //             const SizedBox(height: Dimensions.paddingSizeSmall),
                                //           ])
                                //         ]),
                                //       ),
                                //
                                //     widget.fromWallet ? Positioned(
                                //       top: 30, right: 20,
                                //       child: InkWell(
                                //         onTap: (){
                                //           Get.dialog(
                                //             const Dialog(backgroundColor: Colors.transparent, child: AddFundDialogue()),
                                //           );
                                //         },
                                //         child: Container(
                                //           decoration: BoxDecoration(shape: BoxShape.circle, color: Theme.of(context).cardColor),
                                //           padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                //           child: const Icon(Icons.add),
                                //         ),
                                //       ),
                                //     ) : const SizedBox(),
                                //
                                //   ]),
                                // ),
                                // const SizedBox(height: Dimensions.paddingSizeLarge),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                                  child: WalletCardWidget( fromWallet: widget.fromWallet),
                                ),
                                widget.fromWallet ? const BonusBanner() : const SizedBox(),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                                  child: WalletHistoryWidget(fromWallet: widget.fromWallet),
                                )
                                // Padding(
                                //   padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.isDesktop(context) ? 0.0 : Dimensions.paddingSizeLarge),
                                //   child: Column(children: [
                                //     Padding(
                                //       padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraLarge),
                                //       child: TitleWidget(title: widget.fromWallet ? 'wallet_history'.tr : 'point_history'.tr),
                                //     ),
                                //     walletController.transactionList != null ? walletController.transactionList!.isNotEmpty ? GridView.builder(
                                //       key: UniqueKey(),
                                //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                //         crossAxisSpacing: 50,
                                //         mainAxisSpacing: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeLarge : 0.01,
                                //         childAspectRatio: ResponsiveHelper.isDesktop(context) ? 5 : 4.45,
                                //         crossAxisCount: ResponsiveHelper.isMobile(context) ? 1 : 1,
                                //       ),
                                //       physics:  const NeverScrollableScrollPhysics(),
                                //       shrinkWrap:  true,
                                //       itemCount: walletController.transactionList!.length ,
                                //       padding: EdgeInsets.only(top: ResponsiveHelper.isDesktop(context) ? 28 : 25),
                                //       itemBuilder: (context, index) {
                                //         return HistoryItem(index: index,fromWallet: widget.fromWallet, data: walletController.transactionList );
                                //       },
                                //     ) : NoDataScreen(text: 'no_data_found'.tr) : WalletShimmer(walletController: walletController),
                                //
                                //     walletController.isLoading ? const Center(child: Padding(
                                //       padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
                                //       child: CircularProgressIndicator(),
                                //     )) : const SizedBox(),
                                //   ]),
                                // )

                              ]);
                            }
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ) : const Center(child: CircularProgressIndicator()) : NotLoggedInScreen(callBack: (value){
              initCall();
              setState(() {});
            });
          }
      ),
    );
  }
}

class WalletShimmer extends StatelessWidget {
  final WalletController walletController;
  const WalletShimmer({Key? key, required this.walletController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      key: UniqueKey(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 50,
        mainAxisSpacing: ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeLarge : 0.01,
        childAspectRatio: ResponsiveHelper.isDesktop(context) ? 5 : 4.1,
        crossAxisCount: ResponsiveHelper.isMobile(context) ? 1 : 2,
      ),
      physics:  const NeverScrollableScrollPhysics(),
      shrinkWrap:  true,
      itemCount: 10,
      padding: EdgeInsets.only(top: ResponsiveHelper.isDesktop(context) ? 28 : 25),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
          child: Shimmer(
            duration: const Duration(seconds: 2),
            enabled: walletController.transactionList == null,
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(height: 10, width: 50, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
                    const SizedBox(height: 10),
                    Container(height: 10, width: 70, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
                  ]),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Container(height: 10, width: 50, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
                    const SizedBox(height: 10),
                    Container(height: 10, width: 70, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
                  ]),
                ],
              ),
              Padding(padding: const EdgeInsets.only(top: Dimensions.paddingSizeLarge), child: Divider(color: Theme.of(context).disabledColor)),
            ],
            ),
          ),
        );
      },
    );
  }
}