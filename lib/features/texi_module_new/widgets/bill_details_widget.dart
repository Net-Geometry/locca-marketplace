import 'package:flutter/material.dart';

import '../../../util/styles.dart';

class BillDetailsWidget extends StatelessWidget {
  const BillDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Text('Bill Details', style: robotoBold.copyWith(fontSize: 14)),

            GestureDetector(
              onTap: () {},
              child: Icon(Icons.info, size: 18, color: Theme.of(context).primaryColor),
            ),

          ]),
          const SizedBox(height: 12),

          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Text('Trip Cost', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700)),

              Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text('Trip Discount', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700)),
              ),

              Text('Coupon Discount', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade700),),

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
