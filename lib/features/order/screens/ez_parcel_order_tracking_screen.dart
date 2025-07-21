import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/common/widgets/custom_app_bar.dart';
import 'package:sixam_mart/common/widgets/footer_view.dart';
import 'package:sixam_mart/common/widgets/menu_drawer.dart';
import 'package:sixam_mart/features/order/controllers/order_controller.dart';
import 'package:sixam_mart/features/order/domain/models/ez_parcel_track_response.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';

class EzParcelTrackingScreen extends StatefulWidget {
  final String awbNumber;

  const EzParcelTrackingScreen({super.key, required this.awbNumber});

  @override
  State<EzParcelTrackingScreen> createState() => _EzParcelTrackingScreenState();
}

class _EzParcelTrackingScreenState extends State<EzParcelTrackingScreen> {
  Future<void> _refresh() async {
    await Get.find<OrderController>().trackEzParcelOrder(awbNumber: widget.awbNumber);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = ResponsiveHelper.isDesktop(context);
    final double width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: CustomAppBar(title: 'track_order'.tr),
      endDrawer: const MenuDrawer(),
      endDrawerEnableOpenDragGesture: false,
      body: GetBuilder<OrderController>(
        builder: (controller) {
          if (controller.ezParcelTrackLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.ezParcelTrackResponse == null) {
            return Center(
              child: Text(
                controller.errorMessage ?? 'Failed to load tracking details.',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          final shipment = controller.ezParcelTrackResponse!.result.first;

          shipment.events.sort((a, b) {
            final dateA = DateTime.parse(a.eventDate);
            final dateB = DateTime.parse(b.eventDate);
            return dateB.compareTo(dateA);
          });

          return RefreshIndicator(
            onRefresh: _refresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: FooterView(
                child: Container(
                  margin: isDesktop ? EdgeInsets.symmetric(horizontal: (width - 1170) / 2, vertical: 50) : null,
                  decoration: isDesktop
                      ? BoxDecoration(
                          color: Theme.of(context).canvasColor,
                          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 5, spreadRadius: 1)],
                        )
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShipmentSummaryCard(shipment: shipment),
                        const SizedBox(height: 16),
                        Text(
                          'History',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        ...shipment.events.map((event) => ShipmentEventCard(event: event)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ShipmentSummaryCard extends StatelessWidget {
  final Shipment shipment;

  const ShipmentSummaryCard({super.key, required this.shipment});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SelectableText(
              'AWB: ${shipment.awb}',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sender: ${shipment.sender}',
                  style: theme.textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                Divider(
                  color: Colors.grey.shade300,
                  thickness: 1,
                ),
                Text(
                  'Receiver: ${shipment.receiver}',
                  style: theme.textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Chip(
                  label: Text(
                    shipment.latestStatus,
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green.shade600,
                ),
                Text(
                  'Updated: ${shipment.latestUpdate}',
                  style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShipmentEventCard extends StatelessWidget {
  final ShipmentEvent event;

  const ShipmentEventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue.shade50,
              child: Icon(Icons.local_shipping, color: Colors.blue.shade800, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.status,
                    style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                    overflow: TextOverflow.visible,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${event.eventDate} at ${event.eventTime}',
                    style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    event.location,
                    style: theme.textTheme.bodySmall,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
