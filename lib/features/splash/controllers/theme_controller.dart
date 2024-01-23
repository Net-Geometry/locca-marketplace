import 'package:get/get.dart';
import 'package:sixam_mart/features/splash/domain/services/splash_service_interface.dart';

class ThemeController extends GetxController implements GetxService {
  final SplashServiceInterface splashServiceInterface;
  ThemeController({required this.splashServiceInterface});


}
