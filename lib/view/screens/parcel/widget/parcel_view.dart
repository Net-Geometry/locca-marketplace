import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/location_controller.dart';
import 'package:sixam_mart/controller/parcel_controller.dart';
import 'package:sixam_mart/controller/user_controller.dart';
import 'package:sixam_mart/data/model/response/address_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/my_text_field.dart';
import 'package:sixam_mart/view/base/no_data_screen.dart';
import 'package:sixam_mart/view/base/text_field_shadow.dart';
import 'package:sixam_mart/view/screens/address/widget/address_widget.dart';
import 'package:sixam_mart/view/screens/location/pick_map_screen.dart';
import 'package:sixam_mart/view/screens/location/widget/serach_location_widget.dart';
class ParcelView extends StatefulWidget {
  final bool isSender ;
   final TextEditingController nameController;
   final TextEditingController phoneController;
   final TextEditingController streetController;
   final TextEditingController houseController;
   final TextEditingController floorController;

   ParcelView({Key key, @required this.isSender, @required this.nameController, @required this.phoneController, @required this.streetController, @required this.houseController, @required this.floorController}) : super(key: key);

  @override
  State<ParcelView> createState() => _ParcelViewState();
}

class _ParcelViewState extends State<ParcelView> {
  ScrollController scrollController = ScrollController();

  final FocusNode _streetNode = FocusNode();
  final FocusNode _houseNode = FocusNode();
  final FocusNode _floorNode = FocusNode();
  final FocusNode _nameNode = FocusNode();
  final FocusNode _phoneNode = FocusNode();


