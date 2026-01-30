import 'package:flutter/foundation.dart';
import 'package:html/parser.dart' show parse;

import '../../ui/pages/main_page/bloc/tracking_bloc/tracking_bloc.dart';
import '../models/tracking_data_result.dart';
import '../models/tracking_item.dart';
import '../models/tracking_items_list_by_date.dart';

TrackingDataResult extractTrackingData(
    String htmlContent, String trackingNumber) {
  final document = parse(htmlContent);

  List<TrackingInfoItem> packageInfo = [];
  List<TrackingInfoItem> priceDetails = [];
  List<TrackingItemsListByDate> trackingDataList = [];
  String? currentDate;
  List<TrackingItem> currentTrackingData = [];
  bool isPriceDetails = false;

  // Extract package information
  final parcelInfoRows =
      document.querySelectorAll('#pParcelInfo .newrowdatacol');
  for (var row in parcelInfoRows) {
    final titleElements = row.querySelectorAll('.newcolheader');
    final contentElements = row.querySelectorAll('.newcoldata');

    for (int i = 0; i < titleElements.length; i++) {
      final title = titleElements[i].text.trim().replaceAll(":", "").trim();
      final content =
          contentElements.elementAtOrNull(i)?.nodes.firstOrNull?.text?.trim();

      if (title.contains("ریز هزینه")) {
        isPriceDetails = true;
        continue;
      }

      if (title.isNotEmpty && (content?.isNotEmpty ?? false)) {
        if (isPriceDetails) {
          priceDetails.add(TrackingInfoItem(title: title, content: content!));
        } else {
          packageInfo.add(TrackingInfoItem(title: title, content: content!));
        }
      }
    }
  }

  // Extract tracking history
  final pnlResultDiv = document.getElementById('pnlResult');
  if (pnlResultDiv != null) {
    for (final row in pnlResultDiv.querySelectorAll('.row')) {
      if (row.querySelector('.newtdheader') != null) {
        // Header row with the date
        if (currentDate != null) {
          trackingDataList
              .add(TrackingItemsListByDate(currentDate, currentTrackingData));
          currentTrackingData = [];
        }
        currentDate = row.querySelector('.newtdheader')?.text.trim() ?? " ";
      } else if (row.querySelectorAll('.newtddata').length == 4) {
        // Tracking data row
        currentTrackingData.add(TrackingItem(
          number:
              row.querySelector('.newtddata:nth-child(4)')?.text.trim() ?? " ",
          text:
              (row.querySelector('.newtddata:nth-child(1)')?.text.trim() ?? " ")
                  .split("(مشاهده")[0],
          location:
              row.querySelector('.newtddata:nth-child(2)')?.text.trim() ?? " ",
          time:
              row.querySelector('.newtddata:nth-child(3)')?.text.trim() ?? " ",
        ));
      }
    }
  }

  if (currentDate != null) {
    trackingDataList
        .add(TrackingItemsListByDate(currentDate, currentTrackingData));
  }

  // Extract postman name
  final postmanElem = document.getElementById('showuser0');
  String? postmanName;
  if (postmanElem != null) {
    final textCenterDivs = postmanElem.querySelectorAll('div.text-center');
    if (textCenterDivs.isNotEmpty) {
      postmanName = textCenterDivs.last.text.trim();
    }
  }

  final trackingData = TrackingDataResult(
    trackingNumber: trackingNumber,
    postman: postmanName,
    result: trackingDataList,
    packageInfo: packageInfo,
    priceDetails: priceDetails,
    lastTrackedAt: DateTime.now(),
  );

  debugPrint(getPrettyJSONString(trackingData.toJson()));

  return trackingData;
}
