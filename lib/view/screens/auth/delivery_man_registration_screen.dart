import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_number/phone_number.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/body/delivery_man_body.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/base/menu_drawer.dart';
import 'package:sixam_mart/view/screens/auth/widget/pass_view.dart';

class DeliveryManRegistrationScreen extends StatefulWidget {
  const DeliveryManRegistrationScreen({Key? key}) : super(key: key);

  @override
  State<DeliveryManRegistrationScreen> createState() => _DeliveryManRegistrationScreenState();
}

class _DeliveryManRegistrationScreenState extends State<DeliveryManRegistrationScreen> {
  final TextEditingController _fNameController = TextEditingController();
  final TextEditingController _lNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _identityNumberController = TextEditingController();
  final FocusNode _fNameNode = FocusNode();
  final FocusNode _lNameNode = FocusNode();
  final FocusNode _emailNode = FocusNode();
  final FocusNode _phoneNode = FocusNode();
  final FocusNode _passwordNode = FocusNode();
  final FocusNode _confirmPasswordNode = FocusNode();
  final FocusNode _identityNumberNode = FocusNode();
  String? _countryDialCode;

  @override
  void initState() {
    super.initState();

    _countryDialCode = CountryCode.fromCountryCode(Get.find<SplashController>().configModel!.country!).dialCode;
    Get.find<AuthController>().pickDmImage(false, true);
    Get.find<AuthController>().dmStatusChange(0.4, isUpdate: false);
    Get.find<AuthController>().validPassCheck('', isUpdate: false);
    Get.find<AuthController>().setIdentityTypeIndex(Get.find<AuthController>().identityTypeList[0], false);
    Get.find<AuthController>().setDMTypeIndex(Get.find<AuthController>().dmTypeList[0], false);
    Get.find<AuthController>().getZoneList();
    Get.find<AuthController>().getVehicleList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'delivery_man_registration'.tr, onBackPressed: (){
        if(Get.find<AuthController>().dmStatus != 0.4){
          Get.find<AuthController>().dmStatusChange(0.4);
        }else{
          Get.back();
        }
      },),
      endDrawer: const MenuDrawer(),endDrawerEnableOpenDragGesture: false,
      body: GetBuilder<AuthController>(builder: (authController) {
        List<int> zoneIndexList = [];
        if(authController.zoneList != null) {
          for(int index=0; index<authController.zoneList!.length; index++) {
            zoneIndexList.add(index);
          }
        }

        return ResponsiveHelper.isDesktop(context) ? webView(authController, zoneIndexList) : Column(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical:  Dimensions.paddingSizeSmall),
            child: Column(children: [
              Text(
                'complete_registration_process_to_serve_as_delivery_man_in_this_platform'.tr,
                style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
              ),

              const SizedBox(height: Dimensions.paddingSizeSmall),

              LinearProgressIndicator(
                backgroundColor: Theme.of(context).disabledColor, minHeight: 2,
                value: authController.dmStatus,
              ),
              // const SizedBox(height: Dimensions.paddingSizeExtraLarge),
            ]),
          ),

          Expanded(child: SingleChildScrollView(
            padding: EdgeInsets.all(ResponsiveHelper.isDesktop(context) ? 0 : Dimensions.paddingSizeLarge),
            physics: const BouncingScrollPhysics(),
            child: FooterView(
              child: SizedBox(width: Dimensions.webMaxWidth, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [


                Column(children: [
                  Visibility(
                    visible: authController.dmStatus == 0.4,
                    child: Column(children: [

                      Align(alignment: Alignment.center, child: Stack(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          child: authController.pickedImage != null ? GetPlatform.isWeb ? Image.network(
                            authController.pickedImage!.path, width: 150, height: 120, fit: BoxFit.cover,
                          ) : Image.file(
                            File(authController.pickedImage!.path), width: 150, height: 120, fit: BoxFit.cover,
                          ) : SizedBox(
                            width: 150, height: 120,
                            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                              Icon(Icons.camera_alt, size: 38, color: Theme.of(context).disabledColor),
                              const SizedBox(height: Dimensions.paddingSizeSmall),

                              Text(
                                'upload_deliveryman_photo'.tr,
                                style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center,
                              ),
                            ]),
                          ),
                        ),

                        Positioned(
                          bottom: 0, right: 0, top: 0, left: 0,
                          child: InkWell(
                            onTap: () => authController.pickDmImage(true, false),
                            child: DottedBorder(
                              color: Theme.of(context).primaryColor,
                              strokeWidth: 1,
                              strokeCap: StrokeCap.butt,
                              dashPattern: const [5, 5],
                              padding: const EdgeInsets.all(0),
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(Dimensions.radiusDefault),
                              child: Visibility(
                                visible: authController.pickedImage != null,
                                child: Center(
                                  child: Container(
                                    margin: const EdgeInsets.all(25),
                                    decoration: BoxDecoration(border: Border.all(width: 2, color: Colors.white), shape: BoxShape.circle,),
                                    padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                                    child: const Icon(Icons.camera_alt, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ])),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      Row(children: [
                        Expanded(child: CustomTextField(
                          titleText: 'first_name'.tr,
                          controller: _fNameController,
                          capitalization: TextCapitalization.words,
                          inputType: TextInputType.name,
                          focusNode: _fNameNode,
                          nextFocus: _lNameNode,
                          prefixIcon: Icons.person,
                        )),
                        const SizedBox(width: Dimensions.paddingSizeSmall),

                        Expanded(child: CustomTextField(
                          titleText: 'last_name'.tr,
                          controller: _lNameController,
                          capitalization: TextCapitalization.words,
                          inputType: TextInputType.name,
                          focusNode: _lNameNode,
                          nextFocus: _phoneNode,
                          prefixIcon: Icons.person,
                        )),
                      ]),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      Container(
                        decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                        ),
                        child: Row(children: [
                          CountryCodePicker(
                            onChanged: (CountryCode countryCode) {
                              _countryDialCode = countryCode.dialCode;
                            },
                            initialSelection: _countryDialCode,
                            favorite: [_countryDialCode!],
                            showDropDownButton: true,
                            padding: EdgeInsets.zero,
                            showFlagMain: true,
                            flagWidth: 30,
                            textStyle: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).textTheme.bodyLarge!.color,
                            ),
                          ),
                          Expanded(child: CustomTextField(
                            titleText: 'phone'.tr,
                            controller: _phoneController,
                            focusNode: _phoneNode,
                            nextFocus: _emailNode,
                            inputType: TextInputType.phone,
                            showBorder: false,
                          )),
                        ]),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      CustomTextField(
                        titleText: 'email'.tr,
                        controller: _emailController,
                        focusNode: _emailNode,
                        nextFocus: _passwordNode,
                        inputType: TextInputType.emailAddress,
                        prefixIcon: Icons.email,
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      CustomTextField(
                        titleText: 'password'.tr,
                        controller: _passwordController,
                        focusNode: _passwordNode,
                        nextFocus: _identityNumberNode,
                        inputAction: TextInputAction.done,
                        inputType: TextInputType.visiblePassword,
                        isPassword: true,
                        prefixIcon: Icons.lock,
                        onChanged: (value){
                          authController.validPassCheck(value);
                        },
                      ),

                      const PassView(),

                    ]),
                  ),

                  Visibility(
                    visible: authController.dmStatus != 0.4,
                    child: Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.start, children: [

                      Row(children: [
                        Expanded(child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: DropdownButton<String>(
                            value: authController.dmTypeList[authController.dmTypeIndex],
                            items: authController.dmTypeList.map((String? value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value!.tr),
                              );
                            }).toList(),
                            onChanged: (value) {
                              authController.setDMTypeIndex(value, true);
                            },
                            isExpanded: true,
                            underline: const SizedBox(),
                          ),
                        )),
                        const SizedBox(width: Dimensions.paddingSizeSmall),

                        Expanded(child: authController.zoneList != null ? Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: DropdownButton<int>(
                            value: authController.selectedZoneIndex,
                            items: zoneIndexList.map((int value) {
                              return DropdownMenuItem<int>(
                                value: value,
                                child: Text(authController.zoneList![value].name!),
                              );
                            }).toList(),
                            onChanged: (value) {
                              authController.setZoneIndex(value);
                            },
                            isExpanded: true,
                            underline: const SizedBox(),
                          ),
                        ) : const Center(child: CircularProgressIndicator())),
                      ]),

                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      authController.vehicleIds != null ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                        decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                        ),
                        child: DropdownButton<int>(
                          value: authController.vehicleIndex,
                          items: authController.vehicleIds!.map((int? value) {
                            return DropdownMenuItem<int>(
                              value: authController.vehicleIds!.indexOf(value),
                              child: Text(value != 0 ? authController.vehicles![(authController.vehicleIds!.indexOf(value)-1)].type! : 'select_vehicle_type'.tr),
                            );
                          }).toList(),
                          onChanged: (int? value) {
                            authController.setVehicleIndex(value, true);
                          },
                          isExpanded: true,
                          underline: const SizedBox(),
                        ),
                      ) : const CircularProgressIndicator(),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                        decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                        ),
                        child: DropdownButton<String>(
                          value: authController.identityTypeList[authController.identityTypeIndex],
                          items: authController.identityTypeList.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value.tr),
                            );
                          }).toList(),
                          onChanged: (value) {
                            authController.setIdentityTypeIndex(value, true);
                          },
                          isExpanded: true,
                          underline: const SizedBox(),
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      CustomTextField(
                        titleText: authController.identityTypeIndex == 0 ? 'identity_number'.tr
                            : authController.identityTypeIndex == 1 ? 'driving_license_number'.tr : 'nid_number'.tr,
                        controller: _identityNumberController,
                        focusNode: _identityNumberNode,
                        inputAction: TextInputAction.done,
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                      ListView.builder(
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: authController.pickedIdentities.length+1,
                        itemBuilder: (context, index) {
                          XFile? file = index == authController.pickedIdentities.length ? null : authController.pickedIdentities[index];
                          if(index == authController.pickedIdentities.length) {
                            return InkWell(
                              onTap: () => authController.pickDmImage(false, false),
                              child: DottedBorder(
                                color: Theme.of(context).primaryColor,
                                strokeWidth: 1,
                                strokeCap: StrokeCap.butt,
                                dashPattern: const [5, 5],
                                padding: const EdgeInsets.all(5),
                                borderType: BorderType.RRect,
                                radius: const Radius.circular(Dimensions.radiusDefault),
                                child: SizedBox(
                                  height: 120, width: double.infinity,
                                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                                    Icon(Icons.camera_alt, color: Theme.of(context).disabledColor, size: 38),
                                    Text('upload_identity_image'.tr, style: robotoMedium.copyWith(color: Theme.of(context).disabledColor)),
                                  ]),
                                ),
                              ),
                            );
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                            child: DottedBorder(
                              color: Theme.of(context).primaryColor,
                              strokeWidth: 1,
                              strokeCap: StrokeCap.butt,
                              dashPattern: const [5, 5],
                              padding: const EdgeInsets.all(5),
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(Dimensions.radiusDefault),
                              child: Stack(children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  child: GetPlatform.isWeb ? Image.network(
                                    file!.path, width: double.infinity, height: 120, fit: BoxFit.cover,
                                  ) : Image.file(
                                    File(file!.path), width: double.infinity, height: 120, fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  right: 0, top: 0,
                                  child: InkWell(
                                    onTap: () => authController.removeIdentityImage(index),
                                    child: const Padding(
                                      padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
                                      child: Icon(Icons.delete_forever, color: Colors.red),
                                    ),
                                  ),
                                ),
                              ]),
                            ),
                          );
                        },
                      ),

                    ]),
                  ),
                ]),


                const SizedBox(height: Dimensions.paddingSizeLarge),

                (ResponsiveHelper.isDesktop(context) || ResponsiveHelper.isWeb()) ? buttonView() : const SizedBox() ,

              ])),
            ),
          )),

          (ResponsiveHelper.isDesktop(context) || ResponsiveHelper.isWeb()) ? const SizedBox() : buttonView(),

        ]);
      }),
    );
  }

  Widget webView(AuthController authController, List<int> zoneIndexList){
    return SingleChildScrollView(
      child: FooterView(
        child: Center(
          child: SizedBox(
            width: Dimensions.webMaxWidth,
            child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [

              const SizedBox(height: Dimensions.paddingSizeSmall),

              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 300]!, blurRadius: 5, spreadRadius: 1)],
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                child: Column(children: [
                  Text('delivery_man_registration'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
                  const SizedBox(height: Dimensions.paddingSizeSmall),

                  Text(
                    'complete_registration_process_to_serve_as_delivery_man_in_this_platform'.tr,
                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  Align(alignment: Alignment.center, child: Stack(children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                      child: authController.pickedImage != null ? GetPlatform.isWeb ? Image.network(
                        authController.pickedImage!.path, width: 180, height: 180, fit: BoxFit.cover,
                      ) : Image.file(
                        File(authController.pickedImage!.path), width: 180, height: 180, fit: BoxFit.cover,
                      ) : SizedBox(
                        width: 180, height: 180,
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                          Icon(Icons.camera_alt, size: 38, color: Theme.of(context).disabledColor),
                          const SizedBox(height: Dimensions.paddingSizeSmall),

                          Text(
                            'upload_deliveryman_photo'.tr,
                            style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center,
                          ),
                        ]),
                      ),
                    ),

                    Positioned(
                      bottom: 0, right: 0, top: 0, left: 0,
                      child: InkWell(
                        onTap: () => authController.pickDmImage(true, false),
                        child: DottedBorder(
                          color: Theme.of(context).primaryColor,
                          strokeWidth: 1,
                          strokeCap: StrokeCap.butt,
                          dashPattern: const [5, 5],
                          padding: const EdgeInsets.all(0),
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(Dimensions.radiusDefault),
                          child: Visibility(
                            visible: authController.pickedImage != null,
                            child: Center(
                              child: Container(
                                margin: const EdgeInsets.all(25),
                                decoration: BoxDecoration(border: Border.all(width: 2, color: Colors.white), shape: BoxShape.circle,),
                                padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                                child: const Icon(Icons.camera_alt, color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ])),
                  const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                  Row(children: [
                    Expanded(child: CustomTextField(
                      titleText: 'first_name'.tr,
                      controller: _fNameController,
                      capitalization: TextCapitalization.words,
                      inputType: TextInputType.name,
                      focusNode: _fNameNode,
                      nextFocus: _lNameNode,
                      prefixIcon: Icons.person,
                      showTitle: true,
                    )),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: CustomTextField(
                      titleText: 'last_name'.tr,
                      controller: _lNameController,
                      capitalization: TextCapitalization.words,
                      inputType: TextInputType.name,
                      focusNode: _lNameNode,
                      nextFocus: _phoneNode,
                      prefixIcon: Icons.person,
                      showTitle: true,
                    )),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('phone'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        Container(
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: Row(children: [
                            CountryCodePicker(
                              onChanged: (CountryCode countryCode) {
                                _countryDialCode = countryCode.dialCode;
                              },
                              initialSelection: _countryDialCode,
                              favorite: [_countryDialCode!],
                              showDropDownButton: true,
                              padding: EdgeInsets.zero,
                              showFlagMain: true,
                              flagWidth: 30,
                              textStyle: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeLarge, color: Theme.of(context).textTheme.bodyLarge!.color,
                              ),
                            ),
                            Expanded(child: CustomTextField(
                              titleText: 'phone'.tr,
                              controller: _phoneController,
                              focusNode: _phoneNode,
                              nextFocus: _emailNode,
                              inputType: TextInputType.phone,
                              showBorder: false,
                            )),
                          ]),
                        ),
                      ],
                    ),)
                  ]),
                  const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(child:CustomTextField(
                      titleText: 'email'.tr,
                      controller: _emailController,
                      focusNode: _emailNode,
                      nextFocus: _passwordNode,
                      inputType: TextInputType.emailAddress,
                      prefixIcon: Icons.email,
                      showTitle: true,
                    )),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: Column(
                      children: [
                        CustomTextField(
                          titleText: 'password'.tr,
                          controller: _passwordController,
                          focusNode: _passwordNode,
                          nextFocus: _identityNumberNode,
                          inputAction: TextInputAction.done,
                          inputType: TextInputType.visiblePassword,
                          isPassword: true,
                          prefixIcon: Icons.lock,
                          showTitle: true,
                          onChanged: (value){
                            authController.validPassCheck(value);
                          },
                        ),

                        const PassView(),
                      ],
                    )),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: CustomTextField(
                      titleText: 'confirm_password'.tr,
                      hintText: '8_character'.tr,
                      controller: _confirmPasswordController,
                      focusNode: _confirmPasswordNode,
                      inputAction: TextInputAction.done,
                      inputType: TextInputType.visiblePassword,
                      prefixIcon: Icons.lock,
                      isPassword: true,
                      showTitle: true,
                    ))
                  ]),
                ]),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                  boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 300]!, blurRadius: 5, spreadRadius: 1)],
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                child: Column(children: [
                  Row(children: [
                    const Icon(Icons.person),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    Text('delivery_man_information'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall))
                  ]),
                  const Divider(),
                  const SizedBox(height: Dimensions.paddingSizeLarge),


                  Row(children: [
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('delivery_man_type'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: DropdownButton<String>(
                            value: authController.dmTypeList[authController.dmTypeIndex],
                            items: authController.dmTypeList.map((String? value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value!.tr),
                              );
                            }).toList(),
                            onChanged: (value) {
                              authController.setDMTypeIndex(value, true);
                            },
                            isExpanded: true,
                            underline: const SizedBox(),
                          ),
                        ),
                      ],
                    )),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('zone'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        authController.zoneList != null ? Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: DropdownButton<int>(
                            value: authController.selectedZoneIndex,
                            items: zoneIndexList.map((int value) {
                              return DropdownMenuItem<int>(
                                value: value,
                                child: Text(authController.zoneList![value].name!),
                              );
                            }).toList(),
                            onChanged: (value) {
                              authController.setZoneIndex(value);
                            },
                            isExpanded: true,
                            underline: const SizedBox(),
                          ),
                        ) : const Center(child: CircularProgressIndicator()),
                      ],
                    )),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('vehicle_type'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        authController.vehicleIds != null ? Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: DropdownButton<int>(
                            value: authController.vehicleIndex,
                            items: authController.vehicleIds!.map((int? value) {
                              return DropdownMenuItem<int>(
                                value: authController.vehicleIds!.indexOf(value),
                                child: Text(value != 0 ? authController.vehicles![(authController.vehicleIds!.indexOf(value)-1)].type! : 'select_vehicle_type'.tr),
                              );
                            }).toList(),
                            onChanged: (int? value) {
                              authController.setVehicleIndex(value, true);
                            },
                            isExpanded: true,
                            underline: const SizedBox(),
                          ),
                        ) : const Center(child: CircularProgressIndicator()),
                      ],
                    ),
                    ),

                  ]),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  Row(children: [
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('identity_type'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                              border: Border.all(color: Theme.of(context).primaryColor, width: 0.5)
                          ),
                          child: DropdownButton<String>(
                            value: authController.identityTypeList[authController.identityTypeIndex],
                            items: authController.identityTypeList.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value.tr),
                              );
                            }).toList(),
                            onChanged: (value) {
                              authController.setIdentityTypeIndex(value, true);
                            },
                            isExpanded: true,
                            underline: const SizedBox(),
                          )),
                      ],
                    ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),

                    Expanded(child: CustomTextField(
                      titleText: authController.identityTypeIndex == 0 ? 'identity_number'.tr
                          : authController.identityTypeIndex == 1 ? 'driving_license_number'.tr : 'nid_number'.tr,
                      controller: _identityNumberController,
                      focusNode: _identityNumberNode,
                      inputAction: TextInputAction.done,
                      showTitle: true,
                    ),),

                    const Expanded(child: SizedBox()),

                  ]),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  SizedBox(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: authController.pickedIdentities.length+1,
                      itemBuilder: (context, index) {
                        XFile? file = index == authController.pickedIdentities.length ? null : authController.pickedIdentities[index];
                        if(index == authController.pickedIdentities.length) {
                          return InkWell(
                            onTap: () => authController.pickDmImage(false, false),
                            child: DottedBorder(
                              color: Theme.of(context).primaryColor,
                              strokeWidth: 1,
                              strokeCap: StrokeCap.butt,
                              dashPattern: const [5, 5],
                              padding: const EdgeInsets.all(5),
                              borderType: BorderType.RRect,
                              radius: const Radius.circular(Dimensions.radiusDefault),
                              child: Container(
                                height: 120, width: 150, alignment: Alignment.center,
                                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                                child: Column(
                                  children: [
                                    Icon(Icons.camera_alt, color: Theme.of(context).disabledColor),
                                    Text('upload_identity_image'.tr, style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }
                        return Container(
                          margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                          decoration: BoxDecoration(
                            border: Border.all(color: Theme.of(context).primaryColor, width: 2),
                            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                          ),
                          child: Stack(children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                              child: GetPlatform.isWeb ? Image.network(
                                file!.path, width: 150, height: 120, fit: BoxFit.cover,
                              ) : Image.file(
                                File(file!.path), width: 150, height: 120, fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              right: 0, top: 0,
                              child: InkWell(
                                onTap: () => authController.removeIdentityImage(index),
                                child: const Padding(
                                  padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
                                  child: Icon(Icons.delete_forever, color: Colors.red),
                                ),
                              ),
                            ),
                          ]),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: Dimensions.paddingSizeLarge),

                  buttonView(),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget buttonView(){
    return GetBuilder<AuthController>(builder: (authController) {
        return !authController.isLoading ? CustomButton(
          buttonText: authController.dmStatus == 0.4 ? 'next'.tr : 'submit'.tr,
          margin: EdgeInsets.all((ResponsiveHelper.isDesktop(context) || ResponsiveHelper.isWeb()) ? 0 : Dimensions.paddingSizeSmall),
          height: 50,
          onPressed: () async {
            if(authController.dmStatus == 0.4 && !ResponsiveHelper.isDesktop(context)){
              String fName = _fNameController.text.trim();
              String lName = _lNameController.text.trim();
              String email = _emailController.text.trim();
              String phone = _phoneController.text.trim();
              String password = _passwordController.text.trim();
              String numberWithCountryCode = _countryDialCode!+phone;
              bool isValid = GetPlatform.isAndroid ? false : true;
              if(GetPlatform.isAndroid) {
                try {
                  PhoneNumber phoneNumber = await PhoneNumberUtil().parse(numberWithCountryCode);
                  numberWithCountryCode = '+${phoneNumber.countryCode}${phoneNumber.nationalNumber}';
                  isValid = true;
                } catch (_) {}
              }

              if(fName.isEmpty) {
                showCustomSnackBar('enter_delivery_man_first_name'.tr);
              }else if(lName.isEmpty) {
                showCustomSnackBar('enter_delivery_man_last_name'.tr);
              }else if(authController.pickedImage == null) {
                showCustomSnackBar('pick_delivery_man_profile_image'.tr);
              }else if(email.isEmpty) {
                showCustomSnackBar('enter_delivery_man_email_address'.tr);
              }else if(!GetUtils.isEmail(email)) {
                showCustomSnackBar('enter_a_valid_email_address'.tr);
              }else if(phone.isEmpty) {
                showCustomSnackBar('enter_delivery_man_phone_number'.tr);
              }else if(!isValid) {
                showCustomSnackBar('enter_a_valid_phone_number'.tr);
              }else if(password.isEmpty) {
                showCustomSnackBar('enter_password_for_delivery_man'.tr);
              }else if(!authController.spatialCheck || !authController.lowercaseCheck || !authController.uppercaseCheck || !authController.numberCheck || !authController.lengthCheck) {
                showCustomSnackBar('provide_valid_password'.tr);
              }else {
                authController.dmStatusChange(0.8);
              }
            }else{
              _addDeliveryMan(authController);
            }
          },
        ) : const Center(child: CircularProgressIndicator());
      });
  }

  void _addDeliveryMan(AuthController authController) async {
    String fName = _fNameController.text.trim();
    String lName = _lNameController.text.trim();
    String email = _emailController.text.trim();
    String phone = _phoneController.text.trim();
    String password = _passwordController.text.trim();
    String identityNumber = _identityNumberController.text.trim();
    String numberWithCountryCode = _countryDialCode!+phone;

    if(ResponsiveHelper.isDesktop(context)){
      bool isValid = GetPlatform.isAndroid ? false : true;
      if(GetPlatform.isAndroid) {
        try {
          PhoneNumber phoneNumber = await PhoneNumberUtil().parse(numberWithCountryCode);
          numberWithCountryCode = '+${phoneNumber.countryCode}${phoneNumber.nationalNumber}';
          isValid = true;
        } catch (_) {}
      }

      if(fName.isEmpty) {
        showCustomSnackBar('enter_delivery_man_first_name'.tr);
      }else if(lName.isEmpty) {
        showCustomSnackBar('enter_delivery_man_last_name'.tr);
      }else if(authController.pickedImage == null) {
        showCustomSnackBar('pick_delivery_man_profile_image'.tr);
      }else if(email.isEmpty) {
        showCustomSnackBar('enter_delivery_man_email_address'.tr);
      }else if(!GetUtils.isEmail(email)) {
        showCustomSnackBar('enter_a_valid_email_address'.tr);
      }else if(phone.isEmpty) {
        showCustomSnackBar('enter_delivery_man_phone_number'.tr);
      }else if(!isValid) {
        showCustomSnackBar('enter_a_valid_phone_number'.tr);
      }else if(password.isEmpty) {
        showCustomSnackBar('enter_password_for_delivery_man'.tr);
      }else if(!authController.spatialCheck || !authController.lowercaseCheck || !authController.uppercaseCheck || !authController.numberCheck || !authController.lengthCheck) {
        showCustomSnackBar('provide_valid_password'.tr);
      }
    }

    if(identityNumber.isEmpty) {
      showCustomSnackBar('enter_delivery_man_identity_number'.tr);
    }else if(authController.pickedImage == null) {
      showCustomSnackBar('upload_delivery_man_image'.tr);
    }else if(authController.vehicleIndex!-1 == -1) {
      showCustomSnackBar('please_select_vehicle_for_the_deliveryman'.tr);
    }else {
      authController.registerDeliveryMan(DeliveryManBody(
        fName: fName, lName: lName, password: password, phone: numberWithCountryCode, email: email,
        identityNumber: identityNumber, identityType: authController.identityTypeList[authController.identityTypeIndex],
        earning: authController.dmTypeIndex == 0 ? '1' : '0', zoneId: authController.zoneList![authController.selectedZoneIndex!].id.toString(),
        vehicleId: authController.vehicles![authController.vehicleIndex! - 1].id.toString(),
      ));
    }
  }
}

