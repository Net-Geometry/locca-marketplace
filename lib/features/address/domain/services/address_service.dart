import 'package:get/get.dart';
import 'package:sixam_mart/features/address/domain/repositories/address_repo_interface.dart';

import 'address_service_interface.dart';

class AddressService implements AddressServiceInterface{
  final AddressRepoInterface addressRepoInterface;
  AddressService({required this.addressRepoInterface});

}