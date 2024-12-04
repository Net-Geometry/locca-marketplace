import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/last_and_popular_search_model.dart';

import '../../../util/dimensions.dart';
import '../../../util/styles.dart';
import '../texi_module_repository/last_and_popular_search_repository.dart';

class SearchVehicleScreen extends StatelessWidget {
  final LastSearchModel lastSearchModel;
  final PopularSearchModel popularSearchModel;

  const SearchVehicleScreen({super.key, required this.lastSearchModel, required this.popularSearchModel});

  @override
  Widget build(BuildContext context) {
    final lastSearch = LastSearchRepository().getLastSearch();
    final popularSearch = PopularSearchRepository().getPopularSearch();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back_ios, size: Dimensions.fontSizeLarge), onPressed: () {}),
        title: Text('Search', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
        child: Column(children: [

          TextField(
            cursorHeight: Dimensions.paddingSizeLarge,
            autofocus: false,
            // controller: TextEditingController(),
            decoration: InputDecoration(
              hintText: "Type here to search Vehicle",
              hintStyle: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault, color: Colors.grey.shade500),
              suffixIcon: Icon(Icons.arrow_forward, color: Theme.of(context).primaryColor, size: Dimensions.fontSizeExtraLarge),
              contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: Dimensions.paddingSizeSmall),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), borderSide: const BorderSide(color: Colors.grey, width: 1.5)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), borderSide: const BorderSide(color: Colors.grey, width: 1)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall), borderSide: BorderSide(color: Colors.grey.shade400, width: 1)),
            ),
          ),

          //last search
          Container(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
            child: Column(children: [

              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                Text('Last Search', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

                TextButton(
                  onPressed: () {},
                  child: Text('Clear All', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: Colors.redAccent)),
                )
              ]),

              ListView.builder(itemCount: lastSearch.length, shrinkWrap: true,
                itemBuilder: (context, index) {
                return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Row(children: [

                    Icon(Icons.search, size: Dimensions.fontSizeLarge, color: Colors.grey),
                    const SizedBox(width: 7),

                    Text(lastSearch[index].carName, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall))
                  ]),

                  IconButton(onPressed: () {}, icon: Icon(Icons.close, size: Dimensions.fontSizeLarge),)
                ]);
                },
              ),
              const SizedBox(height: Dimensions.paddingSizeExtraSmall),

              Align(alignment: Alignment.topLeft,
                child: Text('Popular Search', style: robotoBold.copyWith(fontSize: 14)),
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault)
            ]),
          ),

          //popular search
          Wrap(spacing: 8, runSpacing:Dimensions.paddingSizeSmall,
            direction: Axis.horizontal,
            children: List.generate(popularSearch.length, (index) => Container(
              height: Dimensions.paddingSizeExtremeLarge,
              padding: const EdgeInsets.only(right: Dimensions.paddingSizeSmall, left: Dimensions.paddingSizeSmall, top: Dimensions.paddingSizeExtraSmall),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), color: const Color(0xFFF2F2F2)),
              child: Text(popularSearch[index].carName,
                style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall, color: const Color(0xFF313F38)),
              ),
            )),
          ),

          //Search Suggestion
          Container(padding: const EdgeInsets.only(right: Dimensions.paddingSizeDefault, left: Dimensions.paddingSizeDefault, top: Dimensions.paddingSizeExtraLarge),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Search Suggestions', style: robotoBold.copyWith(fontSize: Dimensions.fontSizeDefault)),

              ListView.builder(
                itemCount: lastSearch.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Row(children: [

                      Icon(Icons.search, size: Dimensions.fontSizeLarge, color: Colors.grey),
                      const SizedBox(width: 7),

                      Text(lastSearch[index].carName, style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall))
                    ]),

                    IconButton(onPressed: () {}, icon: Icon(Icons.arrow_forward, size: Dimensions.fontSizeLarge))
                  ]);
                },
              )
            ])
          )
        ]),
      ),
    );
  }
}