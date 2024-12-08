import 'package:get/get_connect/http/src/response/response.dart';

abstract class TaxiLocationServiceInterface{
  Future<Response> getPlaceDetails(String? placeID);
}