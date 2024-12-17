import 'package:flutter/material.dart';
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
        // Transform(
        //   alignment: Alignment.center,
        //   transform: Matrix4.identity()..scale(-1.0, 1.0, 1.0),
        //   child: Container(height: 100, width: 208,
        //     decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(16),
        //       image: const DecorationImage(image: AssetImage(Images.tripCouponBgLight), fit: BoxFit.cover),
        //     ),
        //   ),
        // ),

        Container(
          height: 80, width: 250,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(image: AssetImage(Images.tripCouponBgLight), fit: BoxFit.cover),
          ),
          child: Row(children: [

            Expanded(flex: 8, child: Container(
              // color: Colors.green,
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

      ]),
    );
  }
}
