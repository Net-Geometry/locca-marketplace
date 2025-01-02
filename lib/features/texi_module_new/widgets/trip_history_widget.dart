import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';

import '../common/widgets/headers_title_widget.dart';
import 'trip_history_card.dart';
import '../texi_module_repository/trip_history_repository_new.dart';

class TripHistoryWidget extends StatelessWidget {
  const TripHistoryWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final tripHistoryNew = TripHistoryRepositoryNew().getTripHistoryModel();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, children: [

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: HeadersTitleWidget(title: 'trip_history'.tr, onSeeAllPressed: (){}),
        ),
        const SizedBox(height: 10),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: tripHistoryNew.length,
          itemBuilder: (context, index) {
            return TripHistoryCard(tripHistoryModelNew: tripHistoryNew[index]);
          },
        )]
    );
  }
}
