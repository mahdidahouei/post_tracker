import 'package:flutter/material.dart';

import '../../../../data/models/tracking_items_list_by_date.dart';
import '../../../global/utils/constants.dart';
import '../../../global/widgets/my_shadow_box.dart';
import './tracking_item_tile.dart';

class TrackingDay extends StatelessWidget {
  final TrackingItemsListByDate trackingDate;

  const TrackingDay({
    super.key,
    required this.trackingDate,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: MyShadowBox(
        child: Material(
          color: themeData.scaffoldBackgroundColor,
          borderRadius: kMyBorderRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: Row(
                    children: [
                      Text(
                        trackingDate.date,
                        style: themeData.textTheme.labelSmall!.apply(
                          color: themeData.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 16.0,
                ),
                ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 8.0,
                  ),
                  itemBuilder: (context, index) => TrackingItemTile(
                    itemData: trackingDate.trackingData[index],
                  ),
                  itemCount: trackingDate.trackingData.length,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
