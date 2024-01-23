
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/auth/domain/reposotories/deliveryman_registration_repo_interface.dart';

class DeliverymanRegistrationRepo implements DeliverymanRegistrationRepoInterface{
  final ApiClient apiClient;
  DeliverymanRegistrationRepo({required this.apiClient});

  @override
  Future add(value) {
    // TODO: implement add
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future get(String? id) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    // TODO: implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    // TODO: implement update
    throw UnimplementedError();
  }


}