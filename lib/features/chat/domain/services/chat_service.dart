import 'package:get/get.dart';
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/chat/domain/repositories/chat_repository_interface.dart';
import 'package:sixam_mart/features/chat/domain/services/chat_service_interface.dart';

class ChatService implements ChatServiceInterface {
  final ChatRepositoryInterface chatRepositoryInterface;
  ChatService({required this.chatRepositoryInterface});

  @override
  Future<Response> getConversationList(int offset, String type) async {
    return await chatRepositoryInterface.getConversationList(offset, type);
  }

  @override
  Future<Response> searchConversationList(String name) async {
    return await chatRepositoryInterface.searchConversationList(name);
  }

  @override
  Future<Response> getMessages(int offset, int? userID, String userType, int? conversationID) async {
    return await chatRepositoryInterface.getMessages(offset, userID, userType, conversationID);
  }

  @override
  Future<Response> sendMessage(String message, List<MultipartBody> images, int? userID, String userType, int? conversationID) async {
    return await chatRepositoryInterface.sendMessage(message, images, userID, userType, conversationID);
  }

}