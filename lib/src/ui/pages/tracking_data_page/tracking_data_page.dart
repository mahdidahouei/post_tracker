import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracker/logger.dart';
import 'package:tracker/src/data/models/tracking_data.dart';

import '../../../../l10n/app_localizations.dart';
import '../../global/widgets/app_button.dart';
import '../../global/widgets/my_app_bar.dart';
import '../../global/widgets/my_bottom_sheet.dart';
import '../../global/widgets/my_scaffold.dart';
import '../../global/widgets/simple_text_field.dart';
import '../main_page/bloc/tracking_bloc/tracking_bloc.dart';
import '../main_page/bloc/tracking_storage_bloc/tracking_storage_bloc.dart';
import 'widgets/tracking_day.dart';

class TrackingDataPage extends StatefulWidget {
  const TrackingDataPage({
    super.key,
    required this.trackingData,
  });

  final TrackingData trackingData;

  @override
  State<TrackingDataPage> createState() => _TrackingDataPageState();
}

class _TrackingDataPageState extends State<TrackingDataPage> {
  late TextEditingController _trackingNameController;

  String _previouslySavedName = "";

  late FocusNode _editTitleFocusNode;

  @override
  void initState() {
    super.initState();

    _trackingNameController = TextEditingController();
    _editTitleFocusNode = FocusNode();
    _editTitleFocusNode.addListener(_focusNodeListener);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final trackingBloc = BlocProvider.of<TrackingBloc>(context);
      trackingBloc
          .add(TrackPostalId(postalId: widget.trackingData.trackingNumber));
    });
  }

  void _focusNodeListener() {
    if (!_editTitleFocusNode.hasFocus) {
      if (_previouslySavedName.trim() != _trackingNameController.text.trim()) {
        context.read<TrackingStorageBloc>().add(UpdateTrackingName(
              newName: _trackingNameController.text.trim(),
              trackingNumber: widget.trackingData.trackingNumber,
            ));
      }
    }
  }

  Widget _buildDetailItem({
    required String title,
    required String value,
    bool isSelectable = true,
    TextDirection? valueTextDirection,
  }) {
    final themeData = Theme.of(context);
    final textStyle = themeData.textTheme.labelMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6.0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: textStyle,
          ),
          if (isSelectable)
            SelectableText(
              value,
              style: textStyle,
              textDirection: valueTextDirection,
            )
          else
            Text(
              value,
              style: textStyle,
              textDirection: valueTextDirection,
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _trackingNameController.dispose();
    _editTitleFocusNode.removeListener(_focusNodeListener);
    _editTitleFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final trackingBloc = BlocProvider.of<TrackingBloc>(context);
    final trackingStorageBloc = context.read<TrackingStorageBloc>();
    final themeData = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        trackingBloc.add(TrackingPageClosed());
      },
      child: BlocBuilder<TrackingBloc, TrackingState>(
          bloc: trackingBloc,
          builder: (context, state) {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 150),
              child: Builder(
                key: ValueKey(state.status),
                builder: (context) {
                  debugPrint(state.runtimeType.toString());
                  if (state.status == TrackingStatus.completed) {
                    if (state.lastResult?.trackingFullName != null) {
                      _previouslySavedName =
                          state.lastResult!.trackingFullName!;
                    }
                    return MyScaffold(
                      appBar: PreferredSize(
                        preferredSize: Size.fromHeight(kMyAppbarHeight),
                        child: StatefulBuilder(
                          builder: (context, setState) => MyAppBar(
                            titleWidget: SimpleTextField(
                              widget.trackingData.name ??
                                  state.lastResult!.trackingFullName ??
                                  localizations.noName,
                              style: themeData.textTheme.titleMedium,
                              controller: _trackingNameController,
                              focusNode: _editTitleFocusNode,
                              onFocusChanged: () {
                                setState(() {});
                              },
                            ),
                            actions: [
                              IconButton(
                                onPressed: () {
                                  if (_editTitleFocusNode.hasFocus) {
                                    // Save
                                    if (_previouslySavedName.trim() !=
                                        _trackingNameController.text.trim()) {
                                      logger.wtf("its called");
                                      trackingStorageBloc
                                          .add(UpdateTrackingName(
                                        newName:
                                            _trackingNameController.text.trim(),
                                        trackingNumber:
                                            widget.trackingData.trackingNumber,
                                      ));
                                    }

                                    _editTitleFocusNode.unfocus();
                                  } else {
                                    // Edit
                                    _editTitleFocusNode.requestFocus();
                                  }
                                },
                                icon: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 200),
                                  child: Icon(
                                    key: ValueKey(_editTitleFocusNode.hasFocus),
                                    _editTitleFocusNode.hasFocus
                                        ? Icons.save
                                        : Icons.edit,
                                    color: themeData.colorScheme.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      body: Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              // physics: const NeverScrollableScrollPhysics(),
                              // shrinkWrap: true,
                              itemBuilder: (context, index) => TrackingDay(
                                trackingDate: state.lastResult!.result[index],
                              ),
                              itemCount: state.lastResult!.result.length,
                            ),
                          ),
                          if (state.lastResult!.trackingFullName != null)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16.0),
                              child: AppButton(
                                text: localizations.moreInfo,
                                primaryButton: true,
                                onTap: () {
                                  final items = state.lastResult!.packageInfo
                                      .map(
                                        (packageInfo) => _buildDetailItem(
                                          title: packageInfo.title,
                                          value: packageInfo.content,
                                        ),
                                      )
                                      .toList();

                                  showModalBottomSheet(
                                    context: context,
                                    backgroundColor:
                                        themeData.scaffoldBackgroundColor,
                                    builder: (context) {
                                      return MyBottomSheet(
                                        content: ListView.separated(
                                          padding: const EdgeInsets.all(16.0),
                                          itemBuilder: (context, index) =>
                                              items[index],
                                          separatorBuilder: (context, index) =>
                                              Divider(
                                            color: themeData.disabledColor,
                                            thickness: 0.4,
                                          ),
                                          itemCount: items.length,
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    );
                  } else if (state.status == TrackingStatus.tracking) {
                    return MyScaffold(
                      appBar: MyAppBar(
                        title:
                            widget.trackingData.name ?? localizations.loading,
                      ),
                      body: Center(
                        child: CircularProgressIndicator(
                          color: themeData.primaryColor,
                        ),
                      ),
                    );
                  } else {
                    return MyScaffold(
                      appBar: MyAppBar(
                        title:
                            widget.trackingData.name ?? localizations.loading,
                      ),
                      body: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              localizations.errorOccurred,
                              style: themeData.textTheme.titleMedium,
                            ),
                            IconButton(
                              onPressed: () {
                                trackingBloc.add(
                                  TrackPostalId(
                                      postalId:
                                          widget.trackingData.trackingNumber),
                                );
                              },
                              icon: Icon(
                                Icons.refresh_rounded,
                                color: themeData.primaryColor,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }
                },
              ),
            );
          }),
    );
  }
}
