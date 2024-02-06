import 'package:sixam_mart/data/model/body/review_body.dart';
import 'package:sixam_mart/data/model/response/review_model.dart';
import 'package:sixam_mart/interfaces/repository_interface.dart';

abstract class ReviewRepositoryInterface extends RepositoryInterface {
  @override
  Future<List<ReviewModel>?> getList({int? offset, String? storeID});
  Future<dynamic> submitReview(ReviewBody reviewBody);
  Future<dynamic> submitDeliveryManReview(ReviewBody reviewBody);
}