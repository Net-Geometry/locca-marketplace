import 'package:sixam_mart/data/model/response/flash_sale_model.dart';
import 'package:sixam_mart/data/model/response/product_flash_sale.dart';

abstract class FlashSaleServiceInterface{
  Future<FlashSaleModel?> getFlashSale();
  Future<ProductFlashSale?> getFlashSaleWithId(int id, int offset);
}