import 'package:sixam_mart/data/model/body/review_body.dart';

abstract class ReviewServiceInterface {
  Future<dynamic> getStoreReviewList(String? storeID);
  Future<dynamic> getReviewedItemList(String type);
  Future<dynamic> submitReview(ReviewBody reviewBody);
  Future<dynamic> submitDeliveryManReview(ReviewBody reviewBody);
}