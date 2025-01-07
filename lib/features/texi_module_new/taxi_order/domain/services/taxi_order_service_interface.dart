import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_model.dart';

abstract class TaxiOrderServiceInterface {
  Future<TripModel?> getTripList({required int offset, required String type});
  Future<TripDetailsModel?> getTripDetails({required int id});
  Future<bool> cancelTrip({required int id});
}