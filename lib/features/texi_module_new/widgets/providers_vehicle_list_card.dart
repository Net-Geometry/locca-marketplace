import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/vehicle_model.dart';

import '../../../util/styles.dart';
import 'featured_item.dart';

class ProvidersVehicleListCard extends StatelessWidget {
  final TopRatedCarsModel topRatedCarsModel;
  final VehicleListModel vehicleListModel;

  const ProvidersVehicleListCard({super.key, required this.topRatedCarsModel, required this.vehicleListModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12, left: 20, right: 20),
      padding: const EdgeInsets.all(15),
      height: 270,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey.shade100, width: 1)),
      constraints: const BoxConstraints(minWidth: 50),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(topRatedCarsModel.carName ?? '', style: robotoMedium.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
              ),

              Padding(padding: const EdgeInsets.only(top: 4),
                child: Text(topRatedCarsModel.companyName ?? '', style: robotoRegular.copyWith(color: Colors.grey, fontSize: 10,), textAlign: TextAlign.left),
              )],
            ),
          ),

          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('\$400.00', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700)),

            RichText(text: TextSpan(children: <TextSpan>[
              TextSpan(text: '\$45.00', style: robotoBold.copyWith(fontSize: 16, color: const Color(0xFF039D55))),
              TextSpan(text: ' /hr', style: robotoRegular.copyWith(fontSize: 12, color: const Color(0xFF039D55)))]),
            )],
          )],
        ),

        Container(height: 145,
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.00),
            image: DecorationImage(image: AssetImage(topRatedCarsModel.image ?? ''),fit: BoxFit.cover,),
          ),
          child: Stack(children: [
            Positioned(top: 10, right: 0,
              child: Container(width: 47, height: 18,
                decoration: BoxDecoration(color: Colors.red[400], borderRadius: const BorderRadius.only(topLeft: Radius.circular(5), bottomLeft: Radius.circular(5),),),
                child: Center(
                  child: Text('-${topRatedCarsModel.discountPercentage ?? ''}', style: robotoBold.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ),
            )],
          ),
        ),
        const SizedBox(height: 14),

        // Features
        SingleChildScrollView(scrollDirection: Axis.horizontal,
          child: Row(children: [
            FeatureItem(icon: Icons.star, text: '${topRatedCarsModel.rating ?? ''}', iconColor: Colors.amber,),
            const SizedBox(width: 16),

            FeatureItem(icon: Icons.ac_unit, text: topRatedCarsModel.hasAC ?? '', iconColor: Colors.grey),
            const SizedBox(width: 16),

            FeatureItem(icon: Icons.time_to_leave, text: topRatedCarsModel.carType ?? '', iconColor: Colors.grey),
            const SizedBox(width: 16),

            FeatureItem(icon: Icons.people_alt_outlined, text: '${topRatedCarsModel.seats ?? ''} seats', iconColor: Colors.grey),
            const SizedBox(width: 16),

            FeatureItem(icon: Icons.call_split_rounded, text: vehicleListModel.gear ?? '', iconColor: Colors.grey)],
          ),
        )],
      ),
    );
  }
}