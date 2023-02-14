import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/data/repository/car_selection_repo.dart';


/*receive car list based on hourly and km , also filter car and select car function will be placed here*/
class CarSelectionController extends GetxController implements GetxService {
  final CarSelectionRepo carSelectionRepo;
  CarSelectionController({@required this.carSelectionRepo});

  bool _isCarFilterActive = false;
  var _selectedPriceRange = RangeValues(0.2, 0.8);

  get isCarFilterActive => _isCarFilterActive;
  get selectedPriceRange => _selectedPriceRange;

  void carFilter(){
    _isCarFilterActive = !_isCarFilterActive;
    update();
  }

  void selectPriceRange(RangeValues newRange){
    _selectedPriceRange = newRange;
    update();
  }


}