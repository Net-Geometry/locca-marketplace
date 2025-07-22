import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/models/response_model.dart';
import 'package:sixam_mart/common/widgets/custom_text_field.dart';
import 'package:sixam_mart/features/auth/controllers/auth_controller.dart';
import 'package:sixam_mart/features/auth/controllers/store_registration_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';


class NadiVerificationWidget extends StatefulWidget {
  final TextEditingController nadiController;


  const NadiVerificationWidget({
    super.key,
    required this.nadiController,
  });

  @override
  _NadiVerificationWidgetState createState() => _NadiVerificationWidgetState();
}

class _NadiVerificationWidgetState extends State<NadiVerificationWidget> {
  Future<ResponseModel?>? _nadiVerificationFuture;
  bool _isLoading = false;

  void _verifyNadiNumber(StoreRegistrationController storeRegController) {
    setState(() {
      _isLoading = true;
      _nadiVerificationFuture = storeRegController.nadiVerifyNumber(widget.nadiController.text);
    });

    _nadiVerificationFuture?.then((response) {
      setState(() {
        _isLoading = false;
      });
      if (response != null && response.isSuccess) {
        storeRegController.setNadiVerifiedNumber(widget.nadiController.text);
      }else{
        storeRegController.setNadiVerifiedNumber(null);
      }
    }).catchError((error) {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreRegistrationController>(builder: (storeRegController) {
      return Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeSmall,
          vertical: Dimensions.paddingSizeDefault,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('nadi_verification'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge)),
            const SizedBox(height: Dimensions.paddingSizeDefault),

            CustomTextField(
              onChanged: (value) {
                storeRegController.setNadiVerifiedNumber(null);
                setState(() {
                  _nadiVerificationFuture = null;
                  _isLoading = false;
                });
              },
              suffixChild: InkWell(
                onTap: _isLoading ? null : () => _verifyNadiNumber(storeRegController),
                child: Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: _isLoading
                      ? const SizedBox(height: 12, width: 12, child: CircularProgressIndicator(strokeWidth: 2))
                      : Icon(
                    Icons.send,
                    color: Theme.of(context).primaryColor,
                    size: 20,
                  ),
                ),
              ),
              hintText: 'enter_nadi_member_number'.tr,
              labelText: 'member_number'.tr,
              controller: widget.nadiController,
              inputAction: TextInputAction.done,
              inputType: TextInputType.number,
              required: true,
              validator: (value) => value!.isEmpty ? 'enter_nadi_member_number'.tr : null,
            ),
            const SizedBox(height: Dimensions.paddingSizeSmall),

            if(_nadiVerificationFuture != null) FutureBuilder<ResponseModel?>(
              future: _nadiVerificationFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Row(
                    children: [
                      Text('${'verifying_nadi_number'.tr}...', style: TextStyle(color: Colors.blue)),
                    ],
                  );
                } else if (snapshot.hasData) {
                  final response = snapshot.data!;
                  return Row(
                    children: [
                      Icon(
                        response.isSuccess ? Icons.check_circle : Icons.error,
                        color: response.isSuccess ? Colors.green : Colors.red,
                        size: 20,
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      Text(
                        response.message ?? '',
                        style: TextStyle(color: response.isSuccess ? Colors.green : Colors.red),
                      ),
                    ],
                  );
                } else if (snapshot.hasError) {
                  return Row(
                    children: [
                      const Icon(Icons.error, color: Colors.red, size: 20),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      Text(snapshot.data?.message ?? '', style: const TextStyle(color: Colors.red)),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      );
    });
  }
}