import 'package:get/get.dart';
import 'package:sixam_mart/features/wallet/domain/services/wallet_service_interface.dart';

class WalletController extends GetxController implements GetxService {
  final WalletServiceInterface walletServiceInterface;

  WalletController({required this.walletServiceInterface});

}