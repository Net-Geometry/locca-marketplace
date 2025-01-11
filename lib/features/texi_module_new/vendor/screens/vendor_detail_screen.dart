import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/common/widgets/paginated_list_view.dart';
import 'package:sixam_mart/common/widgets/rating_bar.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/taxi_add_favourite_view.dart';
import 'package:sixam_mart/features/texi_module_new/texi_module_repository/vehicle_repository.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/controllers/taxi_vendor_controller.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/taxi_vendor_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/domain/models/vendor_vehicles_model.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/screens/review_details_screen.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/widgets/search_and_filter_widget.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/widgets/taxi_rating_bar.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/widgets/vendor_vehicle_card.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/vehicle_filter_widget.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

class VendorDetailScreen extends StatefulWidget {
  final int? vendorId;
  // final int? vehicleId;
  // final String? searchName;
  const VendorDetailScreen({super.key, required this.vendorId/*, this.vehicleId, this.searchName*/});

  @override
  State<VendorDetailScreen> createState() => _VendorDetailScreenState();
}

class _VendorDetailScreenState extends State<VendorDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  String searchName = '';

  @override
  void initState() {
    super.initState();

    Get.find<TaxiVendorController>().setCategoryId(null, canUpdate: false);
    Get.find<TaxiVendorController>().getTaxiVendorDetails(widget.vendorId!);
    Get.find<TaxiVendorController>().getVendorVehicleList(offset: 1, vendorId: widget.vendorId!, searchName: '', canUpdate: false);
    Get.find<TaxiVendorController>().getVendorVehicleCategoryList();
    Get.find<TaxiVendorController>().initFilterSetup();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomAppBar(title: 'vendor_details'.tr),
      body: GetBuilder <TaxiVendorController>(builder: (vendorController){
        TaxiVendorModel? vendor = vendorController.taxiVendor;
        // VendorVehiclesModel? vehicles = vendorController.taxiVendorVehicleList;

        if (vendor == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return CustomScrollView(
            slivers: [

              SliverToBoxAdapter(
                child: Container(
                  color: Theme.of(context).cardColor,
                  child: Column(children: [
                    SizedBox(height: 180, child: CustomImage(image: vendor.coverPhotoFullUrl ?? '', width: double.infinity, fit: BoxFit.cover)),

                    Container(
                      height: 95, padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                        Row(children: [

                          SizedBox(height: 70, width: 70,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: CustomImage(image: vendor.logoFullUrl ?? '', fit: BoxFit.cover,),
                            ),
                          ),
                          const SizedBox(width: 15),

                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                            Padding(padding: const EdgeInsets.only(top:20),
                              child: Text(vendor.name ?? '', style: robotoBold.copyWith(fontSize: 15, color: Colors.grey.shade700)),
                            ),

                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 7),
                              child: Text(vendor.address ?? '', maxLines: 2, style: robotoRegular.copyWith(fontSize: 13, color: Colors.grey.shade700)),
                            ),
                          ])
                        ]),

                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                            color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                          ),
                          padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                          child: TaxiAddFavouriteView(
                            favIconSize: 20,
                            right: 8, top: 8,
                            providerId: vendor.id,
                          ),
                        ),

                      ]),
                    ),

                    Container(height: 1, width: double.infinity, color: Colors.grey.shade200, padding: const EdgeInsets.symmetric(horizontal: 20)),

                    //Rating
                    Padding(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(children: [

                            Text('${vendor.avgRating}', style: robotoBold.copyWith(fontSize: 35, color: Theme.of(context).primaryColor)),
                            const SizedBox(width: 5),

                            RichText(text: TextSpan(children: <TextSpan>[

                              TextSpan(text: '${'based_on'.tr}\n', style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade600)),

                              TextSpan(text: '${vendor.ratingCount} ', style: robotoMedium.copyWith(fontSize: 14, color: Colors.grey.shade700)),

                              TextSpan(text: 'ratings'.tr, style: robotoRegular.copyWith(fontSize: 14, color: Colors.grey.shade600))
                            ]))
                          ]),

                          TaxiRatingBar(rating: vendor.avgRating?.toDouble(), ratingCount: vendor.ratingCount),
                        ]),

                        CustomInkWell(
                          onTap: () {
                            Get.to(()=> ReviewDetailsScreen(providerID: vendor.id, providerName: vendor.name,));
                          },
                          radius: 5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade300, width: 1)),
                            child: Text('view'.tr, style: robotoMedium.copyWith(fontSize: 14)),
                          ),
                        )
                      ])
                    ),

                    //promotion
                    Container(padding: const EdgeInsets.all(15),
                      margin: const EdgeInsets.only(bottom: 20, right: 20, left: 20),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: const Color(0xFFFFFFC5)),
                      child: Row(children: [

                        Image.asset(Images.announcement, height: 20, width: 20),
                        const SizedBox(width: 10),

                        Expanded(child: Text('From 1st to 31st December 20% Discount on Hourly trips.', style: robotoRegular.copyWith(fontSize: 12), softWrap: true))

                      ]),
                    ),
                  ]),
                ),
              ),

              SliverPersistentHeader(
                pinned: true,
                delegate: SliverDelegate(
                  height: 100,
                  child: SearchAndFilterWidget(
                    taxiVendorController: vendorController,
                    vendorId: widget.vendorId,
                    searchName: searchName,
                    searchCallback: (name) async {
                    if(name != null) {
                      searchName = name;
                      await vendorController.getVendorVehicleList(offset: 1, vendorId: widget.vendorId!, searchName: name, canUpdate: false);
                    }
                    },
                  ),
                ),
              ),

              SliverToBoxAdapter(
                  child: vendorController.taxiVendorVehicleList != null ? vendorController.taxiVendorVehicleList!.vehicles!.isNotEmpty ? PaginatedListView(
                    scrollController: _scrollController,
                    onPaginate: (int? offset) async => vendorController.getVendorVehicleList(offset: offset!, vendorId: widget.vendorId!),
                    totalSize: vendorController.taxiVendorVehicleList?.totalSize,
                    offset: vendorController.taxiVendorVehicleList?.offset,
                    itemView:  ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: vendorController.taxiVendorVehicleList!.vehicles!.length,
                      padding: const EdgeInsets.only(bottom: 50),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return VendorVehicleCard(vehicle: vendorController.taxiVendorVehicleList!.vehicles![index]);
                      },
                    ),
                  ) : Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraLarge),
                      child: Text('no_vehicle_available'.tr),
                    ),
                  ) : const Center(child: Padding(
                    padding: EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraLarge),
                    child: CircularProgressIndicator(),
                  )),
              ),
            ]);
      })
    );

    // return Scaffold(
    //   appBar: CustomAppBar(title: 'vendor_details'.tr),
    //
    //   body: SingleChildScrollView(child: Column(children: [
    //
    //     //Feature Image
    //     SizedBox(height: 180, child: Image.asset(Images.carToyota, width: double.infinity, fit: BoxFit.cover)),
    //
    //     Column(children: [
    //
    //       //Store Heading
    //       Container(height: 85, padding: const EdgeInsets.symmetric(horizontal: 20),
    //         child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    //
    //           Row(children: [
    //
    //             Container(height: 55,
    //               decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), border: Border.all(color: Colors.grey.shade200, width: 1)),
    //               child: ClipRRect(borderRadius: BorderRadius.circular(50), child: Image.asset(Images.bmwLogo)),
    //             ),
    //             const SizedBox(width: 10),
    //
    //             Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    //
    //               Padding(padding: const EdgeInsets.only(top:20),
    //                 child: Text('ABC rent a car', style: robotoBold.copyWith(fontSize: 12, color: Colors.grey.shade700)),
    //               ),
    //
    //               Padding(padding: const EdgeInsets.symmetric(vertical: 7),
    //                 child: Text('Mirpur, Dhaka', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade700)),
    //               )
    //             ])
    //           ]),
    //
    //           Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
    //             decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: Colors.green.shade50,),
    //             child: Icon(Icons.favorite, color: Theme.of(context).primaryColor, size: 20),
    //           )
    //         ])
    //       ),
    //
    //       Container(height: 1, width: double.infinity, color: Colors.grey.shade200, padding: const EdgeInsets.symmetric(horizontal: 20)),
    //
    //       //Rating
    //       Padding(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
    //         child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    //           Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    //             Row(children: [
    //
    //               Text('4.5', style: robotoBold.copyWith(fontSize: 30, color: Theme.of(context).primaryColor)),
    //               const SizedBox(width: 5),
    //
    //               RichText(text: TextSpan(children: <TextSpan>[
    //
    //                 TextSpan(text: 'Based on\n', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade600)),
    //
    //                 TextSpan(text: '200', style: robotoMedium.copyWith(fontSize: 12, color: Colors.grey.shade700)),
    //
    //                 TextSpan(text: ' Based on', style: robotoRegular.copyWith(fontSize: 12, color: Colors.grey.shade600))
    //               ]))
    //             ]),
    //
    //             Row(mainAxisAlignment: MainAxisAlignment.center,
    //               children: List.generate(5, (index) => Row(children: [
    //                   const Icon(Icons.star, color: Colors.grey, size: 16),
    //                   if (index < 4) const SizedBox(width: 5),
    //               ])),
    //             )
    //
    //           ]),
    //
    //           InkWell(
    //             onTap: (){
    //               Get.toNamed('/review-details-screen');
    //             },
    //             child: Container(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    //               decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade300, width: 1)),
    //               child: Text('View', style: robotoMedium.copyWith(fontSize: 13)),
    //             ),
    //           )
    //         ])
    //       ),
    //
    //       //promotion
    //       Container(padding: const EdgeInsets.all(15),
    //         margin: const EdgeInsets.only(bottom: 20, right: 20, left: 20),
    //         decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: const Color(0xFFFFFFC5)),
    //         child: Row(children: [
    //
    //           Image.asset(Images.announcement, height: 20, width: 20),
    //           const SizedBox(width: 10),
    //
    //           Expanded(child: Text('From 1st to 31st December 20% Discount on Hourly trips.', style: robotoRegular.copyWith(fontSize: 12), softWrap: true))
    //
    //         ]),
    //       ),
    //
    //       //Vehicle List
    //       Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
    //         child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    //
    //           Text('Vehicle List', style: robotoBold.copyWith(fontSize: 14)),
    //
    //           Row(children: [
    //             Container(height: 30, width: 30,
    //               decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade300, width: 1)),
    //               child: GestureDetector(
    //                 onTap: () {Get.toNamed('/search-vehicle');},
    //                 child: const Icon(Icons.search, size: 18, color: Colors.grey,),
    //               ),
    //             ),
    //             const SizedBox(width: 12),
    //
    //             Container(height: 30, width: 30,
    //               decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Theme.of(context).primaryColor, width: 1)),
    //               child: GestureDetector(
    //                 onTap: () {
    //                   showModalBottomSheet(
    //                     isScrollControlled: true,
    //                     context: context,
    //                     shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))),
    //                     builder: (BuildContext context) => const VehicleFilterWidget(searchCarName: '',),
    //                   );},
    //                 child: Icon(Icons.filter_list_outlined, size: 18, color: Theme.of(context).primaryColor),
    //               ),
    //             )
    //           ])
    //         ]),
    //       ),
    //       const SizedBox(height: 12),
    //
    //       //filter bar
    //       Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
    //         child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    //
    //           Container(padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
    //             decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Theme.of(context).primaryColor, width: 1)),
    //             child: Text('All Vehicle', style: robotoMedium.copyWith(fontSize: 12, color: Theme.of(context).primaryColor)),
    //           ),
    //           const SizedBox(width: 10),
    //
    //           Expanded(
    //             child: SizedBox(height: 34,
    //               child: ListView.builder(
    //                 scrollDirection: Axis.horizontal,
    //                 itemCount: vehicleType.length,
    //                 itemBuilder: (context, index) {
    //                   return Row(children: [
    //                     Stack(children: [
    //                       Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
    //                           child: Text(vehicleType[index], style: robotoRegular.copyWith(fontSize: 12,))
    //                       ),
    //                     ]),
    //                     const SizedBox(width: 3)],
    //                   );
    //                 },
    //               ),
    //             ),
    //           ),
    //         ]),
    //       ),
    //
    //
    //         //Vehicle Cards
    //         Container(margin: const EdgeInsets.only(top: 15),
    //           decoration: BoxDecoration(color: Colors.white, boxShadow: [
    //             BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, spreadRadius: 2, offset: const Offset(0, 10))
    //           ]),
    //           child: ListView.builder(
    //             scrollDirection: Axis.vertical,
    //             itemCount: TopRatedCarRepository.topCar.length,
    //             padding: const EdgeInsets.only(bottom: 16),
    //             shrinkWrap: true,
    //             physics: const NeverScrollableScrollPhysics(),
    //             itemBuilder: (context, index) {
    //               return VendorVehicleCard(topRatedCarsModel: topCars[index], vehicleListModel: vehicleList[index]);
    //               },
    //           ),
    //         )
    //     ])
    //   ])),
    // );
  }
}

class SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;
  double height;

  SliverDelegate({required this.child, this.height = 50});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != height || oldDelegate.minExtent != height || child != oldDelegate.child;
  }
}
