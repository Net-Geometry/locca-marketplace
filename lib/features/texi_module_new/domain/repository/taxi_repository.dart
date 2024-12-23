import 'dart:convert';

import 'package:get/get_connect/http/src/response/response.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/api/api_client.dart';
import 'package:sixam_mart/features/address/domain/models/address_model.dart';
import 'package:sixam_mart/features/texi_module_new/domain/repository/taxi_repository_interface.dart';
import 'package:sixam_mart/util/app_constants.dart';

class TaxiRepository implements TaxiRepositoryInterface{
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  TaxiRepository({required this.sharedPreferences, required this.apiClient});

  @override
  Future<Response> getPlaceDetails(String? placeID) async {
    return await apiClient.getData('${AppConstants.placeDetailsUri}?placeid=$placeID');
  }

  @override
  Future<Response> getRouteBetweenCoordinates(LatLng origin, LatLng destination) async {
    return await apiClient.getData('${AppConstants.directionUri}'
        '?origin_lat=${origin.latitude}&origin_lng=${origin.longitude}'
        '&destination_lat=${destination.latitude}&destination_lng=${destination.longitude}');
  }

  @override
  Future<void> saveSearchAddress(List<AddressModel> addresses) async {
    final String encodedData = jsonEncode(
      addresses.map((address) => address.toJson()).toList(),
    );
    await sharedPreferences.setString(AppConstants.taxiSearchAddressHistory, encodedData);
  }

  @override
  Future<List<AddressModel>> getSearchAddresses() async {
    final String? encodedData = sharedPreferences.getString(AppConstants.taxiSearchAddressHistory);

    if (encodedData == null) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(encodedData);
    return decodedData.map((json) => AddressModel.fromJson(json)).toList();
  }

}