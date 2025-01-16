import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_drop_down_button.dart';
import 'package:sixam_mart/features/auth/controllers/store_registration_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

class PickupZoneWidget extends StatelessWidget {
  const PickupZoneWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreRegistrationController>(builder: (storeRegController) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        CustomDropdownButton(
          dropdownMenuItems: storeRegController.zoneList?.map((e) {
            return DropdownMenuItem<String>(
              value: e.name,
              child: Text(e.name!, style: robotoRegular),
            );
          }).toList(),
          showTitle: false,
          hintText: 'select_pick_zone'.tr,
          onChanged: (String? value) {
            final selectedZone = storeRegController.zoneList?.firstWhere((zone) => zone.name == value);
            if (selectedZone != null) {
              storeRegController.setSelectedPickupZone(selectedZone.name, selectedZone.id);
            }
          },
          selectedValue: storeRegController.selectedPickupZone,
        ),
        SizedBox(height: storeRegController.pickupZoneList.isNotEmpty ? Dimensions.paddingSizeSmall : 0),

        Wrap(
          children: List.generate(storeRegController.pickupZoneList.length, (index) {
            final zoneName = storeRegController.pickupZoneList[index];
            final zoneId = storeRegController.pickupZoneIdList[index];
            return Padding(
              padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
              child: Stack(clipBehavior: Clip.none, children: [
                FilterChip(
                  label: Text(zoneName),
                  selected: false,
                  onSelected: (bool value) {
                    // storeRegController.clearZones();
                    storeRegController.clearPickupZone();
                  },
                ),

                Positioned(
                  right: -5,
                  top: 0,
                  child: InkWell(
                    onTap: () {
                      storeRegController.removePickupZone(zoneName, zoneId);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.red, width: 1),
                      ),
                      child: const Icon(Icons.close, size: 15, color: Colors.red),
                    ),
                  ),
                ),
              ]),
            );
          }),
        ),
      ]);
    });
  }
}
