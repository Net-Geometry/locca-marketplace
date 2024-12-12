import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/vehicle_model.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';

import '../../../util/styles.dart';
import 'featured_item.dart';

class HorizontalVehicleCard extends StatelessWidget {
  final TopRatedCarsModel topRatedCarsModel;

  const HorizontalVehicleCard({super.key, required this.topRatedCarsModel});

  @override
  Widget build(BuildContext context) {
    final vehicleListModel = VehicleListRepository().getVehicleList();
    return Container(
        width: 240, height: 211,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1)),
        child: Padding(padding: const EdgeInsets.all(10.0),
          child: Column(children: [
            Stack(children: [
              Container(width: 230, height: 105,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.00),
                  image: DecorationImage(image: AssetImage('${topRatedCarsModel.image}'), fit: BoxFit.cover,),
                ),
                child: Stack(children: [

                  Positioned(top: 10, left: 0,
                    child: Container(width: 47, height: 18,
                      decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topRight:Radius.circular(5), bottomRight: Radius.circular(5)),),
                      child: Center(
                        child: Text('-${topRatedCarsModel.discountPercentage}', style: robotoBold.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),),
                      ),

                    ),
                  ),

                  Positioned(bottom: 5, right: 5, left: 60,
                    child: Container(
                      padding: const EdgeInsets.only(top: 2, bottom: 2, left: 10),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25),),
                      child: Row(children: [

                        Expanded(flex: 10,
                          child: Text('Same vehicle ${topRatedCarsModel.quantity} quantity available', style: robotoRegular.copyWith(fontSize: 8, color: Colors.black,),),
                        ),
                        // const SizedBox(width: 4),

                        Expanded(flex: 1,
                            child: Icon(Icons.info, size: 12, color: Colors.blue.shade200))],
                      ),
                    ),
                  )],
                ),
              )],
            ),
            const SizedBox(height: 10,),

            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                width: double.infinity,
                child: Text('${topRatedCarsModel.carName}', style: robotoRegular.copyWith(fontSize: 10, fontWeight: FontWeight.bold,), textAlign: TextAlign.left,),
              ),

              Padding(padding: const EdgeInsets.only(top: 4, bottom: 4),
                child: SizedBox(
                  width: double.infinity,
                  child: Text('${topRatedCarsModel.companyName}', style: robotoRegular.copyWith(color: Colors.grey, fontSize: 10,), textAlign: TextAlign.left,),
                ),
              )],
            ),
            const SizedBox(height: 8),

            SingleChildScrollView(scrollDirection: Axis.horizontal,
              child: Row(children: [

                FeatureItem(icon: Icons.star, text: '${topRatedCarsModel.rating}', iconColor: Colors.amber),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.ac_unit, text: '${topRatedCarsModel.hasAC}', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.time_to_leave, text: '${topRatedCarsModel.carType}', iconColor: Colors.grey),
                const SizedBox(width: 16),

                FeatureItem(icon: Icons.people_alt_outlined, text: '${topRatedCarsModel.seats} seats', iconColor: Colors.grey)],
              ),
            )],
          ),
        )
    );
  }
}
