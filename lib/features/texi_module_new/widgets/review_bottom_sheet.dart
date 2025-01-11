import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_button.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/common/widgets/custom_text_field.dart';
import 'package:sixam_mart/features/texi_module_new/common/models/trip_details_model.dart';
import 'package:sixam_mart/features/texi_module_new/taxi_order/controllers/taxi_order_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ReviewBottomSheet extends StatefulWidget {
  final List<VehicleIdentity> vehicleList;
  const ReviewBottomSheet({super.key, required this.vehicleList});

  @override
  State<ReviewBottomSheet> createState() => _ReviewBottomSheetState();
}

class _ReviewBottomSheetState extends State<ReviewBottomSheet> {
  PageController pageController = PageController(initialPage: 0);
  List<int> ratingList = [];
  List<bool> enableList = [];
  List<TextEditingController> commentList = [];
  int _currentCarouselIndex = 0;

  @override
  void initState() {
    super.initState();

    for (int i=0; i<widget.vehicleList.length; i++) {
      if(widget.vehicleList[i].rating != null) {
        ratingList.add(widget.vehicleList[i].rating!);
        enableList.add(false);
      } else {
        ratingList.add(0);
        enableList.add(true);
      }
      if(widget.vehicleList[i].comment != null) {
        commentList.add(TextEditingController(text: widget.vehicleList[i].comment));
      } else {
        commentList.add(TextEditingController());
      }
    }
    // print('====init: ${ratingList} // $commentList');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8, minHeight: 100),
      child: Column(children: [

        Container(
          width: 33, height: 5,
          margin: const EdgeInsets.only(top: Dimensions.paddingSizeSmall),
          decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(23.0)),
        ),

        Container(alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Icon(Icons.close, size: 24, color: Colors.grey[300]),
          ),
        ),

        Expanded(child: SingleChildScrollView(
          child: Column(children: [

            Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                        // Title
              Text('how_was_your_trip'.tr, style: robotoMedium),

              Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 42),
                child: Text('give_us_your_valuable_review'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).textTheme.bodyLarge!.color!.withValues(alpha: 0.5))),
              ),

              SizedBox(
                height: 360,
                child: PageView.builder(
                  itemCount: widget.vehicleList.length, // Number of pages
                  controller: pageController,
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (int pageIndex) {
                    setState(() {
                      _currentCarouselIndex = pageIndex;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Theme.of(context).disabledColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                      ),
                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                      margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                      child: Column(children: [

                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          child: CustomImage(
                            height: 100, width: 200, fit: BoxFit.cover,
                            image: widget.vehicleList[index].vehicleThumbnail ??'',
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        Text(
                          widget.vehicleList[index].vehicleName??'',
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault),
                        ),

                        Text('${'license_no'.tr}: ${widget.vehicleList[index].licensePlateNumber}', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).textTheme.bodyLarge!.color!.withValues(alpha: 0.5))),


                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        SizedBox(
                          height: 30,
                          child: ListView.builder(
                            itemCount: 5,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, i) {
                              return InkWell(
                                child: Icon(
                                  ratingList[index] < (i + 1) ? Icons.star_border : Icons.star,
                                  size: 25,
                                  color: ratingList[index] < (i + 1) ? Theme.of(context).disabledColor
                                      : Theme.of(context).primaryColor,
                                ),
                                onTap: () {
                                  if(enableList[index]) {
                                    setState(() {
                                      ratingList[index] = i + 1;
                                    });
                                  }
                                },
                              );
                            },
                          ),
                        ),

                        Text(
                          ratingList[index] == 1 ? 'bad'.tr :
                          ratingList[index] == 2 ? 'average'.tr :
                          ratingList[index] == 3 ? 'good'.tr :
                          ratingList[index] == 4 ? 'best'.tr :
                          ratingList[index] == 5 ? 'excellent'.tr
                              : '',
                          style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          child: CustomTextField(
                            maxLines: 3,
                            capitalization: TextCapitalization.sentences,
                            controller: commentList[index],
                            isEnabled: enableList[index],
                            labelText: '${'review'.tr}...',
                          ),
                        ),

                      ]),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
                child: Center(
                  child: AnimatedSmoothIndicator(
                    activeIndex: _currentCarouselIndex,
                    count: widget.vehicleList.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 6, dotWidth: 6, activeDotColor: Theme.of(context).primaryColor,
                      dotColor: Theme.of(context).disabledColor, spacing: 5,
                    ),
                  ),
                ),
              ),

            ])
          ]),
        )),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical: Dimensions.paddingSizeSmall),
            child: Column(children: [

              GetBuilder<TaxiOrderController>(
                builder: (taxiOrderController) {
                  return CustomButton(
                    buttonText: enableList.isNotEmpty && enableList[_currentCarouselIndex] ? _currentCarouselIndex < widget.vehicleList.length-1 ? 'submit_and_next'.tr : 'submit'.tr : 'skip'.tr,
                    isLoading: taxiOrderController.isLoading,
                    onPressed: (){
                      print('===trip id: ${widget.vehicleList[_currentCarouselIndex].tripId}, vehicle_identity id: ${widget.vehicleList[_currentCarouselIndex].vehicleIdentityId} , ratting: ${ratingList[_currentCarouselIndex]}, comment: ${commentList[_currentCarouselIndex].text}');
                      int rating = ratingList[_currentCarouselIndex];
                      String comment = commentList[_currentCarouselIndex].text;
                      if(rating == 0) {
                        showCustomSnackBar('please_select_your_rating'.tr, getXSnackBar: true);
                      } else if(comment.isEmpty) {
                        showCustomSnackBar('please_write_your_comment'.tr, getXSnackBar: true);
                      } else {
                        submitOrSkip(taxiOrderController, rating, comment);
                      }
                    },
                  );
                }
              ),

              TextButton(
                  onPressed: (){
                    if(_currentCarouselIndex < widget.vehicleList.length-1) {
                      pageController.jumpToPage(_currentCarouselIndex + 1);
                    } else {
                      Get.back();
                    }
                  },
                  child: Text(
                    _currentCarouselIndex < widget.vehicleList.length-1 ? 'skip_for_now'.tr : 'cancel'.tr,
                    style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeSmall),
                  ),
              ),
            ]),
          ),
        ),

        //Buttons
        // Padding(padding: const EdgeInsets.all(16),
        //   child: Column(children: [
        //
        //     TaxiCommonButton(label: 'Submit & Next', color: Theme.of(context).primaryColor, onPressed: () {}),
        //
        //     TextButton(
        //         onPressed: (){},
        //         child: Text('Skip for Now', style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: 14))
        //     ),
        //
        //     TaxiCommonButton(label: 'Submit', color: Theme.of(context).primaryColor, onPressed: () { }),
        //
        //     TextButton(
        //         onPressed: (){},
        //         child: Text('Cancel', style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: 14))
        //     ),
        //
        //   ]),
        // ),
      ]),
    );
  }

  void submitOrSkip(TaxiOrderController taxiOrderController, int rating, String comment) {
    if(enableList[_currentCarouselIndex]){
      taxiOrderController.addVehicleReview(
        tripId: widget.vehicleList[_currentCarouselIndex].tripId!,
        vehicleId: widget.vehicleList[_currentCarouselIndex].vehicleId!,
        vehicleIdentityId: widget.vehicleList[_currentCarouselIndex].vehicleIdentityId!,
        rating: rating, comment: comment,
      ).then((success) {
        if(success) {
          taxiOrderController.getTripDetails(widget.vehicleList[_currentCarouselIndex].tripId!);
          enableList[_currentCarouselIndex] = false;
          if(_currentCarouselIndex < widget.vehicleList.length-1) {
            pageController.jumpToPage(_currentCarouselIndex + 1);
          } else {
            Get.back();
          }
        }
      });
    } else {
      if(_currentCarouselIndex < widget.vehicleList.length-1) {
        pageController.jumpToPage(_currentCarouselIndex + 1);
      } else {
        Get.back();
      }
    }
  }
}
