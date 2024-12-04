import 'package:get/get.dart';

class DestinationVisibilityController extends GetxController {
  bool _showRecentAddresses = false;
  bool get showRecentAddresses => _showRecentAddresses;

  bool _showPopularDestination = false;
  bool get showPopularDestination => _showPopularDestination;

  void toggleRecentAddresses() {
    _showRecentAddresses = true;
    update();
  }
  void togglePopularDestination() {
    _showPopularDestination = true;
    update();
  }
}
