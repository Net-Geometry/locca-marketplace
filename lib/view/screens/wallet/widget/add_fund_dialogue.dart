import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/wallet_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_image.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
class AddFundDialogue extends StatefulWidget {
  const AddFundDialogue({Key? key}) : super(key: key);

  @override
  State<AddFundDialogue> createState() => _AddFundDialogueState();
}

class _AddFundDialogueState extends State<AddFundDialogue> {
  final TextEditingController inputAmountController = TextEditingController();
  final FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    Get.find<WalletController>().isTextFieldEmpty('', isUpdate: false);
    Get.find<WalletController>().changeDigitalPaymentName('', isUpdate: false);

  }

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [

      Align(
        alignment: Alignment.topRight,
        child: InkWell(
          onTap: (){
            Get.back();
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).cardColor.withOpacity(0.5),
            ),
            padding: const EdgeInsets.all(3),
            child: const Icon(Icons.clear),
          ),
        ),
      ),
      const SizedBox(height: Dimensions.paddingSizeSmall),

      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          color: Theme.of(context).cardColor,
        ),
        width: context.width,
        padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
        child: GetBuilder<WalletController>(
          builder: (walletController) {
            return SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const SizedBox(height: Dimensions.paddingSizeLarge),

                Text('add_fund_to_wallet'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                Text('add_fund_form_secured_digital_payment_gateways'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall), textAlign: TextAlign.center),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                CustomTextField(
                  titleText: 'enter_amount'.tr,
                  hintText: 'enter_amount'.tr,
                  inputType: TextInputType.number,
                  focusNode: focusNode,
                  inputAction: TextInputAction.done,
                  controller: inputAmountController,
                  textAlign: TextAlign.center,
                  onChanged: (String value){
                    walletController.isTextFieldEmpty(value);
                  },
                ),

                /*TextField(inputFormatters: <TextInputFormatter>[
                  LengthLimitingTextInputFormatter(
                    Get.find<SplashController>().configModel!.currencySymbolDirection == 'left'
                    ? AppConstants.balanceInputLen + (AppConstants.balanceInputLen / 3).floor()
                        + Get.find<SplashController>().configModel!.currencySymbol!.length
                    : AppConstants.balanceInputLen + (AppConstants.balanceInputLen / 3).ceil()
                        + Get.find<SplashController>().configModel!.currencySymbol!.length,
                  ),

                  CurrencyTextInputFormatter(
                    decimalDigits: 0,
                    locale: Get.find<SplashController>().configModel!.currencySymbolDirection == 'left' ? 'en' : 'fr',
                    symbol:'${Get.find<SplashController>().configModel!.currencySymbol}',
                  ),
                ],
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  controller: inputAmountController,
                  focusNode: focusNode,
                  textAlignVertical: TextAlignVertical.center,
                  textAlign: TextAlign.center,
                  style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).textTheme.titleLarge!.color),
                  decoration: InputDecoration(
                    // isCollapsed : true,
                    hintText: 'enter_amount'.tr,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      borderSide: BorderSide(style: BorderStyle.solid, width: 0.3, color: Theme.of(context).primaryColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      borderSide: BorderSide(style: BorderStyle.solid, width: 1, color: Theme.of(context).primaryColor),
                    ),
                    border : OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      borderSide: BorderSide(style: BorderStyle.solid, width: 0.3, color: Theme.of(context).primaryColor),
                    ),
                    hintStyle: robotoRegular.copyWith(
                      fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).textTheme.titleLarge!.color!.withOpacity(0.7),
                    ),
                  ),
                  onChanged: (String value){
                  walletController.isTextFieldEmpty(value);
                  },
                ),*/
                const SizedBox(height: Dimensions.paddingSizeLarge),

                walletController.amountEmpty ? Row(children: [
                  Text('payment_method'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
                  const SizedBox(width: Dimensions.paddingSizeExtraSmall),

                  Expanded(child: Text('faster_and_secure_way_to_pay_bill'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor))),
                ]) : const SizedBox(),
                const SizedBox(height: Dimensions.paddingSizeSmall),

                walletController.amountEmpty ? Get.find<SplashController>().configModel!.activePaymentMethodList!.isNotEmpty ? ListView.builder(
                    itemCount: Get.find<SplashController>().configModel!.activePaymentMethodList!.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index){
                      bool isSelected = Get.find<SplashController>().configModel!.activePaymentMethodList![index].getWay! == walletController.digitalPaymentName;
                      return InkWell(
                        onTap: (){
                          walletController.changeDigitalPaymentName(Get.find<SplashController>().configModel!.activePaymentMethodList![index].getWay!);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: isSelected ? Colors.blue.withOpacity(0.05) : Colors.transparent,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault)
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeLarge),
                          child: Row(children: [
                            Container(
                              height: 20, width: 20,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).cardColor,
                                  border: Border.all(color: Theme.of(context).disabledColor)
                              ),
                              child: Icon(Icons.check, color: Theme.of(context).cardColor, size: 16),
                            ),
                            const SizedBox(width: Dimensions.paddingSizeDefault),

                            CustomImage(
                              height: 20, fit: BoxFit.contain,
                              image: '${Get.find<SplashController>().configModel!.baseUrls!.gatewayImageUrl}/${Get.find<SplashController>().configModel!.activePaymentMethodList![index].getWayImage!}',
                            ),
                            const SizedBox(width: Dimensions.paddingSizeSmall),

                            Text(
                              Get.find<SplashController>().configModel!.activePaymentMethodList![index].getWayTitle!,
                              style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault),
                            ),
                          ]),
                        ),
                      );
                    }) : Text('no_payment_method_is_available'.tr, style: robotoMedium) : const SizedBox(),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                CustomButton(
                  buttonText: 'add_fund'.tr,
                  isLoading: walletController.isLoading,
                  onPressed: (){
                    if(inputAmountController.text.isEmpty){
                      showCustomSnackBar('please_provide_transfer_amount'.tr);
                    }else if(double.parse(inputAmountController.text) <= 0){
                      showCustomSnackBar('you_can_not_add_less_then_zero_amount_in_wallet'.tr);
                    }else if(inputAmountController.text == '0'){
                      showCustomSnackBar('you_can_not_add_zero_amount_in_wallet'.tr);
                    }else if(walletController.digitalPaymentName == ''){
                      showCustomSnackBar('please_select_payment_method'.tr);
                    }else{
                      double amount = double.parse(inputAmountController.text.replaceAll(Get.find<SplashController>().configModel!.currencySymbol!, ''));
                      walletController.addFundToWallet(amount, walletController.digitalPaymentName!);
                    }
                  },
                ),

              ]),
            );
          }
        ),
      )
    ]);
  }
}