  // @override
  // void initState() {
  //   super.initState();
  //
  //   Get.find<ParcelController>().setPickupAddress(Get.find<LocationController>().getUserAddress(), false);
  //   Get.find<ParcelController>().setIsPickedUp(false, false);
  //   if(Get.find<AuthController>().isLoggedIn() && Get.find<LocationController>().addressList == null) {
  //     Get.find<LocationController>().getAddressList();
  //   }
  //   if (Get.find<AuthController>().isLoggedIn() && Get.find<UserController>().userInfoModel == null) {
  //     Get.find<UserController>().getUserInfo();
  //   }
  // }
  //
  // @override
  // void dispose() {
  //   super.dispose();
  //   _streetNumberController.dispose();
  //   _houseController.dispose();
  //   _floorController.dispose();
  // }
  @override
  void dispose() {
    super.dispose();

    scrollController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: Dimensions.WEB_MAX_WIDTH, child: GetBuilder<ParcelController>(builder: (parcelController) {

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_SMALL, vertical: Dimensions.PADDING_SIZE_SMALL),
          child: SingleChildScrollView(
            child: Column(children: [
              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

              SearchLocationWidget(
                mapController: null,
                pickedAddress: parcelController.isSender ? parcelController.pickupAddress.address : parcelController.destinationAddress != null ? parcelController.destinationAddress.address : '',
                isEnabled: widget.isSender ? parcelController.isPickedUp : !parcelController.isPickedUp,
                isPickedUp: parcelController.isSender,
                hint: parcelController.isSender ? 'pick_up'.tr : 'destination'.tr,
              ),
              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

              Row(children: [
                Expanded(flex: 4,
                  child: CustomButton(
                    buttonText: 'set_from_map'.tr,
                    onPressed: () => Get.toNamed(RouteHelper.getPickMapRoute('parcel', false), arguments: PickMapScreen(
                      fromSignUp: false, fromAddAddress: false, canRoute: false, route: '', onPicked: (AddressModel address) {
                      if(parcelController.isPickedUp) {
                        parcelController.setPickupAddress(address, true);
                        widget.streetController.text = '';
                        widget.houseController.text = '';
                        widget.floorController.text = '';
                      }else {
                        parcelController.setDestinationAddress(address);
                        widget.streetController.text = '';
                        widget.houseController.text = '';
                        widget.floorController.text = '';
                        print(parcelController.destinationAddress.toJson());
                      }
                    },
                    )),
                  ),
                ),
                SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                Expanded(flex: 6,
                  child: InkWell(
                    onTap: (){
                      Get.dialog(Dialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL)),
                        insetPadding: EdgeInsets.all(20),
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        child: Container(
                          width: context.width * 0.8, height: context.height * 0.7,
                          padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                          child: Column(children: [
                              Align(alignment: Alignment.topRight, child: IconButton(icon: Icon(Icons.clear), onPressed: () => Get.back())),

                              Expanded(
                                child: Scrollbar(
                                  controller: scrollController,
                                  child: GetBuilder<LocationController>(builder: (locationController) {
                                    return Get.find<AuthController>().isLoggedIn() ? locationController.addressList != null
                                        ? locationController.addressList.length > 0 ? ListView.builder(
                                          physics: AlwaysScrollableScrollPhysics(),
                                          controller: scrollController,
                                          // shrinkWrap: true,
                                          itemCount: locationController.addressList.length,
                                          itemBuilder: (context, index) {
                                            if(locationController.addressList[index].zoneId == locationController.getUserAddress().zoneId) {
                                              return Center(child: SizedBox(width: 700, child: AddressWidget(
                                                address: locationController.addressList[index],
                                                fromAddress: false,
                                                onTap: () {
                                                  print(locationController.addressList[index].toJson());

                                                  widget.streetController.text = locationController.addressList[index].streetNumber;
                                                  widget.houseController.text = locationController.addressList[index].house;
                                                  widget.floorController.text = locationController.addressList[index].floor;

                                                  AddressModel _address = AddressModel(
                                                    address: locationController.addressList[index].address,
                                                    additionalAddress: locationController.addressList[index].additionalAddress,
                                                    addressType: locationController.addressList[index].addressType,
                                                    contactPersonName: locationController.addressList[index].contactPersonName,
                                                    contactPersonNumber: locationController.addressList[index].contactPersonNumber,
                                                    latitude: locationController.addressList[index].latitude,
                                                    longitude: locationController.addressList[index].longitude,
                                                    method: locationController.addressList[index].method,
                                                    zoneId: locationController.addressList[index].zoneId,
                                                    id: locationController.addressList[index].id,
                                                    /*streetNumber: widget.streetController.text.trim() ?? '',
                                                    house: widget.houseController.text.trim() ?? '',
                                                    floor: widget.floorController.text.trim() ?? '',*/
                                                  );
                                                  if(parcelController.isSender){
                                                    parcelController.setPickupAddress(_address, true);
                                                    Get.back();
                                                  }else{
                                                    parcelController.setDestinationAddress(_address);
                                                    Get.back();
                                                  }

                                                   /* if(parcelController.isSender) {
                                                    widget.streetController.text = locationController.addressList[index].streetNumber;
                                                    widget.houseController.text = locationController.addressList[index].house;
                                                    widget.floorController.text = locationController.addressList[index].floor;

                                                    AddressModel _pickup = AddressModel(
                                                      address: locationController.addressList[index].address,
                                                      additionalAddress: locationController.addressList[index].additionalAddress,
                                                      addressType: locationController.addressList[index].addressType,
                                                      contactPersonName: locationController.addressList[index].contactPersonName,
                                                      contactPersonNumber: locationController.addressList[index].contactPersonNumber,
                                                      latitude: locationController.addressList[index].latitude,
                                                      longitude: locationController.addressList[index].longitude,
                                                      method: locationController.addressList[index].method,
                                                      zoneId: locationController.addressList[index].zoneId,
                                                      id: locationController.addressList[index].id,
                                                      streetNumber: widget.streetController.text.trim() ?? '',
                                                      house: widget.houseController.text.trim() ?? '',
                                                      floor: widget.floorController.text.trim() ?? '',
                                                    );

                                                    parcelController.setPickupAddress(_pickup, true);
                                                    Get.back();

                                                  }else {
                                                    widget.streetController.text = locationController.addressList[index].streetNumber;
                                                    widget.houseController.text = locationController.addressList[index].house;
                                                    widget.floorController.text = locationController.addressList[index].floor;

                                                    AddressModel _destination = AddressModel(
                                                      address: locationController.addressList[index].address,
                                                      additionalAddress: locationController.addressList[index].additionalAddress,
                                                      addressType: locationController.addressList[index].addressType,
                                                      contactPersonName: locationController.addressList[index].contactPersonName,
                                                      contactPersonNumber: locationController.addressList[index].contactPersonNumber,
                                                      latitude: locationController.addressList[index].latitude,
                                                      longitude: locationController.addressList[index].longitude,
                                                      method: locationController.addressList[index].method,
                                                      zoneId: locationController.addressList[index].zoneId,
                                                      id: locationController.addressList[index].id,
                                                      streetNumber: widget.streetController.text.trim() ?? '',
                                                      house: widget.houseController.text.trim() ?? '',
                                                      floor: widget.floorController.text.trim() ?? '',
                                                    );

                                                    parcelController.setDestinationAddress(_destination);
                                                    Get.back();
                                                  }*/
                                                },
                                              )));
                                            }else {
                                              return SizedBox();
                                            }
                                      },
                                    ) : NoDataScreen(text: 'no_saved_address_found'.tr) : Padding(
                                      padding: const EdgeInsets.only(top: 50),
                                      child: Center(child: CircularProgressIndicator()),
                                    ) : SizedBox();
                                  }),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ));
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_DEFAULT),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.RADIUS_SMALL), border: Border.all(color: Theme.of(context).primaryColor, width: 1)),
                      child: Center(child: Text('set_from_saved_address'.tr, style: robotoBold.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeLarge))),
                    ),
                  )
                ),
              ]),

              SizedBox(height: Dimensions.PADDING_SIZE_LARGE),

              Column(children: [

                Center(child: Text(parcelController.isSender ? 'sender_information'.tr : 'receiver_information'.tr, style: robotoMedium)),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                TextFieldShadow(
                  child: MyTextField(
                    hintText: parcelController.isSender ? 'sender_name'.tr : 'receiver_name'.tr,
                    inputType: TextInputType.name,
                    controller: widget.nameController,
                    focusNode: _nameNode,
                    nextFocus: _phoneNode,
                    capitalization: TextCapitalization.words,
                  ),
                ),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                TextFieldShadow(
                  child: MyTextField(
                    hintText: parcelController.isSender ? 'sender_phone_number'.tr : 'receiver_phone_number'.tr,
                    inputType: TextInputType.phone,
                    focusNode: _phoneNode,
                    inputAction: TextInputAction.done,
                    controller: widget.phoneController,
                  ),
                ),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                ]),

              Column(children: [

                Center(child: Text(parcelController.isSender ? 'pickup_information'.tr : 'destination_information'.tr, style: robotoMedium)),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                TextFieldShadow(
                  child: MyTextField(
                    hintText: "${'street_number'.tr} (${'optional'.tr})",
                    inputType: TextInputType.streetAddress,
                    focusNode: _streetNode,
                    nextFocus: _houseNode,
                    controller: widget.streetController,
                  ),
                ),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                Row(children: [
                    Expanded(
                      child: TextFieldShadow(
                        child: MyTextField(
                          hintText: "${'house'.tr} (${'optional'.tr})",
                          inputType: TextInputType.text,
                          focusNode: _houseNode,
                          nextFocus: _floorNode,
                          controller: widget.houseController,
                        ),
                      ),
                    ),
                  SizedBox(width: Dimensions.PADDING_SIZE_SMALL),

                  Expanded(
                    child: TextFieldShadow(
                      child: MyTextField(
                        hintText: "${'floor'.tr} (${'optional'.tr})",
                        inputType: TextInputType.text,
                        focusNode: _floorNode,
                        inputAction: TextInputAction.done,
                        controller: widget.floorController,
                      ),
                    ),
                  ),
                  ]),
                SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
              ]),

            ]),
          ),
        );
        }
      ),
    );
  }
}
