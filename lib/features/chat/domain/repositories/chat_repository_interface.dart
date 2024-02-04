import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class ChatRepositoryInterface extends RepositoryInterface {
  Future<dynamic> getConversationList(int offset, String type);
  Future<dynamic> searchConversationList(String name);
  Future<dynamic> getMessages(int offset, int? userID, String userType, int? conversationID);
  Future<dynamic> sendMessage(String message, List<MultipartBody> images, int? userID, String userType, int? conversationID);
}