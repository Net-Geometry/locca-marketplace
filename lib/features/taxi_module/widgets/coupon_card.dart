import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_asset_image_widget.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/taxi_module/domain/models/coupons_model_new.dart';
import 'package:sixam_mart/features/taxi_module/common/models/taxi_coupon_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import '../../../util/images.dart';

class CouponCard extends StatelessWidget {
  final TaxiCouponModel couponModel;
  final bool? fromCouponScreen;
  final bool? fromBottomSheet;

  const CouponCard({super.key, required this.couponModel, this.fromCouponScreen = false, this.fromBottomSheet = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: fromCouponScreen! ? 0 :Dimensions.paddingSizeDefault, bottom: fromCouponScreen! ? Dimensions.paddingSizeSmall : 0),
      child: Stack(children: [

        Container(
          height: 80, width: fromCouponScreen! ? double.infinity : 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: fromCouponScreen! ? [BoxShadow(color: Theme.of(context).disabledColor.withValues(alpha: 0.2), blurRadius: 10)] : null,
          ),
          child: Stack(
            children: [
              CustomAssetImageWidget(fromCouponScreen! ? Images.taxiCouponSvg2 : Images.taxiCouponSvg, color: Theme.of(context).cardColor, width: double.infinity, fit: BoxFit.fill,),

              InkWell(
                highlightColor: Colors.transparent,
                onTap: () {
                  if(fromBottomSheet!) {
                    Get.back(result: couponModel.code??'');
                  } else {
                    Clipboard.setData(ClipboardData(text: couponModel.code!));
                    showCustomSnackBar('coupon_code_copied'.tr, isError: false, getXSnackBar: fromBottomSheet!);
                  }
                },
                child: Row(children: [

                  Expanded(flex: 8, child: Container(
                    padding: const EdgeInsets.only(left: Dimensions.paddingSizeLarge),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Text('Code: ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor)),
                        Text(couponModel.code??'', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault), overflow: TextOverflow.ellipsis),
                      ]),
                      const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                      Text(
                        '${couponModel.discount}${couponModel.discountType == 'percent' ? '%' : Get.find<SplashController>().configModel!.currencySymbol} ${'off'.tr}',
                      style: robotoRegular.copyWith(fontSize: 12, color: Colors.black,), overflow: TextOverflow.ellipsis,
                  ),
                    ]),
                  )),
                  Expanded(flex: 3,child: InkWell(
                      highlightColor: Colors.transparent,
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: couponModel.code!));
                      showCustomSnackBar('coupon_code_copied'.tr, isError: false, getXSnackBar: fromBottomSheet!);
                    },
                    child: Image.asset(Images.taxiCopyIcon, height: 20, width: 20)),
                  ),
                ]),
              ),
            ],
          ),
        ),

      ]),
    );
  }
}
