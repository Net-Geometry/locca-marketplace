import 'package:expandable_bottom_sheet/expandable_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/car_selection_controller.dart';
import 'package:sixam_mart/controller/localization_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/controller/theme_controller.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/base/paginated_list_view.dart';
import 'package:sixam_mart/view/screens/rider/select_map_location/widgets/dotted_line.dart';
import 'widgets/car_filter_widget.dart';
import 'widgets/rider_car_list.dart';

class CarSelectionScreen extends StatefulWidget {
  const CarSelectionScreen({Key key}) : super(key: key);

  @override
  State<CarSelectionScreen> createState() => _CarSelectionScreenState();
}

class _CarSelectionScreenState extends State<CarSelectionScreen> {
  final ScrollController scrollController = ScrollController();
  final bool _ltr = Get.find<LocalizationController>().isLtr;

  @override
  void initState() {
    super.initState();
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
            background: Padding(
              padding: const EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
              child: CustomScrollView(
                controller: scrollController,
                physics: AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPersistentHeader(
                      pinned: true,
                      delegate: SliverDelegate(child: Container(
                        color: Theme.of(context).canvasColor,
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
                                      Row(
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
                                          SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT,),
                                          Column(
                                            children: [
                                              Text("Mirpur DOHS (inside city)",style: robotoMedium.copyWith(
                                                  fontSize: Dimensions.fontSizeSmall,
                                                  color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.7)
                                              ),),
                                              SizedBox(height: 18,),
                                              Text("Dhanmondi 32 (inside city)",style: robotoMedium.copyWith(
                                                  fontSize: Dimensions.fontSizeSmall,
                                                  color: Theme.of(context).textTheme.bodyText1.color.withOpacity(.7)
                                              ),),
                                            ],
                                          ),
                                        ],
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
                      ))),


                  SliverToBoxAdapter(child: SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT,),),
                  SliverToBoxAdapter(child: FooterView(child: Container(
                    width: Dimensions.WEB_MAX_WIDTH,
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                    ),
                    child: PaginatedListView(
                      offset: 1,
                      onPaginate: (int offset) => print("okay") ,
                      scrollController: scrollController,
                      totalSize: 10,
                      itemView: RiderCarList(),
                    ),
                  ),)),
                ],
              ),
            ),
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

class SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;

  SliverDelegate({@required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => 176;

  @override
  double get minExtent => 176;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != 176 || oldDelegate.minExtent != 176 || child != oldDelegate.child;
  }
}