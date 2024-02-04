import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class ReviewRepositoryInterface extends RepositoryInterface {
  Future<dynamic> getStoreReviewList(String? storeID);
}