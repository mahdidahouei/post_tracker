part of 'tracking_bloc.dart';

class TrackingState extends Equatable {
  const TrackingState({
    required this.trackingDataResult,
    required this.status,
    required this.lastTrackedPostalId,
    required this.lastResult,
  });

  final Map<String, TrackingDataResult> trackingDataResult;
  final TrackingStatus status;
  final String? lastTrackedPostalId;
  final TrackingDataResult? lastResult;

  @override
  List<Object?> get props => [
        trackingDataResult,
        status,
        lastTrackedPostalId,
        lastResult,
      ];

  TrackingState copyWith({
    Map<String, TrackingDataResult>? trackingDataResult,
    TrackingStatus? status,
    String? lastTrackedPostalId,
    TrackingDataResult? lastResult,
  }) {
    return TrackingState(
      trackingDataResult: trackingDataResult ?? this.trackingDataResult,
      status: status ?? this.status,
      lastTrackedPostalId: lastTrackedPostalId ?? this.lastTrackedPostalId,
      lastResult: lastResult ?? this.lastResult,
    );
  }
}

enum TrackingStatus {
  initial,
  tracking,
  completed,
  networkError,
  unknownError,
}
