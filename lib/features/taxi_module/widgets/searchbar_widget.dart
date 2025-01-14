import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/taxi_module/taxi_location_screen/taxi_location_screen.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import '../../../../../util/images.dart';
import '../../../../../util/styles.dart';

class SearchbarWidget extends StatelessWidget {
  const SearchbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(30),color: Theme.of(context).colorScheme.surface),
      height: 50,
      child: InkWell(
        onTap: ()=> Get.to(()=> const TaxiLocationScreen(riderType: 'initial', fromAddress: null)),
        // onTap: ()=> Get.toNamed(RouteHelper.getTaxiModuleLocationRoute('initial', null)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

          Expanded(child: Text('where_to_go'.tr, style: robotoRegular.copyWith(fontSize: 12, color: Theme.of(context).hintColor,),),),

          Image.asset(Images.searchIconNewHome, height: 25, width: 25,),
        ]),
      ),
    );
  }
}
