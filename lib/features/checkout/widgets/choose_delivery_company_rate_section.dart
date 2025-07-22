import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/cart/domain/models/cart_model.dart';
import 'package:sixam_mart/features/checkout/controllers/checkout_controller.dart';
import 'package:sixam_mart/features/checkout/domain/models/delivery_company_model.dart';
import 'package:sixam_mart/helper/auth_helper.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

class ChooseDeliveryCompanySection extends StatelessWidget {
  final List<AddressModel> address;
  final List<CartModel?>? cartList;

  const ChooseDeliveryCompanySection({super.key, required this.address, required this.cartList});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutController>(
      builder: (checkoutController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [BoxShadow(color: Theme.of(context).primaryColor.withValues(alpha: 0.05), blurRadius: 10)],
          ),
          padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge, horizontal: Dimensions.paddingSizeLarge),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('choose_delivery_agency'.tr, style: robotoMedium),
                  InkWell(
                    onTap: () async {
                      final CheckoutController checkoutController = Get.find<CheckoutController>();
                      final bool isGuestLogIn = AuthHelper.isGuestLoggedIn();
                      final finalAddress = isGuestLogIn ? checkoutController.guestAddress : address[checkoutController.addressIndex!];
                      double totalWeight = checkoutController.calculateTotalWeight(cartList: cartList);

                      if (!checkoutController.validateReceiverAddress(finalAddress)) return;
                      if (!checkoutController.validateParcelWeight(totalWeight)) return;

                      /// User || Receiver
                      String? sendCode = finalAddress?.postalCode;
                      String? sendState = finalAddress?.easyParcelState?.stateCode;
                      String? sendCountry = finalAddress?.easyParcelCountry?.countryCode;

                      /// Store || Sender
                      final currentContextStore = Get.find<CheckoutController>().store;
                      String? pickCode = currentContextStore?.postalCode;
                      String? pickState = currentContextStore?.easyParcelState?.stateCode;
                      String? pickCountry = currentContextStore?.easyParcelCountry?.countryCode;

                      if (pickCode == null || pickState == null || pickCountry == null || sendCode == null || sendState == null || sendCountry == null || totalWeight == 0) {
                        showCustomSnackBar('app_side_internal_error'.tr);
                        return;
                      }

                      Get.bottomSheet(
                        DeliveryCompanyBottomSheet(
                          pickCode: pickCode,
                          pickState: pickState,
                          pickCountry: pickCountry,
                          sendCode: sendCode,
                          sendState: sendState,
                          sendCountry: sendCountry,
                          weight: totalWeight.toStringAsFixed(2),
                        ),
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                      );
                    },
                    child: Image.asset(Images.paymentSelect, height: 24, width: 24),
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              /// Selected Delivery Company

              InkWell(
                onTap: () {},
                child: Row(
                  children: [
                    (checkoutController.selectedCompany?.courierLogo == null)
                        ? const Icon(Icons.credit_card, size: 12)
                        : CustomImage(image: checkoutController.selectedCompany?.courierLogo ?? '', height: 18, width: 18, fit: BoxFit.cover),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    Expanded(
                      child: Row(
                        children: [
                          Builder(
                            builder: (context) {
                              String? displayText = checkoutController.selectedCompany?.courierName;

                              return Text(
                                displayText ?? 'select_delivery_agency'.tr,
                                style: robotoMedium.copyWith(
                                  fontSize: Dimensions.fontSizeSmall,
                                  color: checkoutController.selectedCompany != null ? Theme.of(context).textTheme.bodyMedium!.color : Theme.of(context).disabledColor,
                                ),
                              );
                            },
                          ),
                          checkoutController.selectedCompany == null
                              ? Padding(
                                  padding: const EdgeInsets.only(left: Dimensions.paddingSizeExtraSmall),
                                  child: Icon(Icons.warning_rounded, size: 16, color: Theme.of(context).colorScheme.error),
                                )
                              : const SizedBox(),
                        ],
                      ),
                    ),
                    checkoutController.paymentMethodIndex != -1
                        ? PriceConverter.convertAnimationPrice(
                            checkoutController.viewTotalPrice,
                            textStyle: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).primaryColor),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class DeliveryCompanyBottomSheet extends StatefulWidget {
  final String pickCode;
  final String pickState;
  final String pickCountry;
  final String sendCode;
  final String sendState;
  final String sendCountry;
  final String weight;

  const DeliveryCompanyBottomSheet({
    super.key,
    required this.pickCode,
    required this.pickState,
    required this.pickCountry,
    required this.sendCode,
    required this.sendState,
    required this.sendCountry,
    required this.weight,
  });

  @override
  State<DeliveryCompanyBottomSheet> createState() => _DeliveryCompanyBottomSheetState();
}

class _DeliveryCompanyBottomSheetState extends State<DeliveryCompanyBottomSheet> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final CheckoutController checkoutController = Get.find<CheckoutController>();
       checkoutController.getDeliveryCompaniesWithRateCheck(
        pickCode: widget.pickCode,
        pickState: widget.pickState,
        pickCountry: widget.pickCountry,
        sendCode: widget.sendCode,
        sendState: widget.sendState,
        sendCountry: widget.sendCountry,
        weight: widget.weight,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutController>(builder: (logic) {
      if (logic.isGettingDeliveryRates) {
        return Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
          ),
        );
      }

      return DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(Dimensions.radiusLarge)),
            ),
            child: GetBuilder<CheckoutController>(
              builder: (controller) {

                if (controller.deliveryCompanyList == null || controller.deliveryCompanyList!.isEmpty) {
                  return Center(
                    child: Text(
                      'no_delivery_company_found'.tr,
                      style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).disabledColor),
                    ),
                  );
                }

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'choose_delivery_agency'.tr,
                      style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeSmall),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: controller.deliveryCompanyList!.length,
                        itemBuilder: (context, index) {
                          final Rate company = controller.deliveryCompanyList![index];
                          final String companyId = company.rateId;
                          final String companyName = company.courierName;
                          final String expectedDeliveryDate = company.delivery;
                          final String logoUrl = company.courierLogo;
                          final double price = double.tryParse(company.price)!;
                          return InkWell(
                            onTap: () {
                              controller.selectDeliveryCompany(companyId);
                              Get.back();
                            },
                            child: Card(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: ListTile(
                                leading: CustomImage(image: logoUrl, width: 40, height: 40),
                                title: Text(companyName),
                                subtitle: Text('$expectedDeliveryDate | ${PriceConverter.convertPrice(price, )}'),
                                trailing: Radio<String>(
                                  value: companyId,
                                  groupValue: controller.selectedCompanyId,
                                  onChanged: (_) {
                                    controller.selectDeliveryCompany(companyId);
                                    Get.back();
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          );
        },
      );
    });
  }
}
