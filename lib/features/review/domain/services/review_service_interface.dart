import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/data/model/body/review_body.dart';
import 'package:sixam_mart/data/model/response/review_model.dart';

abstract class ReviewServiceInterface {
  Future<List<ReviewModel>?> getStoreReviewList(String? storeID);
  Future<ResponseModel> submitReview(ReviewBody reviewBody);
  Future<ResponseModel> submitDeliveryManReview(ReviewBody reviewBody);
}