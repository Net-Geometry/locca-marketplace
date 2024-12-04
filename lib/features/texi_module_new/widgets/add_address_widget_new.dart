import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../util/images.dart';
import '../../../../../util/styles.dart';

class AddAddressWidgetNew extends StatelessWidget {
  const AddAddressWidgetNew({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 16, left: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add Address', style: robotoBold.copyWith(fontSize: 14, height: 1.17),),
          const SizedBox(height: 10),

          Container(height: 88, padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: Row(children: [

              InkWell(
                onTap: (){Get.toNamed('/service-vehicle');},
                child: Container(padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.green[50]?.withOpacity(0.4), borderRadius: BorderRadius.circular(5)),
                    child: Icon(Icons.add, color: Theme.of(context).primaryColor)
                  ),
              ),
              const SizedBox(width: 17),

              Expanded(flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(padding: const EdgeInsets.only(top: 9),
                      child: Text('Add address', style: robotoBold.copyWith(fontSize: 12)),
                    ),

                    Text('Type or select from map', style: robotoRegular.copyWith(color: Colors.grey, fontSize: 10))],
                  ),
              ),

                Expanded(flex: 1, child: Image.asset(Images.addAddress))],
            ),
          ),
        ],
      ),
    );
  }
}
