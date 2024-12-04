import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/custom/taxi_common_button.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';

import '../../../util/images.dart';
import '../../../util/styles.dart';
import '../custom/custom_slider.dart';

class VehicleFilterBottomSheet extends StatelessWidget {

  const VehicleFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {

    final carBrands = VehicleListRepository().getVehicleList();

    List<String> vehicleType = ['zip', 'Luxury', 'Suv', 'Sedan', 'Limousine'];
    List<String> totalSeats = ['2 Seats', '4 Seats', '3 Seats', '2 Seats', '1 Seats'];

    return Container(constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.72, minHeight: 500,),
      child: Container(
        constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * 0.7
        ),
        child: Column(

          children: [
            Flexible(child: SingleChildScrollView(
              child: Column(children: [

                  Container(
                    decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(15.0), topRight: Radius.circular(15.0),),),
                    child: Padding(padding: const EdgeInsets.only(top: 10),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [

                        Container(width: 33, height: 4.0, decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0),),),

                        Container(padding: const EdgeInsets.only(right: 10),
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                                onTap: () {Get.back();},
                                child: Icon(Icons.close, size: 24, color: Colors.grey[300])
                            )
                        ),


                        //title
                        Padding(padding: const EdgeInsets.only(bottom: 10, top: 20),
                          child: Text('Filter by', style: robotoMedium.copyWith(fontSize: 16.0, color: Theme.of(context).primaryColor)),
                        ),

                        Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                            Text('Price Range', style: robotoBold.copyWith(fontSize: 14),),
                            const SizedBox(height: 14),

                            Container(height: 38,
                              margin: const EdgeInsets.only(bottom: 18),
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1),),
                              child: Row( mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [

                                RichText(text: TextSpan(children: <TextSpan>[
                                  TextSpan(text: '\$50', style: robotoRegular.copyWith(color: Colors.black, fontSize: 14)),
                                  TextSpan(text: '/hr', style: robotoRegular.copyWith(color: Colors.grey.shade600, fontSize: 14))])
                                ),

                                Container(width: 1, height: 23, color: const Color(0xFFCFD6E4),),

                                RichText(text: TextSpan(children: <TextSpan>[
                                  TextSpan(text: '\$150', style: robotoRegular.copyWith(color: Colors.black, fontSize: 14)),
                                  TextSpan(text: '/hr', style: robotoRegular.copyWith(color: Colors.grey.shade600, fontSize: 14))])
                                )],
                              ),
                            ),

                            //RangeSlider
                            const CustomSlider(),

                            Text('Brands', style: robotoBold.copyWith(fontSize: 14),),
                            const SizedBox(height: 10),

                            SizedBox(height: 65,
                              child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: carBrands.length,
                                  itemBuilder: (context, index) {
                                    return Row(children: [

                                      Container(height: 60, decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey, width: 0.2),),
                                        child: Padding(padding: const EdgeInsets.all(10.0),
                                            child: Image(image: AssetImage(carBrands[index].carLogo ?? ''))),
                                      ),

                                      const SizedBox(width: 10,)],
                                    );
                                  }
                              ),
                            ),
                            const SizedBox(height: 15,),

                            Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Text('Vehicle type', style: robotoBold.copyWith(fontSize: 14),),
                            ),

                            SizedBox(height: 34,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: vehicleType.length,
                                itemBuilder: (context, index) {
                                  return Row(children: [
                                    Stack(children: [

                                      Container(
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade400, width: index == 2 ? 0.7 : 0.2,),),
                                        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                            child: Text(vehicleType[index], style: robotoRegular.copyWith(fontSize: 12, fontWeight: index == 2 ? FontWeight.bold : FontWeight.normal))),
                                      ),

                                      if (index == 2)
                                        Positioned(right: 0.1, top: 0.1,
                                          child: Image.asset(Images.checkMark, height: 14, width: 14),
                                        )],
                                    ),

                                    const SizedBox(width: 10)],
                                  );
                                },
                              ),
                            ),

                            Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                                child: Text('Seats', style: robotoBold.copyWith(fontSize: 14))
                            ),

                            SizedBox(height: 34,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: totalSeats.length,
                                itemBuilder: (context, index) {
                                  return Row(children: [
                                    Stack(children: [

                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(color: Colors.grey.shade400, width: index == 1 ? 0.7 : 0.2,),
                                        ),
                                        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                            child: Text(totalSeats[index], style: robotoRegular.copyWith(fontSize: 12, fontWeight: index == 1 ? FontWeight.bold : FontWeight.normal))),
                                      ),

                                      if (index == 1)
                                        Positioned(right: 0.1, top: 0.1,
                                          child: Image.asset(Images.checkMark, height: 14, width: 14,),
                                        )],
                                    ),

                                    const SizedBox(width: 10)]
                                  );
                                },
                              ),
                            ),

                            Padding(padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Text('Colling', style: robotoBold.copyWith(fontSize: 14),),
                            ),

                            Row(children: [

                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Container(height: 34,
                                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade100, width: 1),),
                                    child: Padding(padding: const EdgeInsets.only(right: 15, left: 15, top: 7),
                                      child: Text('Air Conditioned', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade600)),
                                    )),
                              ),

                              Stack(children: [
                                Container(height: 34,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade300, width: 1),),
                                  child: Padding(padding: const EdgeInsets.only(right: 15, left: 15, top: 7),
                                    child: Text('Air Conditioned', style: robotoBold.copyWith(fontSize: 12, color: Colors.black),),),
                                ),

                                Positioned(right: 2, top: 2,
                                  child: Image.asset(Images.checkMark, height: 14, width: 14,),
                                )],
                              )],
                            ),

                            const SizedBox(height: 10)],
                          ),
                        )]
                      ),
                    ),
                  )],
                ),
              ),

            ),

            Padding(padding: const EdgeInsets.all(16),
              child: TaxiCommonButton(label: 'Apply Filter', color: Theme.of(context).primaryColor, onPressed: () {Get.toNamed('/vehicle-details');}, minHeight: 40,minWidth: double.infinity,)
            ),
          ],
        ),
      ),
    );
  }
}