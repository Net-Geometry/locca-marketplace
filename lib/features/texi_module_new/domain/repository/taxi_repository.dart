import 'package:get/get_connect/http/src/response/response.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/api/api_client.dart';

class TaxiRepository {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;

  TaxiRepository({required this.apiClient, required this.sharedPreferences});

  Future<Response> getPlaceDetails(String? placeID) async {
    return await apiClient.getData('${AppConstants.placeDetailsUri}?placeid=$placeID');
  }
}