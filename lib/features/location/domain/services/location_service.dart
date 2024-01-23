import 'package:sixam_mart/features/location/domain/repositories/location_repo_interface.dart';

import 'location_service_interface.dart';

class LocationService implements LocationServiceInterface{
  final LocationRepoInterface addressRepoInterface;
  LocationService({required this.addressRepoInterface});

}