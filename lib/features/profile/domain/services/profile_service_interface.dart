import 'package:image_picker/image_picker.dart';
import 'package:sixam_mart/data/model/response/userinfo_model.dart';

abstract class ProfileServiceInterface {
  Future<dynamic> getUserInfo();
  Future<dynamic> updateProfile(UserInfoModel userInfoModel, XFile? data, String token);
  Future<dynamic> changePassword(UserInfoModel userInfoModel);
  Future<dynamic> deleteUser();
}