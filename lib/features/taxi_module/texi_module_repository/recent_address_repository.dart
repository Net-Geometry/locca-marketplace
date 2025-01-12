import 'package:flutter/material.dart';
import '../domain/models/recent_address_model.dart';

class RecentAddressRepository {
  static final List<RecentAddressModel> recentAddress = [
    const RecentAddressModel(logo: Icons.location_on_rounded, place: 'United International University', address: 'Road 9/a, house - 666, Dhaka'),
    const RecentAddressModel(logo: Icons.home, place: 'Home', address: '50, lake circus, kolabagan'),
    const RecentAddressModel(logo: Icons.cases, place: 'Office', address: 'Road 9/a, 6amTech, Dhaka'),
  ];

  List<RecentAddressModel> getRecentAddress() {
    return recentAddress;
  }

  static final List<RecentAddressModel> popularDestinations = [
    const RecentAddressModel(logo: Icons.navigation, place: 'United International University', address: 'Road 9/a, house - 666, Dhaka'),
    const RecentAddressModel(logo: Icons.navigation, place: 'KFC, Mirpur 12', address: 'Road 9/a, house - 666, Dhaka'),
    const RecentAddressModel(logo: Icons.navigation, place: 'Central Museum', address: 'Road 9/a, house - 666, Dhaka'),
    const RecentAddressModel(logo: Icons.navigation, place: 'International Airport', address: 'Road 9/a, house - 666, Dhaka'),
  ];

  List<RecentAddressModel> getPopularDestinations() {
    return popularDestinations;
  }
}
