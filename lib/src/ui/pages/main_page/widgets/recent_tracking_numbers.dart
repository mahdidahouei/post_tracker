import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sharing_intent/flutter_sharing_intent.dart';
import 'package:flutter_sharing_intent/model/sharing_file.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../data/models/tracking_data.dart';
import '../../../global/animations/animated_size_opacity.dart';
import '../../../global/animations/animated_zoom_in_out.dart';
import '../../../global/animations/my_animated_opacity.dart';
import '../../../global/utils/constants.dart';
import '../../../global/utils/local_bloc_state.dart';
import '../../tracking_data_page/tracking_data_page.dart';
import '../bloc/tracking_bloc/tracking_bloc.dart';
import '../bloc/tracking_storage_bloc/tracking_storage_bloc.dart';
import 'recent_tracking_item_tile.dart';

class RecentTrackingNumbers extends StatefulWidget {
  const RecentTrackingNumbers({super.key});

  @override
  State<RecentTrackingNumbers> createState() => _RecentTrackingNumbersState();
}

class _RecentTrackingNumbersState extends State<RecentTrackingNumbers> {
  late final AppLifecycleListener _listener;

  String? _clipBoardTrackingNumber;
  String? _clipBoardTrackingName;
  String? _previousClipBoardTrackingNumber;
  Completer<List<TrackingData>> _allTrackingDataCompleter =
      Completer<List<TrackingData>>();

