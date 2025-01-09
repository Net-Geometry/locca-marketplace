import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/features/texi_module_new/select_vehicle_screen/search_vehicle_screen.dart';
import 'package:sixam_mart/features/texi_module_new/common/widgets/vehicle_filter_widget.dart';
import 'package:sixam_mart/features/texi_module_new/vendor/controllers/taxi_vendor_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class SearchAndFilterWidget extends StatefulWidget {
  final TaxiVendorController taxiVendorController;
  final int? vendorId;
  final int? offset;
  final String? searchName;
  const SearchAndFilterWidget({super.key, required this.taxiVendorController, this.vendorId, this.offset, this.searchName});

  @override
  State<SearchAndFilterWidget> createState() => _SearchAndFilterWidgetState();
}

class _SearchAndFilterWidgetState extends State<SearchAndFilterWidget> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 10))],
      ),
      width: 600,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

        Padding(
          padding: const EdgeInsets.only(left: Dimensions.paddingSizeLarge, right: Dimensions.paddingSizeLarge, top: Dimensions.paddingSizeSmall),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

            Text('vehicle_list'.tr, style: robotoBold.copyWith(fontSize: 14)),

            Row(children: [
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  border: Border.all(color: Theme.of(context).disabledColor, width: 1),
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                child: GestureDetector(
                  // onTap: () async {
                  //   final result = await Get.to(() => SearchVehicleScreen(vendorId: widget.vendorId));
                  //   if (result != null) {
                  //     // Refresh vehicle list with search query
                  //     vendorController.getVendorVehicleList(
                  //         offset: 1,
                  //         vendorId: widget.vendorId!,
                  //         searchName: result
                  //     );
                  //   }
                  // },
                  onTap: () {/*Get.to(SearchVehicleScreen(vendorId: widget.vendorId))?.then((value) {});*/},
                  child: Icon(Icons.search, size: Dimensions.fontSizeOverLarge, color: Colors.grey,),
                ),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  border: Border.all(color: Theme.of(context).primaryColor, width: 1),
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                child: InkWell(
                  onTap: () {
                    Get.bottomSheet(
                      const VehicleFilterWidget(searchCarName: '',),
                      backgroundColor: Colors.transparent, isScrollControlled: true,
                    );
                  },
                  child: Icon(Icons.filter_list_outlined, size: Dimensions.fontSizeOverLarge, color: Theme.of(context).primaryColor),
                ),
              )
            ]),

          ]),
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),

        Column(children: [
          SizedBox(height: 34,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.taxiVendorController.categories?.length??0,
              padding: const EdgeInsets.only(left: Dimensions.paddingSizeLarge),
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                bool isSelected = selectedIndex == index;
                
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    border: isSelected ? Border.all(color: Theme.of(context).primaryColor, width: 0.5) : null,
                  ),
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, top: 3, bottom: 3),
                  child: CustomInkWell(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      widget.taxiVendorController.setCategoryId(widget.taxiVendorController.categories?[index].id);
                      widget.taxiVendorController.getVendorVehicleList(offset: 1, vendorId: widget.vendorId!);
                    },
                    radius: Dimensions.radiusSmall,
                    padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                    child: Text(
                      widget.taxiVendorController.categories?[index].name??'',
                      style: robotoMedium.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).textTheme.bodyMedium!.color,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ]),

      ]),
    );
  }
}
