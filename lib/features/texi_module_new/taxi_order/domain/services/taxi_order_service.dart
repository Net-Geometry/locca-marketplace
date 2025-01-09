import 'package:get/get_connect/http/src/response/response.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/domain/repository/taxi_order_repository_interface.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/domain/services/taxi_order_service_interface.dart';

class TaxiOrderService implements TaxiOrderServiceInterface {
  final TaxiOrderRepositoryInterface taxiOrderRepositoryInterface;

  TaxiOrderService({required this.taxiOrderRepositoryInterface});

  @override
  Future<TripModel?> getTripList({required int offset, required String type}) async {
    return await taxiOrderRepositoryInterface.getTripList(offset: offset, type: type);
  }

  @override
  Future<TripDetailsModel?> getTripDetails({required int id}) async {
    return await taxiOrderRepositoryInterface.getTripDetails(id: id);
  }

  @override
  Future<bool> cancelTrip({required int id}) async {
    return await taxiOrderRepositoryInterface.delete(id);
  }

  @override
  Future<Response> makeTripPayment({required int id, required String paymentMethod, String? paymentGateWayName}) async {
    return await taxiOrderRepositoryInterface.makeTripPayment(id: id, paymentMethod: paymentMethod, paymentGateWayName: paymentGateWayName);
  }

}