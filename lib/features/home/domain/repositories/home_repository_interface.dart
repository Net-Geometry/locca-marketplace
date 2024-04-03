import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class HomeRepositoryInterface<T> implements RepositoryInterface {
  Future<double> getCashBackAmount(double amount);
}