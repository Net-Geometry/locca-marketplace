import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/controller/auth_controller.dart';
import 'package:sixam_mart/controller/splash_controller.dart';
import 'package:sixam_mart/data/model/body/store_body.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/view/base/custom_app_bar.dart';
import 'package:sixam_mart/view/base/custom_button.dart';
import 'package:sixam_mart/view/base/custom_snackbar.dart';
import 'package:sixam_mart/view/base/custom_text_field.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/base/menu_drawer.dart';
import 'package:sixam_mart/view/screens/auth/widget/custom_time_picker.dart';
import 'package:sixam_mart/view/screens/auth/widget/pass_view.dart';
import 'package:sixam_mart/view/screens/auth/widget/select_location_view.dart';

class StoreRegistrationScreen extends StatefulWidget {
  const StoreRegistrationScreen({Key? key}) : super(key: key);

  @override
  State<StoreRegistrationScreen> createState() => _StoreRegistrationScreenState();
}

class _StoreRegistrationScreenState extends State<StoreRegistrationScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _vatController = TextEditingController();
  final TextEditingController _fNameController = TextEditingController();
  final TextEditingController _lNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _addressFocus = FocusNode();
  final FocusNode _vatFocus = FocusNode();
  final FocusNode _fNameFocus = FocusNode();
  final FocusNode _lNameFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmPasswordFocus = FocusNode();

  String? _countryDialCode;
  bool firstTime = true;

  @override
  void initState() {
    super.initState();

    _countryDialCode = CountryCode.fromCountryCode(Get.find<SplashController>().configModel!.country!).dialCode;
    Get.find<AuthController>().storeStatusChange(0.4, isUpdate: false);
    Get.find<AuthController>().getZoneList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'store_registration'.tr, onBackPressed: (){
        if(Get.find<AuthController>().dmStatus == 0.4 && firstTime){
          Get.find<AuthController>().storeStatusChange(0.4);
          firstTime = false;
        }else{
          Get.back();
        }
      }),
      endDrawer: const MenuDrawer(),endDrawerEnableOpenDragGesture: false,
      body: GetBuilder<AuthController>(builder: (authController) {
        if(authController.storeAddress != null){
          _addressController.text = authController.storeAddress.toString();
        }

          return Column(children: [

            ResponsiveHelper.isDesktop(context) ? const SizedBox() : Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge, vertical:  Dimensions.paddingSizeSmall),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  authController.storeStatus == 0.4 ? 'provide_store_information_to_proceed_next'.tr : 'provide_owner_information_to_confirm'.tr,
                  style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).hintColor),
                ),

                const SizedBox(height: Dimensions.paddingSizeSmall),

                LinearProgressIndicator(
                  backgroundColor: Theme.of(context).disabledColor, minHeight: 2,
                  value: authController.storeStatus,
                ),
              ]),
            ),

            Expanded(
              child: SingleChildScrollView(
                  padding: ResponsiveHelper.isDesktop(context) ? EdgeInsets.zero : const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeDefault),
                  child: FooterView(
                    child: SizedBox(width: Dimensions.webMaxWidth, child: ResponsiveHelper.isDesktop(context) ? webView(authController) : Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [

                      Visibility(
                        visible: authController.storeStatus == 0.4,
                        child: Column(children: [

                          Row(children: [
                            Expanded(flex: 4, child:  Align(alignment: Alignment.center, child: Stack(children: [
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  child: authController.pickedLogo != null ? GetPlatform.isWeb ? Image.network(
                                    authController.pickedLogo!.path, width: 150, height: 120, fit: BoxFit.cover,
                                  ) : Image.file(
                                    File(authController.pickedLogo!.path), width: 150, height: 120, fit: BoxFit.cover,
                                  ) : SizedBox(
                                    width: 150, height: 120,
                                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                                      Icon(Icons.camera_alt, size: 38, color: Theme.of(context).disabledColor),
                                      const SizedBox(height: Dimensions.paddingSizeSmall),

                                      Text(
                                        'upload_store_logo'.tr,
                                        style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center,
                                      ),
                                    ]),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0, right: 0, top: 0, left: 0,
                                child: InkWell(
                                  onTap: () => authController.pickImage(true, false),
                                  child: DottedBorder(
                                    color: Theme.of(context).primaryColor,
                                    strokeWidth: 1,
                                    strokeCap: StrokeCap.butt,
                                    dashPattern: const [5, 5],
                                    padding: const EdgeInsets.all(0),
                                    borderType: BorderType.RRect,
                                    radius: const Radius.circular(Dimensions.radiusDefault),
                                    child: Center(
                                      child: Visibility(
                                        visible: authController.pickedLogo != null,
                                        child: Container(
                                          padding: const EdgeInsets.all(25),
                                          decoration: BoxDecoration(
                                            border: Border.all(width: 2, color: Colors.white),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(Icons.camera_alt, color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ])),),
                            const SizedBox(width: Dimensions.paddingSizeSmall),

                            Expanded(flex: 6, child: Stack(children: [
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                                  child: authController.pickedCover != null ? GetPlatform.isWeb ? Image.network(
                                    authController.pickedCover!.path, width: context.width, height: 120, fit: BoxFit.cover,
                                  ) : Image.file(
                                    File(authController.pickedCover!.path), width: context.width, height: 120, fit: BoxFit.cover,
                                  ) : SizedBox(
                                    width: context.width, height: 120,
                                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                                      Icon(Icons.camera_alt, size: 38, color: Theme.of(context).disabledColor),
                                      const SizedBox(height: Dimensions.paddingSizeSmall),

                                      Text(
                                        'upload_store_cover'.tr,
                                        style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center,
                                      ),
                                    ]),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0, right: 0, top: 0, left: 0,
                                child: InkWell(
                                  onTap: () => authController.pickImage(false, false),
                                  child: DottedBorder(
                                    color: Theme.of(context).primaryColor,
                                    strokeWidth: 1,
                                    strokeCap: StrokeCap.butt,
                                    dashPattern: const [5, 5],
                                    padding: const EdgeInsets.all(0),
                                    borderType: BorderType.RRect,
                                    radius: const Radius.circular(Dimensions.radiusDefault),
                                    child: Center(
                                      child: Visibility(
                                        visible: authController.pickedCover != null,
                                        child: Container(
                                          padding: const EdgeInsets.all(25),
                                          decoration: BoxDecoration(
                                            border: Border.all(width: 3, color: Colors.white),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(Icons.camera_alt, color: Colors.white, size: 50),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ]),),
                          ]),
                          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                          CustomTextField(
                            titleText: 'store_name'.tr,
                            controller: _nameController,
                            focusNode: _nameFocus,
                            nextFocus: _addressFocus,
                            inputType: TextInputType.name,
                            capitalization: TextCapitalization.words,
                          ),
                          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                          authController.zoneList != null ? const SelectLocationView(fromView: true) : const Center(child: CircularProgressIndicator()),
                          const SizedBox(height: Dimensions.paddingSizeLarge),

                          CustomTextField(
                            titleText: 'store_address'.tr,
                            controller: _addressController,
                            focusNode: _addressFocus,
                            nextFocus: _vatFocus,
                            inputType: TextInputType.text,
                            capitalization: TextCapitalization.sentences,
                            maxLines: 3,
                          ),
                          const SizedBox(height: Dimensions.paddingSizeLarge),

                          CustomTextField(
                            titleText: 'vat_tax'.tr,
                            controller: _vatController,
                            focusNode: _vatFocus,
                            inputAction: TextInputAction.done,
                            inputType: TextInputType.number,
                            isAmount: true,
                          ),
                          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                          InkWell(
                            onTap: () {
                              Get.dialog(const CustomTimePicker());
                            },
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                border: Border.all(color: Theme.of(context).primaryColor, width: 0.5),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                              child: Row(children: [
                                Expanded(child: Text(
                                  '${authController.storeMinTime} : ${authController.storeMaxTime} ${authController.storeTimeUnit}',
                                  style: robotoMedium,
                                )),
                                Icon(Icons.access_time_filled, color: Theme.of(context).primaryColor,)
                              ]),
                            ),
                          )

                        ]),
                      ),

                      Visibility(
                        visible: authController.storeStatus != 0.4,
                        child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [

                          Row(children: [
                            Expanded(child: CustomTextField(
                              titleText: 'first_name'.tr,
                              controller: _fNameController,
                              focusNode: _fNameFocus,
                              nextFocus: _lNameFocus,
                              inputType: TextInputType.name,
                              capitalization: TextCapitalization.words,
                            )),
                            const SizedBox(width: Dimensions.paddingSizeSmall),

                            Expanded(child: CustomTextField(
                              titleText: 'last_name'.tr,
                              controller: _lNameController,
                              focusNode: _lNameFocus,
                              nextFocus: _phoneFocus,
                              inputType: TextInputType.name,
                              capitalization: TextCapitalization.words,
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
                                focusNode: _phoneFocus,
                                nextFocus: _emailFocus,
                                inputType: TextInputType.phone,
                                showBorder: false,
                              )),
                            ]),
                          ),
                          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                          CustomTextField(
                            titleText: 'email'.tr,
                            controller: _emailController,
                            focusNode: _emailFocus,
                            nextFocus: _passwordFocus,
                            inputType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                          CustomTextField(
                            titleText: 'password'.tr,
                            controller: _passwordController,
                            focusNode: _passwordFocus,
                            nextFocus: _confirmPasswordFocus,
                            inputType: TextInputType.visiblePassword,
                            isPassword: true,
                            onChanged: (value){
                              authController.validPassCheck(value);
                            },
                          ),
                          const PassView(),

                          const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                          CustomTextField(
                            titleText: 'confirm_password'.tr,
                            controller: _confirmPasswordController,
                            focusNode: _confirmPasswordFocus,
                            inputType: TextInputType.visiblePassword,
                            inputAction: TextInputAction.done,
                            isPassword: true,
                          ),

                        ]),
                      ),

                      const SizedBox(height: Dimensions.paddingSizeLarge),

                    ])),
                  ),
                ),
            ),

            (ResponsiveHelper.isDesktop(context) || ResponsiveHelper.isWeb()) ? const SizedBox() : buttonView(),
          ]);
        }
      ),
    );
  }

  Widget webView(AuthController authController){
    return Column(children: [
      Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 300]!, spreadRadius: 1, blurRadius: 5)],
          ),
          padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
          margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
          child: Column(children: [

            Row(children: [
              const Icon(Icons.person),
              Text('general_information'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall))
            ]),
            const Divider(),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            Row(children: [
              Expanded(child: Column(children: [
                CustomTextField(
                  titleText: 'store_name'.tr,
                  controller: _nameController,
                  focusNode: _nameFocus,
                  nextFocus: _addressFocus,
                  inputType: TextInputType.name,
                  capitalization: TextCapitalization.words,
                  showTitle: true,
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),

                Row(children: [
                  Expanded(child: CustomTextField(
                    titleText: 'vat_tax'.tr,
                    controller: _vatController,
                    focusNode: _vatFocus,
                    inputAction: TextInputAction.done,
                    inputType: TextInputType.number,
                    isAmount: true,
                    showTitle: true,
                  )),
                  const SizedBox(width: Dimensions.paddingSizeDefault),

                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('delivery_time'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
                    const SizedBox(height: Dimensions.paddingSizeDefault),

                    InkWell(
                        onTap: () {
                          Get.dialog(const CustomTimePicker());
                        },
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                            border: Border.all(color: Theme.of(context).primaryColor, width: 0.5),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                          child: Row(children: [
                            Expanded(child: Text(
                              '${authController.storeMinTime} : ${authController.storeMaxTime} ${authController.storeTimeUnit}',
                              style: robotoMedium,
                            )),
                            Icon(Icons.access_time_filled, color: Theme.of(context).primaryColor,)
                          ]),
                        ),
                      ),
                  ])),
                ]),
              ])),

              Expanded(child:  Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(flex: 4, child:  Align(alignment: Alignment.center, child: Stack(children: [
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      child: authController.pickedLogo != null ? GetPlatform.isWeb ? Image.network(
                        authController.pickedLogo!.path, width: 150, height: 120, fit: BoxFit.cover,
                      ) : Image.file(
                        File(authController.pickedLogo!.path), width: 150, height: 120, fit: BoxFit.cover,
                      ) : SizedBox(
                        width: 150, height: 120,
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                          Icon(Icons.camera_alt, size: 38, color: Theme.of(context).disabledColor),
                          const SizedBox(height: Dimensions.paddingSizeSmall),

                          Text(
                            'upload_store_logo'.tr,
                            style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center,
                          ),
                        ]),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0, right: 0, top: 0, left: 0,
                    child: InkWell(
                      onTap: () => authController.pickImage(true, false),
                      child: DottedBorder(
                        color: Theme.of(context).primaryColor,
                        strokeWidth: 1,
                        strokeCap: StrokeCap.butt,
                        dashPattern: const [5, 5],
                        padding: const EdgeInsets.all(0),
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(Dimensions.radiusDefault),
                        child: Center(
                          child: Visibility(
                            visible: authController.pickedLogo != null,
                            child: Container(
                              padding: const EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                border: Border.all(width: 2, color: Colors.white),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.camera_alt, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ])),),
                const SizedBox(width: Dimensions.paddingSizeSmall),

                Expanded(flex: 6, child: Stack(children: [
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                      child: authController.pickedCover != null ? GetPlatform.isWeb ? Image.network(
                        authController.pickedCover!.path, width: context.width, height: 120, fit: BoxFit.cover,
                      ) : Image.file(
                        File(authController.pickedCover!.path), width: context.width, height: 120, fit: BoxFit.cover,
                      ) : SizedBox(
                        width: context.width, height: 120,
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

                          Icon(Icons.camera_alt, size: 38, color: Theme.of(context).disabledColor),
                          const SizedBox(height: Dimensions.paddingSizeSmall),

                          Text(
                            'upload_store_cover'.tr,
                            style: robotoMedium.copyWith(color: Theme.of(context).disabledColor), textAlign: TextAlign.center,
                          ),
                        ]),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0, right: 0, top: 0, left: 0,
                    child: InkWell(
                      onTap: () => authController.pickImage(false, false),
                      child: DottedBorder(
                        color: Theme.of(context).primaryColor,
                        strokeWidth: 1,
                        strokeCap: StrokeCap.butt,
                        dashPattern: const [5, 5],
                        padding: const EdgeInsets.all(0),
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(Dimensions.radiusDefault),
                        child: Center(
                          child: Visibility(
                            visible: authController.pickedCover != null,
                            child: Container(
                              padding: const EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                border: Border.all(width: 3, color: Colors.white),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.camera_alt, color: Colors.white, size: 50),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ]),),
              ]),),

            ]),

            const SizedBox(height: Dimensions.paddingSizeLarge),

            authController.zoneList != null ? const SelectLocationView(fromView: true) : const Center(child: CircularProgressIndicator()),
            const SizedBox(height: Dimensions.paddingSizeLarge),

            CustomTextField(
              titleText: 'store_address'.tr,
              controller: _addressController,
              focusNode: _addressFocus,
              nextFocus: _vatFocus,
              inputType: TextInputType.text,
              capitalization: TextCapitalization.sentences,
              maxLines: 3,
              showTitle: ResponsiveHelper.isDesktop(context),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
          ]),
        ),

      Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 300]!, spreadRadius: 1, blurRadius: 5)],
        ),
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
        child: Column(children: [
          Row(children: [
            const Icon(Icons.person),
            Text('owner_information'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall))
          ]),
          const Divider(),
          const SizedBox(height: Dimensions.paddingSizeLarge),

          Row(children: [
            Expanded(child: CustomTextField(
              titleText: 'first_name'.tr,
              controller: _fNameController,
              focusNode: _fNameFocus,
              nextFocus: _lNameFocus,
              inputType: TextInputType.name,
              capitalization: TextCapitalization.words,
              showTitle: ResponsiveHelper.isDesktop(context),
            )),
            const SizedBox(width: Dimensions.paddingSizeSmall),

            Expanded(child: CustomTextField(
              titleText: 'last_name'.tr,
              controller: _lNameController,
              focusNode: _lNameFocus,
              nextFocus: _phoneFocus,
              inputType: TextInputType.name,
              capitalization: TextCapitalization.words,
              showTitle: ResponsiveHelper.isDesktop(context),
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
                      focusNode: _phoneFocus,
                      nextFocus: _emailFocus,
                      inputType: TextInputType.phone,
                      showBorder: false,
                    )),
                  ]),
                ),
              ],
            )),

          ]),
          const SizedBox(height: Dimensions.paddingSizeLarge),

        ]),
      ),

      Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
          boxShadow: [BoxShadow(color: Colors.grey[Get.isDarkMode ? 700 : 300]!, spreadRadius: 1, blurRadius: 5)],
        ),
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
        child: Column(children: [
          Row(children: [
            const Icon(Icons.lock),
            Text('login_info'.tr, style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall))
          ]),
          const Divider(),
          const SizedBox(height: Dimensions.paddingSizeLarge),

          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: CustomTextField(
                titleText: 'email'.tr,
                controller: _emailController,
                focusNode: _emailFocus,
                nextFocus: _passwordFocus,
                inputType: TextInputType.emailAddress,
                showTitle: ResponsiveHelper.isDesktop(context),
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeSmall),

            Expanded(
              child: Column(
                children: [
                  CustomTextField(
                    titleText: 'password'.tr,
                    controller: _passwordController,
                    focusNode: _passwordFocus,
                    nextFocus: _confirmPasswordFocus,
                    inputType: TextInputType.visiblePassword,
                    isPassword: true,
                    onChanged: (value){
                      authController.validPassCheck(value);
                    },
                    showTitle: ResponsiveHelper.isDesktop(context),
                  ),

                  const PassView(),
                ],
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeSmall),

            Expanded(child: CustomTextField(
              titleText: 'confirm_password'.tr,
              controller: _confirmPasswordController,
              focusNode: _confirmPasswordFocus,
              inputType: TextInputType.visiblePassword,
              inputAction: TextInputAction.done,
              isPassword: true,
              showTitle: ResponsiveHelper.isDesktop(context),
            )),


          ]),
          const SizedBox(height: Dimensions.paddingSizeLarge),
        ]),
      ),

      buttonView(),
    ]);
  }

  Widget buttonView(){
    return GetBuilder<AuthController>(builder: (authController){
      return !authController.isLoading ? CustomButton(
        margin: EdgeInsets.all((ResponsiveHelper.isDesktop(context) || ResponsiveHelper.isWeb()) ? 0 : Dimensions.paddingSizeSmall),
        buttonText: authController.storeStatus == 0.4 && !ResponsiveHelper.isDesktop(context) ? 'next'.tr : 'submit'.tr,
        onPressed: () {
          String name = _nameController.text.trim();
          String address = _addressController.text.trim();
          String vat = _vatController.text.trim();
          String minTime = authController.storeMinTime;
          String maxTime = authController.storeMaxTime;
          String fName = _fNameController.text.trim();
          String lName = _lNameController.text.trim();
          String phone = _phoneController.text.trim();
          String email = _emailController.text.trim();
          String password = _passwordController.text.trim();
          String confirmPassword = _confirmPasswordController.text.trim();
          bool valid = false;
          try {
            double.parse(maxTime);
            double.parse(minTime);
            valid = true;
          } on FormatException {
            valid = false;
          }

          if(authController.storeStatus == 0.4 && !ResponsiveHelper.isDesktop(context)){
            if(name.isEmpty) {
              showCustomSnackBar('enter_store_name'.tr);
            }else if(address.isEmpty) {
              showCustomSnackBar('enter_store_address'.tr);
            }else if(vat.isEmpty) {
              showCustomSnackBar('enter_vat_amount'.tr);
            }else if(minTime.isEmpty) {
              showCustomSnackBar('enter_minimum_delivery_time'.tr);
            }else if(maxTime.isEmpty) {
              showCustomSnackBar('enter_maximum_delivery_time'.tr);
            }else if(!valid) {
              showCustomSnackBar('please_enter_the_max_min_delivery_time'.tr);
            }else if(valid && double.parse(minTime) > double.parse(maxTime)) {
              showCustomSnackBar('maximum_delivery_time_can_not_be_smaller_then_minimum_delivery_time'.tr);
            }else if(authController.pickedLogo == null) {
              showCustomSnackBar('select_store_logo'.tr);
            }else if(authController.pickedCover == null) {
              showCustomSnackBar('select_store_cover_photo'.tr);
            }else if(authController.restaurantLocation == null) {
              showCustomSnackBar('set_store_location'.tr);
            }else{
              authController.storeStatusChange(0.8);
              firstTime = true;
            }
          }else{
            if(ResponsiveHelper.isDesktop(context)){
              if(name.isEmpty) {
                showCustomSnackBar('enter_store_name'.tr);
              }else if(address.isEmpty) {
                showCustomSnackBar('enter_store_address'.tr);
              }else if(vat.isEmpty) {
                showCustomSnackBar('enter_vat_amount'.tr);
              }else if(minTime.isEmpty) {
                showCustomSnackBar('enter_minimum_delivery_time'.tr);
              }else if(maxTime.isEmpty) {
                showCustomSnackBar('enter_maximum_delivery_time'.tr);
              }else if(!valid) {
                showCustomSnackBar('please_enter_the_max_min_delivery_time'.tr);
              }else if(valid && double.parse(minTime) > double.parse(maxTime)) {
                showCustomSnackBar('maximum_delivery_time_can_not_be_smaller_then_minimum_delivery_time'.tr);
              }else if(authController.pickedLogo == null) {
                showCustomSnackBar('select_store_logo'.tr);
              }else if(authController.pickedCover == null) {
                showCustomSnackBar('select_store_cover_photo'.tr);
              }else if(authController.restaurantLocation == null) {
                showCustomSnackBar('set_store_location'.tr);
              }
            }
            if(fName.isEmpty) {
              showCustomSnackBar('enter_your_first_name'.tr);
            }else if(lName.isEmpty) {
              showCustomSnackBar('enter_your_last_name'.tr);
            }else if(phone.isEmpty) {
              showCustomSnackBar('enter_phone_number'.tr);
            }else if(email.isEmpty) {
              showCustomSnackBar('enter_email_address'.tr);
            }else if(!GetUtils.isEmail(email)) {
              showCustomSnackBar('enter_a_valid_email_address'.tr);
            }else if(password.isEmpty) {
              showCustomSnackBar('enter_password'.tr);
            }else if(password.length < 6) {
              showCustomSnackBar('password_should_be'.tr);
            }else if(password != confirmPassword) {
              showCustomSnackBar('confirm_password_does_not_matched'.tr);
            }else {
              authController.registerStore(StoreBody(
                storeName: name, storeAddress: address, tax: vat, minDeliveryTime: minTime,
                maxDeliveryTime: maxTime, lat: authController.restaurantLocation!.latitude.toString(), email: email,
                lng: authController.restaurantLocation!.longitude.toString(), fName: fName, lName: lName, phone: phone,
                password: password, zoneId: authController.zoneList![authController.selectedZoneIndex!].id.toString(),
                moduleId: authController.moduleList![authController.selectedModuleIndex!].id.toString(),
                deliveryTimeType: authController.storeTimeUnit,
              ));
            }
          }

        },
      ) : const Center(child: CircularProgressIndicator());
    });
  }
}
