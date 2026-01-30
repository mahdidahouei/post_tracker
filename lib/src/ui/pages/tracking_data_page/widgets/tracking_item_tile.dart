import 'package:flutter/material.dart';
import 'package:tracker/src/ui/global/widgets/dismissible_focus.dart';

import '../../../../data/models/tracking_item.dart';
import '../../../global/utils/constants.dart';

class TrackingItemTile extends StatelessWidget {
  static const height = 60.0;

  final TrackingItem itemData;

  const TrackingItemTile({
    super.key,
    required this.itemData,
  });

  @override
  Widget build(BuildContext context) {
    // final localizations = AppLocalizations.of(context)!;

    final themeData = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          dismissFocus(context);
        },
        borderRadius: kMyBorderRadius,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: kMyBorderRadius,
            border: Border.all(
              color: themeData.primaryColor,
              width: 1.0,
            ),
          ),
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            itemData.text.isEmpty ? "  " : itemData.text,
                            style: themeData.textTheme.titleMedium,
                          ),
                          if (itemData.location.trim().isNotEmpty) ...[
                            const SizedBox(
                              height: 8.0,
                            ),
                            Text(
                              itemData.location,
                              style: themeData.textTheme.bodyMedium,
                            )
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                itemData.time.isEmpty ? "  " : itemData.time,
                style: themeData.textTheme.bodySmall,
              ),
              const SizedBox(
                width: 4.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
