import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class WalletRepositoryInterface extends RepositoryInterface{
  Future<dynamic> getWalletTransactionList(String offset, String sortingType);
  Future<dynamic> getLoyaltyTransactionList(String offset);
  Future<dynamic> pointToWallet({int? point});
  Future<dynamic> addFundToWallet(double amount, String paymentMethod);
  Future<dynamic> getWalletBonusList();
  Future<void> setWalletAccessToken(String token);
  String getWalletAccessToken();
}