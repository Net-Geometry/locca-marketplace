import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/coupons_model_new.dart';
import 'package:sixam_mart/features/texi_module_new/home/domain/models/taxi_coupon_model.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import '../../../util/images.dart';

class CouponCard extends StatelessWidget {
  final TaxiCouponModel couponModel;

  const CouponCard({super.key, required this.couponModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: Dimensions.paddingSizeDefault),
      child: Stack(children: [

        Container(
          height: 80, width: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(image: AssetImage(Images.tripCouponBgLight), fit: BoxFit.cover),
          ),
          child: InkWell(
            highlightColor: Colors.transparent,
            onTap: () {
              Clipboard.setData(ClipboardData(text: couponModel.code!));
              showCustomSnackBar('coupon_code_copied'.tr, isError: false);
            },
            child: Row(children: [

              Expanded(flex: 8, child: Container(
                padding: const EdgeInsets.only(left: Dimensions.paddingSizeLarge),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text('Code: ', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey)),
                    Text(couponModel.code??'', style: robotoMedium.copyWith(fontSize: 14, color: Colors.black,), overflow: TextOverflow.ellipsis)],
                  ),
                  const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                  Text('${couponModel.discount} discount', style: robotoRegular.copyWith(fontSize: 12, color: Colors.black,), overflow: TextOverflow.ellipsis),
                ]),
              )),
              Expanded(flex: 3,child: Image.asset(Images.taxiCopyIcon, height: 20, width: 20)),
            ]),
          ),
        ),

      ]),
    );
  }
}
