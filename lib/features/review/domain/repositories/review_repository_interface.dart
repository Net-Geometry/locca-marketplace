import 'package:sixam_mart/data/model/body/review_body.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class ReviewRepositoryInterface extends RepositoryInterface {
  Future<dynamic> getStoreReviewList(String? storeID);
  Future<dynamic> getReviewedItemList(String type);
  Future<dynamic> submitReview(ReviewBody reviewBody);
  Future<dynamic> submitDeliveryManReview(ReviewBody reviewBody);
}