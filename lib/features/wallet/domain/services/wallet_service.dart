import 'package:get/get.dart';
import 'package:sixam_mart/features/wallet/domain/repositories/wallet_repository_interface.dart';
import 'package:sixam_mart/features/wallet/domain/services/wallet_service_interface.dart';

class WalletService implements WalletServiceInterface {
  final WalletRepositoryInterface walletRepositoryInterface;
  WalletService({required this.walletRepositoryInterface});

  @override
  Future<Response> getWalletTransactionList(String offset, String sortingType) async {
    return await walletRepositoryInterface.getWalletTransactionList(offset, sortingType);
  }

  @override
  Future<Response> getLoyaltyTransactionList(String offset) async {
    return await walletRepositoryInterface.getLoyaltyTransactionList(offset);
  }

  @override
  Future<Response> pointToWallet({int? point}) async {
    return await walletRepositoryInterface.pointToWallet(point: point);
  }

  @override
  Future<Response> addFundToWallet(double amount, String paymentMethod) async {
    return await walletRepositoryInterface.addFundToWallet(amount, paymentMethod);
  }

  @override
  Future<Response> getWalletBonusList() async {
    return await walletRepositoryInterface.getWalletBonusList();
  }

  @override
  Future<void> setWalletAccessToken(String token) {
    return walletRepositoryInterface.setWalletAccessToken(token);
  }

  @override
  String getWalletAccessToken() {
    return walletRepositoryInterface.getWalletAccessToken();
  }

}