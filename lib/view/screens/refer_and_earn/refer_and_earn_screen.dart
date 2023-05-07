import 'package:expandable_bottom_sheet/expandable_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/base/menu_drawer.dart';
import 'package:sixam_mart/view/base/not_logged_in_screen.dart';
import 'package:sixam_mart/view/screens/refer_and_earn/widget/bottom_sheet_view.dart';

class ReferAndEarnScreen extends StatefulWidget {
  const ReferAndEarnScreen({Key? key}) : super(key: key);

  @override
  State<ReferAndEarnScreen> createState() => _ReferAndEarnScreenState();
}

class _ReferAndEarnScreenState extends State<ReferAndEarnScreen> {
  late bool _isLoggedIn;

  @override
  void initState() {
    super.initState();

    _isLoggedIn = Get.find<AuthController>().isLoggedIn();

    if(_isLoggedIn && Get.find<UserController>().userInfoModel == null) {
      Get.find<UserController>().getUserInfo();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const MenuDrawer(),endDrawerEnableOpenDragGesture: false,
      appBar: CustomAppBar(title: 'refer_and_earn'.tr),
      body: ExpandableBottomSheet(
        background: Center(
          child: _isLoggedIn ? SingleChildScrollView(
            child: FooterView(
              child: SizedBox(
                width: Dimensions.webMaxWidth,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                  child: GetBuilder<UserController>(builder: (userController) {
                      return Column( children: [

                        Image.asset(
                          Images.referImage, width: ResponsiveHelper.isDesktop(context) ? 200 : 500,
                          height: ResponsiveHelper.isDesktop(context) ? 250 : 150, fit: BoxFit.contain,
                        ),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        Text('earn_money_on_every_referral'.tr, style: robotoRegular.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeSmall)),
                        const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                        Text(
                            '${'one_referral'.tr}= ${PriceConverter.convertPrice(Get.find<SplashController>().configModel != null
                                ? Get.find<SplashController>().configModel!.refEarningExchangeRate!.toDouble() : 0.0)}',
                            style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault), textDirection: TextDirection.ltr,
                        ),
                        const SizedBox(height: 40),

                        Text('invite_friends_and_business'.tr , style: robotoBold.copyWith(fontSize: Dimensions.fontSizeOverLarge), textAlign: TextAlign.center),
                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        Text('copy_your_code_share_it_with_your_friends'.tr , style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall), textAlign: TextAlign.center),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        Text('your_personal_code'.tr , style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor), textAlign: TextAlign.center),
                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        DottedBorder(
                          color: Theme.of(context).primaryColor,
                          strokeWidth: 1,
                          strokeCap: StrokeCap.butt,
                          dashPattern: const [8, 5],
                          padding: const EdgeInsets.all(0),
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(50),
                          child: SizedBox(
                            height: 50,
                            child: (userController.userInfoModel != null) ? Row(children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: Dimensions.paddingSizeLarge),
                                  child: Text(
                                    userController.userInfoModel != null ? userController.userInfoModel!.refCode ?? '' : '',
                                    style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraLarge),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  if(userController.userInfoModel!.refCode!.isNotEmpty){
                                    Clipboard.setData(ClipboardData(text: '${userController.userInfoModel != null ? userController.userInfoModel!.refCode : ''}'));
                                    showCustomSnackBar('referral_code_copied'.tr, isError: false);
                                  }
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(color: Theme.of(context).primaryColor, borderRadius: BorderRadius.circular(50)),
                                  padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraLarge),
                                  margin: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                                  child: Text('copy'.tr, style: robotoMedium.copyWith(color: Theme.of(context).cardColor, fontSize: Dimensions.fontSizeDefault)),
                                ),
                              ),
                            ]) : const CircularProgressIndicator(),
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        CustomButton(buttonText: 'share'.tr,icon: Icons.share, onPressed: () => Share.share('${'this_is_my_refer_code'.tr}: ${userController.userInfoModel!.refCode}')),

                      ]);
                    }
                  ),
                ),
              ),
            ),
          ) : const NotLoggedInScreen(),
        ),

        persistentContentHeight: 60,
        expandableContent: const BottomSheetView(),

      ),
    );
  }
}
