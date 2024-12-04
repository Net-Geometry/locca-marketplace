import 'package:get/get.dart';

class ButtonChangeController extends GetxController {
  bool isButtonClicked = false; // Variable to track button state

  void toggleButtonState() {
    isButtonClicked = !isButtonClicked;
    update(); // Triggers a rebuild of the widgets that use GetBuilder
  }
}