import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/widgets/horizontal_vehicle_card.dart';
import 'headers_new.dart';
import '../texi_module_repository/vehicle_repository.dart';

class TopRatedVehicleWidget extends StatelessWidget {
  const TopRatedVehicleWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final topCars = TopRatedCarRepository().getCarModel();

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
        child: HeadersNew(title: 'Top Rated Cars', onSeeAllPressed: () {},)
      ),
      const SizedBox(height: 9),

      InkWell(
        onTap: (){Get.toNamed('/texi-module-location');},
        child: SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: TopRatedCarRepository.topCar.length,
            padding: const EdgeInsets.only(left: 16),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(padding: const EdgeInsets.only(right: 8.0),
                child: HorizontalVehicleCard(topRatedCarsModel: TopRatedCarRepository.topCar[index]),
              );
            },
          ),
        ),
      ),
      const SizedBox(height: 20),
    ]);
  }
}