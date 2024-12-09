import 'package:get/get_connect/http/src/response/response.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class TaxiLocationServiceInterface{
  Future<Response> getPlaceDetails(String? placeID);
  Future<Response> getRouteBetweenCoordinates(LatLng origin, LatLng destination);
}