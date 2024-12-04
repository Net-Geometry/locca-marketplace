import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/popular_destinations_model.dart';
class PopularDestinationsRepository {
  static final List<PopularDestinationsModel> popularDestinations = [
    const PopularDestinationsModel(logo: Icons.navigation, place: 'United International University', address: 'Road 9/a, house - 666, Dhaka'),
    const PopularDestinationsModel(logo: Icons.navigation, place: 'KFC, Mirpur 12', address: 'Road 9/a, house - 666, Dhaka'),
    const PopularDestinationsModel(logo: Icons.navigation, place: 'Central Museum', address: 'Road 9/a, house - 666, Dhaka'),
    const PopularDestinationsModel(logo: Icons.navigation, place: 'International Airport', address: 'Road 9/a, house - 666, Dhaka'),
  ];

  List<PopularDestinationsModel> getPopularDestinations() {
    return popularDestinations;
  }
}
