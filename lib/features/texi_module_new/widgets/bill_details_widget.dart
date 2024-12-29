import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart_model.dart';
import 'package:sixam_mart/helper/price_converter.dart';
import 'package:sixam_mart/util/dimensions.dart';

import '../../../util/styles.dart';

class BillDetailsWidget extends StatelessWidget {
  final UserData? user;
  const BillDetailsWidget({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Text('bill_details'.tr, style: robotoBold.copyWith(fontSize: 14)),

            GestureDetector(
              onTap: () {},
              child: Icon(Icons.info, size: 18, color: Theme.of(context).primaryColor),
            ),

          ]),
          const SizedBox(height: 12),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('trip_cost'.tr, style: robotoRegular),
            Text(PriceConverter.convertPrice(user?.totalCartPrice??0), style: robotoRegular, textDirection: TextDirection.ltr),
          ]),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text('trip_cost'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade700)),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Text('trip_discount'.tr, style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700)),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Text('coupon_discount'.tr, style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

            ]),

            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [

              Text('\$552.00', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

              Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text('-\$12', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),
              ),

              Text('-\$40', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

            ]),
          ]),

          Padding(padding: const EdgeInsets.only(top: 10),
            child: Container(height: 1,
              margin: const EdgeInsets.only(bottom: 10),
              color: Theme.of(context).primaryColor.withOpacity(0.08),
            ),
          ),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,children: [

            Column(crossAxisAlignment: CrossAxisAlignment.start,children: [

              Text('Subtotal', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

              Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                child: RichText(text: TextSpan(children: <TextSpan>[

                  TextSpan(text: 'VAT',style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

                  TextSpan(text: ' (5%)',style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade500),)])

                ),
              ),

              RichText(text: TextSpan(children: <InlineSpan>[

                TextSpan(text: 'Service Fee',style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

                const WidgetSpan(child: Padding(padding: EdgeInsets.only(left: 5), child: Icon(Icons.info_outline, size: 14))),

              ])),

            ]),

            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [

              Text('\$500.00', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

              Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text('+\$8.25', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),
              ),

              Text('+\$5.00', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),
            ]),
          ]),

    ]);
  }
}
