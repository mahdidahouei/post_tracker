import 'tracking_items_list_by_date.dart';

class TrackingInfoItem {
  final String title;
  final String content;

  TrackingInfoItem({required this.title, required this.content});

  factory TrackingInfoItem.fromJson(Map<String, dynamic> json) {
    return TrackingInfoItem(
      title: json['title'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'content': content,
    };
  }
}

class TrackingDataResult {
  final String trackingNumber;
  final List<TrackingItemsListByDate> result;
  final String? editedName;
  final String? postman;
  final List<TrackingInfoItem> packageInfo;
  final List<TrackingInfoItem> priceDetails;
  final DateTime? lastTrackedAt;

  TrackingDataResult({
    required this.result,
    required this.trackingNumber,
    this.editedName,
    this.postman,
    required this.packageInfo,
    required this.priceDetails,
    DateTime? lastTrackedAt,
  }) : lastTrackedAt = lastTrackedAt ?? DateTime.now();

  String? get trackingFullName {
    if (editedName != null && editedName!.trim().isNotEmpty) {
      return editedName!;
    }

    String packageContent = "";
    String receiverName = "";

    for (var trackingInfoItem in packageInfo) {
      if (trackingInfoItem.title.contains("محتویات مرسوله")) {
        packageContent = trackingInfoItem.content;
      }
      if (trackingInfoItem.title.contains("نام گیرنده")) {
        receiverName = trackingInfoItem.content;
      }
      if (packageContent.isNotEmpty && receiverName.isNotEmpty) {
        break;
      }
    }
    return "$packageContent $receiverName".trim();
  }

  factory TrackingDataResult.fromJson(Map<String, dynamic> json) {
    return TrackingDataResult(
      trackingNumber: json['trackingNumber'],
      result: (json['result'] as List)
          .map((e) => TrackingItemsListByDate.fromJson(e))
          .toList(),
      editedName: json['editedName'],
      postman: json['postman'],
      packageInfo: (json['packageInfo'] as List)
          .map((e) => TrackingInfoItem.fromJson(e))
          .toList(),
      priceDetails: (json['priceDetails'] as List)
          .map((e) => TrackingInfoItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'trackingNumber': trackingNumber,
      'result': result.map((e) => e.toJson()).toList(),
      'editedName': editedName,
      'postman': postman,
      'packageInfo': packageInfo.map((e) => e.toJson()).toList(),
      'priceDetails': priceDetails.map((e) => e.toJson()).toList(),
    };
  }
}
