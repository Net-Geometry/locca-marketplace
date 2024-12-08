import 'package:get/get_connect/http/src/response/response.dart';
import 'package:sixam_mart/features/texi_module_new/domain/repository/taxi_repository_interface.dart';
import 'package:sixam_mart/features/texi_module_new/domain/services/taxi_location_service_interface.dart';

class TaxiLocationService implements TaxiLocationServiceInterface{
  TaxiRepositoryInterface taxiRepositoryInterface;
  TaxiLocationService({required this.taxiRepositoryInterface});

  @override
  Future<Response> getPlaceDetails(String? placeID) async {
    return await taxiRepositoryInterface.getPlaceDetails(placeID);
  }
}