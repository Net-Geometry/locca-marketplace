import 'package:sixam_mart/data/api/api_client.dart';
import 'package:sixam_mart/features/flash_sale/domain/repositories/flash_sale_repo_interface.dart';

class FlashSaleRepo implements FlashSaleRepoInterface {
  final ApiClient apiClient;

  FlashSaleRepo({required this.apiClient});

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
