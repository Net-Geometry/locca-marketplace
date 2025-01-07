import 'package:get/get.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/domain/services/taxi_order_service_interface.dart';

class TaxiOrderController extends GetxController implements GetxService {
  final TaxiOrderServiceInterface taxiOrderServiceInterface;

  TaxiOrderController({required this.taxiOrderServiceInterface});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  TripModel? _tripModel;
  TripModel? get tripModel => _tripModel;

  TripModel? _tripHistoryModel;
  TripModel? get tripHistoryModel => _tripHistoryModel;

  TripDetailsModel? _tripDetailsModel;
  TripDetailsModel? get tripDetailsModel => _tripDetailsModel;

  Future<void> getTripList(int offset, {bool isUpdate = false, bool isRunning = true}) async {
    if(offset == 1) {
      if(isRunning) {
        _tripModel = null;
      } else {
        _tripHistoryModel = null;
      }
      if(isUpdate) {
        update();
      }
    }
    TripModel? tripModel = await taxiOrderServiceInterface.getTripList(offset: offset, type: isRunning ? 'running' : 'completed');
    if (tripModel != null) {
      if (offset == 1) {
        if(isRunning) {
          _tripModel = tripModel;
        } else {
          _tripHistoryModel = tripModel;
        }
      }else {
        if(isRunning) {
          _tripModel!.totalSize = tripModel.totalSize;
          _tripModel!.offset = tripModel.offset;
          _tripModel!.trips!.addAll(tripModel.trips!);
        } else {
          _tripHistoryModel!.totalSize = tripModel.totalSize;
          _tripHistoryModel!.offset = tripModel.offset;
          _tripHistoryModel!.trips!.addAll(tripModel.trips!);
        }
      }
      update();
    }
  }

  Future<void> getTripDetails(int id, {bool willUpdate = true}) async {
    _tripDetailsModel = null;
    if(willUpdate) {
      update();
    }
    _tripDetailsModel = await taxiOrderServiceInterface.getTripDetails(id: id);

    update();
  }

  Future<bool> cancelTrip({required int id}) async {
    _isLoading = true;
    update();
    bool success = await taxiOrderServiceInterface.cancelTrip(id: id);
    _isLoading = false;
    update();
    return success;
  }

}