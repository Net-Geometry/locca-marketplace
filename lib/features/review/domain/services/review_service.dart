import 'package:get/get.dart';
import 'package:sixam_mart/data/model/body/review_body.dart';
import 'package:sixam_mart/features/review/domain/repositories/review_repository_interface.dart';
import 'package:sixam_mart/features/review/domain/services/review_service_interface.dart';

class ReviewService implements ReviewServiceInterface {
  final ReviewRepositoryInterface reviewRepositoryInterface;
  ReviewService({required this.reviewRepositoryInterface});

  @override
  Future<Response> getStoreReviewList(String? storeID) async {
    return await reviewRepositoryInterface.getStoreReviewList(storeID);
  }
  @override
  Future<Response> getReviewedItemList(String type) async {
    return await reviewRepositoryInterface.getReviewedItemList(type);
  }

  @override
  Future<Response> submitReview(ReviewBody reviewBody) async {
    return await reviewRepositoryInterface.submitReview(reviewBody);
  }

  @override
  Future<Response> submitDeliveryManReview(ReviewBody reviewBody) async {
    return await reviewRepositoryInterface.submitDeliveryManReview(reviewBody);
  }


}