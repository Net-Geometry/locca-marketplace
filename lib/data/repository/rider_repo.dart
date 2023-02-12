import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/data/api/api_client.dart';

class RiderRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;

  RiderRepo({@required this.apiClient, @required this.sharedPreferences});


}