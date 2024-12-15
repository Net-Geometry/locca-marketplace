import 'package:flutter/material.dart';
import 'package:sixam_mart/features/texi_module_new/domain/models/trip_history_model_new.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/images.dart';
import 'package:sixam_mart/util/styles.dart';

class TripHistoryCard extends StatelessWidget {

  final TripHistoryModelNew tripHistoryModelNew;

  const TripHistoryCard({super.key, required this.tripHistoryModelNew});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      padding: const EdgeInsets.only(right: 15, top: 9, bottom: 9),
      margin: const EdgeInsets.only(bottom: 10, right: 18, left: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
      ),
      child: Row(children: [

        Expanded(
          flex: 2,
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Theme.of(context).cardColor, width: 2),
              boxShadow: [BoxShadow(color: Colors.white54.withOpacity(1), blurRadius: 1, offset: const Offset(0.005, 0.005))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(tripHistoryModelNew.image, fit: BoxFit.cover,),
            ),
          ),
        ),
        const SizedBox(width: 10),

          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.only(top: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tripHistoryModelNew.destination,
                    style: robotoMedium.copyWith(fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(tripHistoryModelNew.dateTime, style: robotoRegular.copyWith(fontSize: 11, color: Colors.grey.shade700),),
                  Text('${tripHistoryModelNew.amount} | ${tripHistoryModelNew.duration}', style: robotoRegular.copyWith(fontSize: 12),),
                ],
              ),
            ),
          ),

          Expanded(flex: 1,
            child: Container(padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 7),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
              ),
              child: Image.asset(Images.undoIcon, height: 20, width: 20),
            ),
          )],
      ),
    );
  }
}
