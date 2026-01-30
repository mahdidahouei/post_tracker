import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../data/models/required_data.dart';
import '../../../../../data/models/tracking_data_result.dart';
import '../../../../../data/remote_data_source.dart';

part 'tracking_event.dart';
part 'tracking_state.dart';

class TrackingBloc extends Bloc<TrackingEvent, TrackingState> {
  final RemoteDataSource _remoteDataSource;

  TrackingBloc()
      : _remoteDataSource = RemoteDataSource(),
        super(TrackingState(
          trackingDataResult: {},
          status: TrackingStatus.initial,
          lastTrackedPostalId: null,
          lastResult: null,
        )) {
    on<TrackingEvent>((event, emit) async {
      if (event is GetRequiredData) {
        if (_requiredDataCompleter == null ||
            _requiredDataCompleter!.isCompleted) {
          _requiredDataCompleter = Completer<RequiredData>();
        }
        await _tryGetRequiredData(emit);
      } else if (event is TrackingPageClosed) {
        emit(state.copyWith(
          status: TrackingStatus.tracking,
        ));
      } else if (event is GetRequiredDataWithLoading) {
        if (_requiredDataCompleter == null ||
            _requiredDataCompleter!.isCompleted) {
          _requiredDataCompleter = Completer<RequiredData>();
        }
        await _tryGetRequiredData(emit);
      } else if (event is TrackPostalId) {
        await _tryTrackPostalId(event, emit);
      }
    });

    add(GetRequiredData());
  }

  Completer<RequiredData>? _requiredDataCompleter;

  Future<void> _tryGetRequiredData(Emitter<TrackingState> emit) async {
    try {
      emit(state.copyWith(
        status: TrackingStatus.tracking,
      ));
      final requiredData = await _remoteDataSource.fetchWebsiteData();
      debugPrint("Got required data");
      _requiredDataCompleter?.complete(requiredData);
    } on DioException catch (error) {
      retry();
      if (error.error is SocketException) {
        emit(state.copyWith(
          status: TrackingStatus.networkError,
        ));
      } else {
        emit(state.copyWith(
          status: TrackingStatus.unknownError,
        ));
        rethrow;
      }
    } catch (error) {
      retry();
      emit(state.copyWith(
        status: TrackingStatus.unknownError,
      ));
      rethrow;
    }
  }

  int _retryCount = 0;

  void retry() async {
    await Future.delayed(Duration(seconds: _retryCount + 1));
    debugPrint("Retry required data");
    add(GetRequiredData());
    if (_retryCount < 4) {
      _retryCount++;
    }
  }

  Future<void> _tryTrackPostalId(
      TrackPostalId event, Emitter<TrackingState> emit) async {
    emit(state.copyWith(
      status: TrackingStatus.tracking,
    ));

    if (state.trackingDataResult.containsKey(event.postalId)) {
      final trackedData = state.trackingDataResult[event.postalId]!;
      if ((trackedData.lastTrackedAt?.difference(DateTime.now()).inMinutes ??
              10) <
          10) {
        final random = Random();
        await Future.delayed(
          Duration(
            milliseconds: 285 + random.nextInt(400),
          ),
        );
        emit(state.copyWith(
          status: TrackingStatus.completed,
          lastTrackedPostalId: event.postalId,
          trackingDataResult: state.trackingDataResult,
          lastResult: trackedData,
        ));
        return;
      }
    }

    final requiredData = await _requiredDataCompleter!.future;

    final result = await _remoteDataSource.track(
      trackingNumber: event.postalId,
      requiredData: requiredData,
    );

    Map<String, TrackingDataResult> resultForAll;

    if (state.trackingDataResult.containsKey(event.postalId)) {
      resultForAll = state.trackingDataResult
        ..update(
          event.postalId,
          (previousData) => result,
        );
    } else {
      resultForAll = state.trackingDataResult
        ..addAll({
          event.postalId: result,
        });
    }

    emit(state.copyWith(
      status: TrackingStatus.completed,
      lastTrackedPostalId: event.postalId,
      trackingDataResult: resultForAll,
      lastResult: result,
    ));
  }
}

String getPrettyJSONString(jsonObject) {
  const encoder = JsonEncoder.withIndent("  ");
  return encoder.convert(jsonObject);
}
