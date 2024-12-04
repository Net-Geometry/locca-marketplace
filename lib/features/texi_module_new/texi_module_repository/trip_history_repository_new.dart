import 'package:sixam_mart/features/texi_module_new/domain/models/trip_history_model_new.dart';

class TripHistoryRepositoryNew {
  static final List<TripHistoryModelNew> tripHistory = [
    TripHistoryModelNew(
      image: 'assets/image/car_toyota.jpeg',
      destination: '50 lake circus, kolabagan',
      dateTime: '16 Aug 2024, 07:25pm',
      amount: '\$ 350.00',
      duration: '3 hr',
    ),
    TripHistoryModelNew(
      image: 'assets/image/car_mahindra.jpg',
      destination: '50 lake circus, kolabagan',
      dateTime: '8 Aug 2024, 02:25pm',
      amount: '\$ 150.00',
      duration: '1 hr',
    ),
    TripHistoryModelNew(
      image: 'assets/image/car_toyota.jpeg',
      destination: '50 lake circus, kolabagan',
      dateTime: '6Aug 2024, 07:58pm',
      amount: '\$ 360.00',
      duration: '3 hr',
    ),
  ];

  List<TripHistoryModelNew> getTripHistoryModel(){
    return tripHistory;
  }
}
