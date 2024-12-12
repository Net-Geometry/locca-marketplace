import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/custom_ink_well.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';

import '../texi_module_repository/last_and_popular_search_repository.dart';

class SearchVehicleScreen extends StatefulWidget {

  const SearchVehicleScreen({super.key});

  @override
  State<SearchVehicleScreen> createState() => _SearchVehicleScreenState();
}

class _SearchVehicleScreenState extends State<SearchVehicleScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final lastSearch = LastSearchRepository().getLastSearch();
    final popularSearch = PopularSearchRepository().getPopularSearch();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBar(title: 'search'.tr),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
        child: Column(children: [

          Padding(
            padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeLarge),
            child: TextField(
              cursorHeight: Dimensions.paddingSizeLarge,
              autofocus: false,
              controller: searchController,
              decoration: InputDecoration(
                hintText: "type_here_to_search_vehicle".tr,
                hintStyle: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500),
                suffixIcon: IconButton(
                  onPressed: () {
                    Get.back(result: searchController.text);
                  },
                  icon: Icon(Icons.arrow_forward, color: Theme.of(context).primaryColor, size: Dimensions.fontSizeExtraLarge),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: Dimensions.paddingSizeSmall),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), borderSide: const BorderSide(color: Colors.grey, width: 1.5)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), borderSide: const BorderSide(color: Colors.grey, width: 1)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), borderSide: BorderSide(color: Colors.grey.shade400, width: 1)),
              ),
              onChanged: (v) {
                setState(() {});
              },
            ),
          ),

          //last search
          searchController.text.isEmpty ? Container(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              boxShadow: [BoxShadow(color: Theme.of(context).disabledColor.withOpacity(0.2), blurRadius: 10)],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('last_search'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                TextButton(
                  onPressed: () {},
                  child: Text('clear_all'.tr, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.redAccent)),
                )
              ]),

              ListView.builder(
                itemCount: lastSearch.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Row(children: [

                    Icon(Icons.search, size: Dimensions.fontSizeLarge, color: Colors.grey),
                    const SizedBox(width: 7),

                    InkWell(
                      onTap: () {
                        setState(() {
                          searchController.text = lastSearch[index].carName;
                        });
                      },
                      child: Text(lastSearch[index].carName, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                    )
                  ]),

                  IconButton(onPressed: () {}, icon: Icon(Icons.close, size: Dimensions.fontSizeLarge),)
                ]);
                },
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              Align(alignment: Alignment.topLeft,
                child: Text('popular_search'.tr, style: robotoBold.copyWith(fontSize: 14)),
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              Wrap(
                spacing: 8, runSpacing: Dimensions.paddingSizeSmall,
                direction: Axis.horizontal,
                children: List.generate(popularSearch.length, (index) => CustomInkWell(
                  onTap: () {
                    setState(() {
                      searchController.text = popularSearch[index].carName;
                    });
                  },
                  radius: Dimensions.radiusExtraLarge,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeExtraSmall),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimensions.radiusExtraLarge),
                      color: Theme.of(context).disabledColor.withOpacity(0.3),
                    ),
                    child: Text(popularSearch[index].carName,
                      style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: const Color(0xFF313F38)),
                    ),
                  ),
                )),
              ),

              const SizedBox(height: Dimensions.paddingSizeLarge),

            ]),
          ) : const SizedBox(),

          //Search Suggestion
          searchController.text.isNotEmpty ? Container(
            padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('search_suggestions'.tr, style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

              ListView.builder(
                itemCount: lastSearch.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return CustomInkWell(
                    onTap: () {
                      setState(() {
                        searchController.text = lastSearch[index].carName;
                      });
                    },
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Row(children: [

                        Icon(Icons.search, size: Dimensions.fontSizeLarge, color: Colors.grey),
                        const SizedBox(width: 7),

                        Text(lastSearch[index].carName, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall))
                      ]),

                      IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward, size: Dimensions.fontSizeLarge))
                    ]),
                  );
                },
              ),
            ]),
          ) : const SizedBox(),

        ]),
      ),
    );
  }
}