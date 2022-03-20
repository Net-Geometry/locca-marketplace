import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/data/model/response/parcel_category_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/my_text_field.dart';

class ReceiverDetailsBottomSheet extends StatefulWidget {
  final ParcelCategoryModel category;
  const ReceiverDetailsBottomSheet({Key key, @required this.category}) : super(key: key);

  @override
  State<ReceiverDetailsBottomSheet> createState() => _ReceiverDetailsBottomSheetState();
}

class _ReceiverDetailsBottomSheetState extends State<ReceiverDetailsBottomSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _additionalController = TextEditingController();
  final FocusNode _nameNode = FocusNode();
  final FocusNode _phoneNode = FocusNode();
  final FocusNode _additionalNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 550,
      margin: EdgeInsets.only(top: GetPlatform.isWeb ? 0 : 30),
      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: ResponsiveHelper.isMobile(context) ? BorderRadius.vertical(top: Radius.circular(Dimensions.RADIUS_EXTRA_LARGE))
            : BorderRadius.all(Radius.circular(Dimensions.RADIUS_EXTRA_LARGE)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [

        MyTextField(
          hintText: 'receiver_name'.tr,
          inputType: TextInputType.name,
          controller: _nameController,
          focusNode: _nameNode,
          nextFocus: _phoneNode,
          capitalization: TextCapitalization.words,
        ),
        SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

        MyTextField(
          hintText: 'receiver_phone_number'.tr,
          inputType: TextInputType.phone,
          focusNode: _phoneNode,
          nextFocus: _additionalNode,
          controller: _phoneController,
        ),
        SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

        MyTextField(
          hintText: 'floor_house_road_landmark'.tr,
          inputType: TextInputType.streetAddress,
          inputAction: TextInputAction.done,
          focusNode: _additionalNode,
          controller: _additionalController,
        ),
        SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

        CustomButton(
          buttonText: 'confirm_receiver_details'.tr,
          onPressed: () {
            String _name = _nameController.text.trim();
            String _phone = _phoneController.text.trim();
            String _additional = _additionalController.text.trim();
            if(_name.isEmpty) {
              showCustomSnackBar('enter_receiver_name'.tr);
            }else if(_phone.isEmpty) {
              showCustomSnackBar('enter_receiver_phone_number'.tr);
            }else {
              AddressModel _address = Get.find<ParcelController>().destinationAddress;
              _address.contactPersonName = _name;
              _address.contactPersonNumber = _phone;
              _address.additionalAddress = _additional;
              Get.find<ParcelController>().setDestinationAddress(_address);
              Get.toNamed(RouteHelper.getParcelRequestRoute(
                widget.category,
                Get.find<ParcelController>().pickupAddress,
                Get.find<ParcelController>().destinationAddress,
              ));
            }
          },
        ),
      ]),
    );
  }
}
