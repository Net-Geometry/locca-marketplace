import 'package:flutter/cupertino.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/vehicle_model.dart';
import '../../../util/images.dart';

class TopRatedCarRepository {
  static final List<VehicleModelRemove> topCar = [
    VehicleModelRemove(image: 'assets/image/car_toyota.jpeg',
      quantity: 1,
      carName: 'Toyota Urban Cruiser Hyryder',
      companyName: 'ABC rent a car',
      rating: 5.0,
      hasAC: 'AC',
      carType: 'zip',
      seats: 5,
      discountPercentage: 23,
    ),
    VehicleModelRemove(image: 'assets/image/car_mahindra.jpg',
      quantity: 2,
      carName: '2023 Mahindra XUV700 AX7 7Str Diesel',
      companyName: 'DEF rent a car',
      rating: 5.0,
      hasAC: 'NonAC',
      carType: 'Luxury',
      seats: 5,
      discountPercentage: 20,
    ),
    VehicleModelRemove(image: 'assets/image/car_audi.jpg',
      quantity: 1,
      carName: 'Audi Q7 – Luxury SUV',
      companyName: 'ABC rent a car',
      rating: 5.0,
      hasAC: 'SUV',
      carType: 'Limousine',
      seats: 5,
      discountPercentage: 23,
    ),
    VehicleModelRemove(image: 'assets/image/car_mustang.jpeg',
      quantity: 3,
      carName: 'Mustang Mach-E – Electric Innovation',
      companyName: 'ABC rent a car',
      rating: 5.0,
      hasAC: 'AC',
      carType: 'Sedan',
      seats: 5,
      discountPercentage: 23,
    ),
    VehicleModelRemove(image: 'assets/image/car_audi.jpg',
      quantity: 2,
      carName: 'Mercedes AMG GT – Ultimate Speed',
      companyName: 'ABC rent a car',
      rating: 5.0,
      hasAC: 'AC',
      carType: 'Limousine',
      seats: 5,
      discountPercentage: 23,
    ),

  ];

  List<VehicleModelRemove> getCarModel(){
    return topCar;
  }
}

class VehicleListRepository{
  static final List<VehicleListModel> vehicleList = [
    VehicleListModel(gear: 'Automatic', prev_price: 400.00, current_price: 345.00, carLogo: 'assets/image/toyota_logo.png'),
    VehicleListModel(gear: 'Automatic', prev_price: 200.00, current_price: 120.00, carLogo: 'assets/image/volkswagen_logo.png'),
    VehicleListModel(gear: 'Automatic', prev_price: 385.00, current_price: 321.00, carLogo: 'assets/image/nissan_logo.png'),
    VehicleListModel(gear: 'Automatic', prev_price: 385.00, current_price: 321.00, carLogo: 'assets/image/bmw_logo.png'),
    VehicleListModel(gear: 'Automatic', prev_price: 385.00, current_price: 321.00, carLogo: 'assets/image/hyundai_logo.png'),
    VehicleListModel(gear: 'Automatic', prev_price: 385.00, current_price: 321.00, carLogo: 'assets/image/toyota_logo.png'),
    VehicleListModel(gear: 'Automatic', prev_price: 385.00, current_price: 321.00, carLogo: 'assets/image/volkswagen_logo.png'),
  ];

  List<VehicleListModel> getVehicleList(){
    return vehicleList;
  }
}

class tripVehicleDialogRepository{
  static final List<TripVehicleDialogModel> cartVehicleList = [


    TripVehicleDialogModel(image: Images.carMahindra, currentPrice: 40.25, previousPrice: 45.75, iconLogo: Images.checked, carName: 'Toyota Urban Cruiser Hyryder', rentType: 'Hourly', distance: '15.25km',),
    TripVehicleDialogModel(image: Images.carToyota, currentPrice: 37.25, previousPrice: 40.00, iconLogo: Images.warning, carName: 'Toyota Urban Cruiser Hyryder', rentType: 'Hourly', distance: '11.63km',),
  ];

  List<TripVehicleDialogModel> getTripVehicleDialog(){
    return cartVehicleList;
  }
}

class VehicleDetailsRepository{
  static final List<VehicleDetailsModel> vehicle_list = [
    VehicleDetailsModel(image: Images.starOutline, featureName: '5.0'),
    VehicleDetailsModel(image: Images.suvCar, featureName: 'Suv'),
    VehicleDetailsModel(image: Images.seats, featureName: '5 seats'),
    VehicleDetailsModel(image: Images.airConditioner, featureName: 'AC'),
    VehicleDetailsModel(image: Images.automatic, featureName: 'Automatic'),
    VehicleDetailsModel(image: Images.petrol, featureName: 'Petrol'),
    VehicleDetailsModel(image: Images.abs, featureName: 'ABS'),
    VehicleDetailsModel(image: Images.litre, featureName: '1.2L'),
  ];

  List<VehicleDetailsModel> getVehicleDetailList(){
    return vehicle_list;
  }
}