  @override
  void initState() {
    super.initState();

    _listener = AppLifecycleListener(
      onStateChange: _onStateChanged,
    );

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await _setTrackingNumberFromClipBoard();
    });

    handleSharedText();
  }

  String? _sharedTrackingNumber;

  Future<void> handleSharedText() async {
    FlutterSharingIntent.instance.getMediaStream().listen((sharedList) {
      _handleIncomingText(sharedList);
    });

    final sharedList = await FlutterSharingIntent.instance.getInitialSharing();

    _handleIncomingText(sharedList);
  }

  Future<void> _handleIncomingText(List<SharedFile> sharedList) async {
    if (sharedList.isNotEmpty) {
      final sharedText = sharedList.first.value ?? "";
      if (sharedText.isNotEmpty) {
        final trackingNumber = extract24DigitNumber(sharedText);
        if (trackingNumber != null) {
          final trackingData = await _allTrackingDataCompleter.future;
          if (mounted) {
            String? name;
            if (trackingData
                .any((element) => element.trackingNumber == trackingNumber)) {
              final previouslySavedTrackingData = trackingData.firstWhere(
                  (element) => element.trackingNumber == trackingNumber);
              name = previouslySavedTrackingData.name;
            }
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => TrackingDataPage(
                  trackingData: TrackingData(
                    name: name,
                    trackingNumber: trackingNumber,
                  ),
                ),
              ),
            );

            await Future.delayed(const Duration(milliseconds: 300));
            if (mounted) {
              setState(() {
                _openedTrackingNumber = _clipBoardTrackingNumber!;
              });
            }
          }
        }
      }
    }
  }

  Future<void> _setTrackingNumberFromClipBoard() async {
    final clipBoardTrackingNumber = await _extractTrackingNumberFromClipBoard();
    setState(() {
      if (clipBoardTrackingNumber != _previousClipBoardTrackingNumber) {
        _clipBoardTrackingNumber = clipBoardTrackingNumber;
        final trackingBloc = BlocProvider.of<TrackingBloc>(context);

        trackingBloc.add(TrackPostalId(postalId: _clipBoardTrackingNumber!));

        _previousClipBoardTrackingNumber = _clipBoardTrackingNumber;
      }
    });
  }

  @override
  void dispose() {
    _listener.dispose();

    super.dispose();
  }

  // Listen to the app lifecycle state changes
  void _onStateChanged(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.detached:
        _onDetached();
      case AppLifecycleState.resumed:
        _onResumed();
      case AppLifecycleState.inactive:
        _onInactive();
      case AppLifecycleState.hidden:
        _onHidden();
      case AppLifecycleState.paused:
        _onPaused();
    }
  }

  void _onInactive() => debugPrint('inactive');

  void _onDetached() => debugPrint('detached');

  void _onResumed() {
    Navigator.of(context)
        .popUntil((route) => route.settings.name != _ipDialogRouteName);

    _setTrackingNumberFromClipBoard();
  }

  void _onHidden() => debugPrint('hidden');

  void _onPaused() => debugPrint('paused');

  Future<String?> _extractTrackingNumberFromClipBoard() async {
    final clipBoard = await Clipboard.getData(Clipboard.kTextPlain);

    return extract24DigitNumber(clipBoard?.text ?? "");
  }

  static const _ipDialogRouteName = "ip-dialog";

  String _openedTrackingNumber = "";

  @override
  Widget build(BuildContext context) {
    final trackingStorageBloc = context.read<TrackingStorageBloc>();
    final localizations = AppLocalizations.of(context)!;
    final themeData = Theme.of(context);
    final trackingBloc = context.read<TrackingBloc>();

    return BlocConsumer<TrackingStorageBloc, TrackingStorageState>(
      bloc: trackingStorageBloc,
      listener: (context, state) {
        if (state.state == LocalBlocState.loaded) {
          if (!_allTrackingDataCompleter.isCompleted) {
            _allTrackingDataCompleter.complete(state.allTrackingData);
          }
        } else if (state.state == LocalBlocState.loading) {
          _allTrackingDataCompleter = Completer<List<TrackingData>>();
        }
      },
      builder: (context, storageState) {
        final list = [
          for (final item in storageState.allTrackingData) item,
        ];
        if (list.any(
            (element) => element.trackingNumber == _clipBoardTrackingNumber)) {
          final index = list.indexWhere(
              (element) => element.trackingNumber == _clipBoardTrackingNumber);
          if (list[index].trackingNumber != _openedTrackingNumber) {
            list.removeAt(index);
          }
        }
        // _handleListLength(state.allTrackingData);
        if (storageState.state == LocalBlocState.loaded) {
          return BlocConsumer<TrackingBloc, TrackingState>(
            bloc: trackingBloc,
            listener: (context, state) {
              if (state.status == TrackingStatus.completed) {
                final trackingData = state.lastResult!;
                trackingStorageBloc.add(
                  SaveTrackingData(
                    TrackingData(
                      name: trackingData.trackingFullName,
                      trackingNumber: trackingData.trackingNumber,
                    ),
                  ),
                );

                if (trackingData.trackingNumber == _clipBoardTrackingNumber) {
                  _clipBoardTrackingName = trackingData.trackingFullName;
                }
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedSizeOpacity(
                    show: _clipBoardTrackingNumber != null &&
                        _clipBoardTrackingNumber != _openedTrackingNumber,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations.fromClipboard,
                          style: themeData.textTheme.titleMedium,
                        ),
                        const SizedBox(
                          height: 8.0,
                        ),
                        AnimatedZoomInOut(
                          child: RecentTrackingItemTile(
                            onTap: () async {
                              await Future.delayed(
                                  const Duration(milliseconds: 300));
                              if (mounted) {
                                setState(() {
                                  _openedTrackingNumber =
                                      _clipBoardTrackingNumber!;
                                });
                              }
                            },
                            trackingData: TrackingData(
                              name: storageState.allTrackingData.any(
                                      (element) =>
                                          element.trackingNumber ==
                                          _clipBoardTrackingNumber)
                                  ? storageState.allTrackingData
                                      .firstWhere((element) =>
                                          element.trackingNumber ==
                                          _clipBoardTrackingNumber)
                                      .name
                                  : _clipBoardTrackingName ?? "",
                              trackingNumber: _clipBoardTrackingNumber ?? "",
                            ),
                            loadingTitle: storageState.allTrackingData.any(
                                    (element) =>
                                        element.trackingNumber ==
                                        _clipBoardTrackingNumber)
                                ? false
                                : state.status == TrackingStatus.tracking,
                            shouldLoadData:
                                state.status == TrackingStatus.completed
                                    ? state.lastResult!.trackingNumber !=
                                        _clipBoardTrackingNumber
                                    : true,
                            dismissible: false,
                            // animation: animation,
                          ),
                        ),
                        kSpaceL,
                      ],
                    ),
                  ),
                  MyAnimatedOpacity(
                    show: list.isNotEmpty,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations.recentTracking,
                          style: themeData.textTheme.titleMedium,
                        ),
                        const SizedBox(
                          height: 8.0,
                        ),
                        ListView.builder(
                          // key: _listKey,
                          itemCount: list.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return RecentTrackingItemTile(
                              key: ValueKey(list[index].trackingNumber),
                              trackingData: list[index],
                              shouldLoadData:
                                  state.status == TrackingStatus.completed
                                      ? state.lastResult!.trackingNumber !=
                                          list[index].trackingNumber
                                      : true,
                              // animation: animation,
                            );
                          },
                          // separatorBuilder: (context, _) => const SizedBox(
                          //   height: 8.0,
                          // ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

String? extract24DigitNumber(String text) {
  RegExp regex = RegExp(r'\b\d{24}\b');
  final match = regex.firstMatch(text);
  if (match != null) {
    return match.group(0);
  }
  return null;
}
