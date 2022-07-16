import 'package:get/get_connect/http/src/response/response.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/util/app_constants.dart';

class ChatRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  ChatRepo({@required this.apiClient, @required this.sharedPreferences});


  Future<Response> getDeliveryManMessage(int orderId,int offset) async {
    return await apiClient.getData('${AppConstants.GET_DELIVERYMAN_MESSAGE_URI}?offset=$offset&limit=100&order_id=$orderId');
  }

  Future<Response> getAdminMessage(int offset) async {
    return await apiClient.getData('${AppConstants.GET_ADMIN_MESSAGE_URL}?offset=$offset&limit=100');
  }


  Future<Response> sendMessageToDeliveryMan(String message, List<XFile> file, int orderId) async {
    List<MultipartBody> _body;
    for(int i=0; i<file.length;i++){
      if(file != null) {
        _body.add(MultipartBody('image[]', file[i]));
      }
    }
    return await apiClient.postMultipartData(AppConstants.SEND_MESSAGE_TO_DELIVERY_MAN_URL, {'message': message, 'order_id': orderId.toString()}, _body);
  }

  Future<Response> sendMessageToAdmin(String message, List<XFile> file) async {
    List<MultipartBody> _body;
    for(int i=0; i<file.length;i++){
      if(file != null) {
        _body.add(MultipartBody('image[]', file[i]));
      }
    }
    return await apiClient.postMultipartData(AppConstants.SEND_MESSAGE_TO_ADMIN_URL, {'message': message}, _body);
  }

}