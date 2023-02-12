import 'package:sixam_mart/controller/order_controller.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/view/base/footer_view.dart';
import 'package:sixam_mart/view/base/no_data_screen.dart';
import 'package:sixam_mart/view/base/paginated_list_view.dart';
import 'package:sixam_mart/view/screens/order/widget/order_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'trip_history_item.dart';


class TripHistoryList extends StatelessWidget {
  final String type;
  TripHistoryList({@required this.type});

  @override
  Widget build(BuildContext context) {
    List<String> demoList = ['1','2','3'];
    final ScrollController scrollController = ScrollController();

    return Scaffold(
      body: GetBuilder<OrderController>(builder: (orderController) {


        return demoList != null ? demoList.length > 0 ?
        RefreshIndicator(
          onRefresh: () async {

          },
          child: Scrollbar(child: SingleChildScrollView(
            controller: scrollController,
            physics: AlwaysScrollableScrollPhysics(),
            child: FooterView(
              child: SizedBox(
                width: Dimensions.WEB_MAX_WIDTH,
                child: PaginatedListView(
                  scrollController: scrollController,
                  onPaginate: (int offset) {

                  },
                  totalSize: demoList != null ? demoList.length : null,
                  offset: demoList != null ? demoList.length : null,
                  itemView: ListView.builder(
                    padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                    itemCount: 10,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {

                      return InkWell(
                        onTap: () {
                        },
                        child: TripHistoryItem(),
                      );
                    },
                  ),
                ),
              ),
            ),
          )),
        ) : NoDataScreen(text: 'no_order_found'.tr, showFooter: true) : OrderShimmer(orderController: orderController);
      }),
    );
  }
}
