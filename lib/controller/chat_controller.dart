import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sixam_mart/data/api/api_checker.dart';
import 'package:sixam_mart/data/model/response/chat_model.dart';
import 'package:sixam_mart/data/model/response/order_model.dart';
import 'package:sixam_mart/data/repository/chat_repo.dart';

class ChatController extends GetxController implements GetxService{
  final ChatRepo chatRepo;
  ChatController({@required this.chatRepo});

  List<bool> _showDate;
  List<XFile> _imageFiles;
  // XFile _imageFile;
  bool _isSendButtonActive = false;
  bool _isSeen = false;
  bool _isSend = true;
  bool _isMe = false;
  bool _isLoading= false;
  bool get isLoading => _isLoading;

  List<bool> get showDate => _showDate;
  List<XFile> get imageFiles => _imageFiles;
  // XFile get imageFile => _imageFile;
  bool get isSendButtonActive => _isSendButtonActive;
  bool get isSeen => _isSeen;
  bool get isSend => _isSend;
  bool get isMe => _isMe;
  List<Messages>  _deliveryManMessage = [];
  List<Messages>  _messageList = [];
  List<Messages> get messageList => _messageList;
  List<Messages> get deliveryManMessage => _deliveryManMessage;
  List<Messages>  _adminManMessage = [];
  List<Messages> get adminManMessages => _adminManMessage;
  List <XFile>_chatImage = [];
  List<XFile> get chatImage => _chatImage;

  Future<void> getDeliveryManMessages(int orderId) async {
    Response response = await chatRepo.getDeliveryManMessage(orderId,1);
    // _deliveryManMessages = [];
    if (response != null && response.body['messages'] != {} && response.statusCode == 200) {
      _messageList.addAll(ChatModel.fromJson(response.body).messages);
    } else {
      ApiChecker.checkApi(response);
    }
    update();
  }

  Future<void> getMessages(int offset, OrderModel orderModel, bool isFirst) async {
    Response _response;
    if(isFirst) {
      _messageList = [];
    }
    //
    if(orderModel == null) {
      _response = await chatRepo.getAdminMessage(1);
    }else {
      _response = await chatRepo.getDeliveryManMessage(orderModel.id, 1);
    }
    if (_response != null&& _response.body['messages'] != {} && _response.statusCode == 200) {
      _messageList = [];
      _messageList.addAll(ChatModel.fromJson(_response.body).messages);
    } else {
      ApiChecker.checkApi(_response);
    }
    update();
  }


  void pickImage(bool isRemove) async {
    if(isRemove) {
      _imageFiles = [];
      _chatImage = [];
    }else {
      _imageFiles = await ImagePicker().pickMultiImage(imageQuality: 40);
      if (_imageFiles != null) {
        _chatImage = imageFiles;
        _isSendButtonActive = true;
      }
    }
    update();
  }
  void removeImage(int index){
    chatImage.removeAt(index);
    update();
  }

  Future<Response> sendMessageToDeliveryMan(String message, List<XFile> file, int orderId) async {
    _isLoading = true;
    // notifyListeners();
    Response response = await chatRepo.sendMessageToDeliveryMan(message, file, orderId);
    if (response.statusCode == 200) {
      // _imageFiles = [];
      // _chatImage = [];
      file =[];
      getDeliveryManMessages(orderId);
      _isLoading = false;
    } else {
      print('===${response.statusCode}');
    }
    _imageFiles = [];
    _chatImage = [];
    _isSendButtonActive = false;
    update();
    _isLoading = false;
    return response;
  }

  Future<Response> sendMessage(String message, OrderModel order) async {
    Response _response;
    _isLoading = true;
    // notifyListeners();
    if(order == null) {
      _response = await chatRepo.sendMessageToAdmin(message, _chatImage);
    }else {
      _response = await chatRepo.sendMessageToDeliveryMan(message, _chatImage, order.id);
    }
    if (_response.statusCode == 200) {
      // _imageFiles = [];
      // _chatImage = [];
      getMessages(1, order, false);
      _isLoading = false;
    } else {
      // http.StreamedResponse r = _response;
      // http.Response _response = await http.Response.fromStream(await _response.send());
      // ApiChecker.checkApi(context, _response.stream.bytesToString());
    }
    _imageFiles = [];
    _chatImage = [];
    _isSendButtonActive = false;
    update();
    _isLoading = false;
    return _response;
  }

  void toggleSendButtonActivity() {
    _isSendButtonActive = !_isSendButtonActive;
    update();
  }

  void setImageList(List<XFile> images) {
    _imageFiles = [];
    _imageFiles = images;
    _isSendButtonActive = true;
    update();
  }

  void setIsMe(bool value) {
    _isMe = value;
  }

}