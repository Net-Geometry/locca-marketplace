import 'package:flutter/material.dart';
import '../domain/models/my_address_model_new.dart';

class MyAddressRepositoryNew {
  static final List<MyAddressModelNew> myAddressNew = [
    MyAddressModelNew(title: 'Home', address: 'Q97M+JRF, bashir uddin Rd, Dhaka', icon: Icons.home_outlined),
    MyAddressModelNew(title: 'Office', address: 'Q97M+JRF, bashir uddin Rd, Dhaka', icon: Icons.home_repair_service_rounded),
    MyAddressModelNew(title: 'Other', address: 'Q97M+JRF, bashir uddin Rd, Dhaka', icon: Icons.location_searching_outlined),
  ];

  List<MyAddressModelNew> getAddressNew() {
    return myAddressNew;
  }
}
