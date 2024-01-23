import 'package:sixam_mart/features/flash_sale/domain/repositories/flash_sale_repo_interface.dart';
import 'package:sixam_mart/features/flash_sale/domain/services/flash_sale_service_interface.dart';

class FlashSaleService implements FlashSaleServiceInterface{
  final FlashSaleRepoInterface flashSaleRepoInterface;
  FlashSaleService({required this.flashSaleRepoInterface});

}