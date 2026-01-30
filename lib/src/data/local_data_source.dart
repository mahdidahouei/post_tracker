import 'dart:async';

import 'package:drift/drift.dart';
import 'package:tracker/logger.dart';

import 'database/database.dart';
import 'models/tracking_data.dart';

class LocalDataSource {
  final AppDatabase db;

  LocalDataSource() : db = AppDatabase();

  Future<void> insertTrackingNumber(TrackingData trackingData) async {
    final previouslySaved = await (db.select(db.trackingNumbers)
          ..where((t) => t.trackingNumber.equals(trackingData.trackingNumber)))
        .get();
    if (previouslySaved.isEmpty) {
      db.trackingNumbers.insertOne(
        TrackingNumbersCompanion.insert(
          name: trackingData.name ?? "",
          trackingNumber: trackingData.trackingNumber,
          updatedAt: Value(DateTime.now()),
        ),
      );
    } else {
      final tableInfo = db.update(db.trackingNumbers)
        ..where((t) => t.trackingNumber.equals(trackingData.trackingNumber));
      await tableInfo.write(TrackingNumbersCompanion(
        updatedAt: Value(DateTime.now()),
      ));
    }
  }

  Future<void> updateTrackingNumberName({
    required String trackingNumber,
    required String name,
  }) async {
    logger.wtf("new name: $name");
    final tableInfo = db.update(db.trackingNumbers)
      ..where((t) => t.trackingNumber.trim().equals(trackingNumber.trim()));
    await tableInfo.write(
      TrackingNumbersCompanion(
        name: Value(name),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<TrackingData>> getTrackingNumbers() async* {
    final trackingNumbers = (db.select(db.trackingNumbers)
          ..orderBy(
            [
              (t) => OrderingTerm(
                    expression: t.updatedAt,
                    mode: OrderingMode.desc,
                  ),
            ],
          ))
        .watch();
    final streamController = StreamController<List<TrackingData>>();
    trackingNumbers.listen((List<TrackingNumber> event) {
      streamController.add(
        event
            .map((e) =>
                TrackingData(name: e.name, trackingNumber: e.trackingNumber))
            .toList(),
      );
    });
    yield* streamController.stream;
  }

  Future<void> removeTrackingNumber(String trackingNumber) async {
    await (db.delete(db.trackingNumbers)
          ..where((t) => t.trackingNumber.equals(trackingNumber)))
        .go();
  }
}
