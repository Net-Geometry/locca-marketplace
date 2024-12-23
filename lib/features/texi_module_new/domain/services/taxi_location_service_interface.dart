import 'package:get/get_connect/http/src/response/response.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';

abstract class TaxiLocationServiceInterface{
  Future<Response> getPlaceDetails(String? placeID);
  Future<Response> getRouteBetweenCoordinates(LatLng origin, LatLng destination);
  Future<void> saveSearchAddress(List<AddressModel> addresses);
  Future<List<AddressModel>> getSearchAddresses();
}