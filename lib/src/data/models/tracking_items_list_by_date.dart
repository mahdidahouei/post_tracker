import 'tracking_item.dart';

class TrackingItemsListByDate {
  final String date;
  final List<TrackingItem> trackingData;

  TrackingItemsListByDate(this.date, this.trackingData);

  factory TrackingItemsListByDate.fromJson(Map<String, dynamic> json) {
    return TrackingItemsListByDate(
      json['date'],
      (json['trackingData'] as List)
          .map((e) => TrackingItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'trackingData': trackingData.map((e) => e.toJson()).toList(),
    };
  }
}
