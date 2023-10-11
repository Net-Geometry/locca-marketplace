import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/data/model/response/offline_method_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
class OfflinePaymentButton extends StatelessWidget {
  final bool isSelected;
  final List<OfflineMethodModel> offlineMethodList;
  final bool isOfflinePaymentActive;
  final Function onTap;
  final OrderController orderController;
  final ParcelController? parcelController;
  final bool forParcel;
  const OfflinePaymentButton({Key? key, required this.isSelected, required this.offlineMethodList, required this.isOfflinePaymentActive, required this.onTap, required this.orderController, this.parcelController, this.forParcel = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (isOfflinePaymentActive && offlineMethodList.isNotEmpty) ? InkWell(
      onTap: onTap as void Function()?,
      child: Container(
        width: Dimensions.webMaxWidth,
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          border: Border.all(color: forParcel ? Colors.transparent : Theme.of(context).disabledColor, width: 0.3),
        ),
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeLarge),
        margin: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
        child: Column(children: [
          Row(children: [
            Container(
              height: 20, width: 20,
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).cardColor,
                  border: Border.all(color: Theme.of(context).disabledColor)
              ),
              child: Icon(Icons.check, color: Theme.of(context).cardColor, size: 16),
            ),
            const SizedBox(width: Dimensions.paddingSizeDefault),

            Expanded(
              child: Text(
                'pay_offline'.tr,
                style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault),
                overflow: TextOverflow.ellipsis, maxLines: 1,
              ),
            ),

            isSelected ? Icon(Icons.info_rounded, color: Theme.of(context).primaryColor, size: 18) : const SizedBox(),

            const SizedBox(width: Dimensions.paddingSizeSmall),
          ]),
          SizedBox(height: isSelected ? Dimensions.paddingSizeLarge : 0),

          isSelected ? GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: Dimensions.paddingSizeDefault,
              mainAxisSpacing: Dimensions.paddingSizeDefault,
              mainAxisExtent: 50,
              crossAxisCount: ResponsiveHelper.isDesktop(context) ? 4 : 3,
            ),
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: offlineMethodList.length,
            itemBuilder: (context, index) {
              bool isSelected = !forParcel ? orderController.selectedOfflineBankIndex == index : parcelController?.selectedOfflineBankIndex == index;
              return InkWell(
                onTap: () {
                  if(!forParcel) {
                    orderController.selectOfflineBank(index);
                  } else {
                    parcelController?.selectOfflineBank(index);
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                  ),
                  child: Center(child: Text(offlineMethodList[index].methodName!,
                    style: robotoMedium.copyWith(color: isSelected ? Theme.of(context).cardColor : Theme.of(context).textTheme.bodyMedium!.color!),
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                  )),
                ),
              );
            },
          ) : const SizedBox(),

        ]),
      ),
    ) : const SizedBox();
  }
}
