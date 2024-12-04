import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';

import '../../../util/images.dart';
import '../../../util/styles.dart';

class PaymentMethodBottomSheet extends StatelessWidget {
  const PaymentMethodBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height*0.75),
      child: Column(children: [
        Flexible(child: SingleChildScrollView(
          child: Column(children: [

            Padding(padding: const EdgeInsets.only(top: 10, left: 17, right: 17),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [

                Container(width: 33, height: 4.0, decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),),

                Container(alignment: Alignment.centerRight,
                  child: GestureDetector(
                      onTap: () {Get.back();},
                      child: Icon(Icons.close, size: 24, color: Colors.grey[300])
                  )
                ),

                //title
                Text('Choose Payment Method', style: robotoBold.copyWith(fontSize: 16)),

                Padding(padding: const EdgeInsets.only(bottom: 4, top: 13),
                  child: Text('Total Bill', style: robotoMedium.copyWith(fontSize: 14, color: Colors.grey.shade700)),
                ),

                Text('\$100.00', style: robotoMedium.copyWith(fontSize: 20, color: Theme.of(context).primaryColor)),

                //Wallet Balance
                Container(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1),),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Text('Wallet Balance', style: robotoMedium.copyWith(fontSize: 12, color: Colors.grey.shade700)),

                      Text('\$150.00', style: robotoMedium.copyWith(fontSize: 18))
                    ]),

                    InkWell(
                      child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Theme.of(context).primaryColor, width: 1)),
                        child: Padding(padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 20),
                          child: Text('Apply', style: robotoMedium.copyWith(fontSize: 12, color: Theme.of(context).primaryColor)),
                          ),
                        ),
                      )
                  ]),
                ),

                //Cash Payment
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1),),
                  child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                      Text('Cash Payment', style: robotoBold.copyWith(fontSize: 14)),

                      const Icon(Icons.radio_button_off, size: 16)
                    ]),
                  ),
                ),

                //Wallet Remaining Balance
                Container(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
                  margin: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Text('Wallet Remaining Balance', style: robotoMedium.copyWith(fontSize: 12, color: Colors.grey.shade700)),

                      Row(children: [

                        Text('\$50.00', style: robotoMedium.copyWith(fontSize: 18)),
                        Text(' (Applied)', style: robotoRegular.copyWith(fontSize: 12, color: const Color(0xFF039D55)))

                      ])
                    ]),

                    const InkWell(
                      child: Padding(padding: EdgeInsets.only(top: 4, bottom: 4, left: 17),
                        child: Icon(Icons.close, color: Colors.red, size: 25,),
                      ),
                    )
                  ]),
                ),

                //wallet Payment
                Container(margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10),),
                  child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                      Text('Wallet Payment', style: robotoBold.copyWith(fontSize: 14)),
                      Text('\$100.00', style: robotoMedium.copyWith(fontSize: 18))

                    ]),
                    ),
                  ),

                  //wallet Payment with remaining bill
                  Container(margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)),
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                      child: Column(children: [

                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                          Text('Wallet Payment', style: robotoMedium.copyWith(fontSize: 14, color: Colors.grey.shade700)),
                          Text('\$50.00', style: robotoMedium.copyWith(fontSize: 14, color: Colors.grey.shade700))

                        ]),
                        const SizedBox(height: 5),

                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                          Text('Remaining Bill', style: robotoMedium.copyWith(fontSize: 14)),
                          Text('\$50.00', style: robotoBold.copyWith(fontSize: 18))

                        ])
                      ]),
                    ),
                  ),

                  Text('* Please select how to pay remain billing amount.', style: robotoRegular.copyWith(fontSize: 12, color: const Color(0xFFE74B4B))),
                  const SizedBox(height: 10),

                  //Online Payment
                  Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1),),
                    child: Padding(padding: const EdgeInsets.only(left: 16, right: 16, top: 13),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                        Text('Online Payment',  style: robotoBold.copyWith(fontSize: 14)),
                        const SizedBox(height: 15),

                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [

                              Image.asset(Images.bkashLogo, height: 40, width: 40),
                              const SizedBox(width: 5),

                              Text('Bkash', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700))

                            ]),

                            Row(children: [
                              Image.asset(Images.mercadoPago, height: 45, width: 45),
                              const SizedBox(width: 5),

                              Text('Mercado pago', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700))
                            ]),

                            Row(children: [
                              Image.asset(Images.sslcommerz, height: 45, width: 45),
                              const SizedBox(width: 5),

                              Text('SSLCommerz', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700))
                            ])
                          ]),

                          const Column(children: [
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            // children: List.generate(3, (index) => const Icon(Icons.radio_button_off, size: 16),),
                            Icon(Icons.radio_button_off, size: 16),

                            Padding(padding: EdgeInsets.symmetric(vertical: 28),
                              child: Icon(Icons.radio_button_off, size: 16),
                            ),

                            Icon(Icons.radio_button_off, size: 16)
                          ])
                        ])
                      ]),
                    ),
                  ),

                  //Offline Payment
                  Container(margin: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1)),
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text('Offline Payment', style: robotoBold.copyWith(fontSize: 14)),

                        const Icon(Icons.radio_button_off, size: 16)
                      ]),
                    ),
                  ),

              ]),
            )
          ]),
        )),

        Padding(padding: const EdgeInsets.all(16),
          child: Column(children: [

            TaxiCommonButton(label: 'Proceed',   color: const Color(0xFF93A2AE), onPressed: () {}),

            TaxiCommonButton(label: 'Make Payment', color: Theme.of(context).primaryColor, onPressed: () {}),

            TaxiCommonButton(label: 'Proceed',   color: Theme.of(context).primaryColor, onPressed: () {}),

          ]),
        ),
      ]),
    );
  }
}
