import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/flash_sale/domain/repositories/flash_sale_repo_interface.dart';

class FlashSaleRepo implements FlashSaleRepoInterface {
  final ApiClient apiClient;

  FlashSaleRepo({required this.apiClient});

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
