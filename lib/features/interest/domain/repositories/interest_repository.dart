
import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/interest/domain/repositories/interest_repository_interface.dart';

class InterestRepository implements InterestRepositoryInterface{
  final ApiClient apiClient;
  InterestRepository({required this.apiClient});

  @override
  Future add(value) {
    throw UnimplementedError();
  }

  @override
  Future delete(int? id) {
    throw UnimplementedError();
  }

  @override
  Future get(String? id) {
    throw UnimplementedError();
  }

  @override
  Future getList({int? offset}) {
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body, int? id) {
    throw UnimplementedError();
  }

}