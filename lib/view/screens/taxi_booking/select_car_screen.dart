import 'package:expandable_bottom_sheet/expandable_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/car_selection_controller.dart';
import 'package:sixam_mart/controller/rider_controller.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/data/model/body/taxi_vehicles_filter_body.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/paginated_list_view.dart';
import 'package:sixam_mart/view/screens/taxi_booking/select_map_location/widgets/dotted_line.dart';
import 'widgets/car_filter_widget.dart';
import 'widgets/rider_car_list.dart';

class SelectCarScreen extends StatefulWidget {
  final TaxiVehicleFilterBody filterBody;
  const SelectCarScreen({Key key, @required this.filterBody}) : super(key: key);

  @override
  State<SelectCarScreen> createState() => _SelectCarScreenState();
}

class _SelectCarScreenState extends State<SelectCarScreen> {
  final ScrollController scrollController = ScrollController();


  @override
  void initState() {
    super.initState();

    Get.find<RiderController>().getVehiclesList(widget.filterBody, 1);

  }

  @override
  void dispose() {
    super.dispose();
    scrollController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:ResponsiveHelper.isDesktop(context) ? null : CustomAppBar(
        title: 'select_car'.tr,
      ),
      body: GetBuilder<CarSelectionController>(
        builder: (carSelectionController){
          print("isCarFilterActive");
          print(carSelectionController.isCarFilterActive);
          return ExpandableBottomSheet(
            background: Column(children: [
              Container(
                color: Theme.of(context).canvasColor,
                margin: EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('trip_info'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),),
                    SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),
                    ///pick up and destination address
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        boxShadow: [BoxShadow(color: Colors.grey[Get.find<ThemeController>().darkTheme ? 800 : 300], blurRadius: 5, spreadRadius: 1,)],
                        borderRadius: BorderRadius.all(Radius.circular(Dimensions.RADIUS_SMALL)),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Column(
                                      children: [
                                        Stack(
                                          alignment: AlignmentDirectional.center,
                                          children: [
                                            Container(
                                              height: 15,
                                              width: 15,
                                              decoration: BoxDecoration(
                                                border: Border.all(color: Theme.of(context).primaryColor),
                                                borderRadius: BorderRadius.all(Radius.circular(2)),
                                              ),
                                            ),
                                            Container(
                                              height: 4,
                                              width: 4,
                                              decoration: BoxDecoration(
                                                  color: Theme.of(context).primaryColor,
                                                  borderRadius: BorderRadius.all(Radius.circular(20))),
                                            ),
                                          ],
                                        ),
                                        DottedLine(
                                          lineLength: 12,
                                          direction: Axis.vertical,
                                          dashLength: 3,
                                          dashGapLength: 1  ,
                                          dashColor: Theme.of(context).primaryColor,
                                        ),
                                        Icon(Icons.location_on_outlined,color: Theme.of(context).primaryColor,),
                                      ],
                                    ),
                                    SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("${widget.filterBody.from.address}",
                                          maxLines: 1, overflow: TextOverflow.ellipsis,
                                            style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall,
                                              color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.7)
                                          ),),
                                          SizedBox(height: 18),
                                          Text("${widget.filterBody.to.address}",
                                            maxLines: 1, overflow: TextOverflow.ellipsis,
                                            style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall,
                                              color: Theme.of(context).textTheme.bodyLarge.color.withOpacity(.7),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text('see_details'.tr,style: robotoMedium.copyWith(
                                color: Theme.of(context).primaryColor,
                                decoration: TextDecoration.underline,
                              ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('car_list'.tr,style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),),
                        GestureDetector(
                          onTap: () => carSelectionController.carFilter(),
                          child: Container(
                            width: 27,
                            height: 21,
                            decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.all(Radius.circular(4))),

                            child: Image.asset(Images.car_filter,scale: 2.5,),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,)
                  ],
                ),
              ),

              Expanded(
                child: GetBuilder<RiderController>(
                  builder: (riderController) {
                    return riderController.vehicleModel != null ? RefreshIndicator(
                      onRefresh: () async => await riderController.getVehiclesList(widget.filterBody, 1, isUpdate: true),
                      child: Container(
                        width: Dimensions.WEB_MAX_WIDTH,
                        decoration: BoxDecoration(color: Theme.of(context).cardColor),
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: PaginatedListView(
                            offset: riderController.vehicleModel != null ? riderController.vehicleModel.offset : null,
                            onPaginate: (int offset) async => await riderController.getVehiclesList(widget.filterBody, offset),
                            scrollController: scrollController,
                            totalSize: riderController.vehicleModel != null ? riderController.vehicleModel.totalSize : null,
                            itemView: RiderCarList(vehicleModel: riderController.vehicleModel, filterBody: widget.filterBody),
                          ),
                        ),
                      ),
                    ) : Center(child: CircularProgressIndicator());
                  }
                ),
              )

            ]),
            persistentContentHeight: 500,
            expandableContent:CarFilterWidget(),
            persistentFooter: carSelectionController.isCarFilterActive? Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  boxShadow: kElevationToShadow[4],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                  child: CustomButton(
                    onPressed: () => print("tapped"),
                    buttonText: 'apply_filter'.tr,
                  ),
                ),
              ),
            ):SizedBox(),

          );
        },
      ),
    );
  }
}