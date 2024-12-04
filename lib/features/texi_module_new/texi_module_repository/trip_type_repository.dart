import 'package:sixam_mart/features/texi_module_new/domain/models/trip_type_model.dart';

class TripTypeRepository {
  static final List<TripTypeModel> tripType = [
    TripTypeModel(type: 'Hourly', amount: '345.00'),
    TripTypeModel(type: 'Distance Wise', amount: '45.00'),
  ];

  List<TripTypeModel> getTripType() {
    return tripType;
  }
}
