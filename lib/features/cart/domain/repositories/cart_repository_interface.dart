import 'package:sixam_mart/features/cart/domain/models/cart_model.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class CartRepositoryInterface extends RepositoryInterface {
  Future<void> addSharedPrefCartList(List<CartModel> cartProductList);
}