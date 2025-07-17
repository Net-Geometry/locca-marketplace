import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:sixam_mart/features/address/controllers/address_controller.dart';
import 'package:sixam_mart/features/address/domain/models/ez_parcel_model.dart';
import 'package:sixam_mart/util/styles.dart';

class EasyParcelAddressSection extends StatelessWidget {
  const EasyParcelAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GetBuilder<AddressController>(
      builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'select_country'.tr,
              style: robotoRegular,
            ),
            const SizedBox(height: 8),
            if (controller.isCountryLoading)
              Center(child: Transform.scale(scale: 0.8, child: const CircularProgressIndicator.adaptive()))
            else
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: .2),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: DropdownSearch<EasyParcelCountryModel>(
                  items: controller.ezParcelCountryList ?? [],
                  itemAsString: (country) => country.name ?? 'name_not_found'.tr,
                  selectedItem: controller.selectedCountry,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      border: InputBorder.none,
                      hintText: 'search_select_country'.tr,
                      hintStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ),
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        hintText: 'search_country'.tr,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      ),
                    ),
                    fit: FlexFit.loose,
                  ),
                  onChanged: (country) {
                    if (country != null) {
                      controller.setSelectedCountry(country);
                    }
                  },
                ),
              ),
            const SizedBox(height: 24),
            if (controller.selectedCountry != null) ...[
              Text('select_state'.tr, style: robotoRegular),
              const SizedBox(height: 8),
              if (controller.isStateLoading)
                Center(child: Transform.scale(scale: 0.8, child: const CircularProgressIndicator.adaptive()))
              else
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: .2),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: DropdownSearch<EasyParcelStateModel>(
                    items: controller.ezParcelStateList ?? [],
                    itemAsString: (state) => state.name ?? 'name_not_found'.tr,
                    selectedItem: controller.selectedState,
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        border: InputBorder.none,
                        hintText: 'search_select_state'.tr,
                        hintStyle: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ),
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          hintText: 'search_state'.tr,
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        ),
                      ),
                      fit: FlexFit.loose,
                    ),
                    onChanged: (state) {
                      if (state != null) {
                        controller.setSelectedState(state);
                      }
                    },
                  ),
                ),
              if (controller.selectedCountry != null || controller.selectedState != null) ...[
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    border: Border.all(
                      color: controller.validateEasyParcelAddress() ? theme.colorScheme.primary.withValues(alpha: .15) : theme.colorScheme.error.withValues(alpha: .15),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Icon(
                          controller.validateEasyParcelAddress() ? Icons.check_circle_rounded : Icons.info_outline_rounded,
                          color: controller.validateEasyParcelAddress() ? Colors.green : Colors.orange,
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        if (controller.selectedCountry != null)
                          Text(
                            '${'country'.tr}: ${controller.selectedCountry?.name ?? '-'}',
                            style: theme.textTheme.bodyMedium,
                          ),
                        const SizedBox(width: 16),
                        if (controller.selectedState != null)
                          Text(
                            '${"state".tr}: ${controller.selectedState?.name ?? '-'}',
                            style: theme.textTheme.bodyMedium,
                          ),
                      ]),
                      if (!controller.validateEasyParcelAddress())
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            controller.validationMessage ?? "please_select_valid_country_state".tr,
                            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

              ],
            ],
          ],
        );
      },
    );
  }
}
