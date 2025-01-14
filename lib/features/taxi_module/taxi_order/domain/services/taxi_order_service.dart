
import 'package:sixam_mart/features/taxi_module/taxi_order/domain/repository/taxi_order_repository_interface.dart';
import 'package:sixam_mart/features/taxi_module/taxi_order/domain/services/taxi_order_service_interface.dart';

class TaxiOrderService implements TaxiOrderServiceInterface {
  final TaxiOrderRepositoryInterface taxiOrderRepositoryInterface;

  TaxiOrderService({required this.taxiOrderRepositoryInterface});


}