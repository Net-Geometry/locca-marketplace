
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:sixam_mart/features/texi_module_new/domain/repository/taxi_repository.dart';

abstract class TaxiRepositoryInterface {
  Future<Response> getPlaceDetails(String? placeID);
}