import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/data/model/body/taxi_vehicles_filter_body.dart';
import 'package:sixam_mart/util/app_constants.dart';

class RiderRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;

  RiderRepo({@required this.apiClient, @required this.sharedPreferences});

  Future<Response> getPlaceDetails(String placeID) async {
    return await apiClient.getData('${AppConstants.PLACE_DETAILS_URI}?placeid=$placeID');
  }

  Future<Response> getRouteBetweenCoordinates(LatLng origin, LatLng destination) async {
    return await apiClient.getData('${AppConstants.DIRECTION_URI}'
        '?origin_lat=${origin.latitude}&origin_lng=${origin.longitude}'
        '&destination_lat=${destination.latitude}&destination_lng=${destination.longitude}');
  }

  Future<Response> getTopRatedVehiclesList(int offset) async {
    return await apiClient.getData('${AppConstants.TOP_RATED_VEHICLES_LIST}?offset=$offset&limit=10');
  }

  Future<Response> getVehiclesList(TaxiVehicleFilterBody body, int offset) async {
    return await apiClient.getData('${AppConstants.VEHICLES_LIST}?offset=$offset&limit=10&start_latitude=${body.from.latitude}'
        '&start_longitude=${body.from.longitude}&end_latitude=${body.to.latitude}&end_longitude=${body.to.longitude}'
        '&fare_category=${body.fareCategory}&distance=${body.distance}&filter_type=${body.filterType}&search=');
  }
}