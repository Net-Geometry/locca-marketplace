import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/saved_address_model.dart';


class SavedAddressRepository {
  static final List<SavedAddressModel> savedAddress = [
    const SavedAddressModel(logo: Icons.home, place: 'Home - ', address: '50, lake circus, Kolabagan'),
    const SavedAddressModel(logo: Icons.cases, place: 'Office - ', address: 'Road 9/a, house - 666, Dhaka'),
  ];

  List<SavedAddressModel> getSavedAddress() {
    return savedAddress;
  }
}
