import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_cart_screen/domain/models/car_cart_model.dart';

abstract class TaxiCartServiceInterface{
  Future<CarCartModel?> addToCart(CarCart cart);
  Future<CarCartModel?> updateToCart(int cartId, int quantity);
  Future<CarCartModel?> removeFromCart(int cartId);
  Future<CarCartModel?> getCartList();
  int? getCartId(int cartIndex, List<Carts> cartList);
  Future<int> decideCarQuantity(bool isIncrement, List<Carts> cartList, int cartIndex, int? stock);
  int isExistInCart(List<Carts> cartList, int? vehicleID, int? cartIndex);
}