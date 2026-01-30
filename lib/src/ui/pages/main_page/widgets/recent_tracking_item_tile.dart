import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tracker/src/ui/global/widgets/app_button.dart';
import 'package:tracker/src/ui/global/widgets/my_text_field.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../data/models/tracking_data.dart';
import '../../../global/utils/constants.dart';
import '../../../global/widgets/dismissible_focus.dart';
import '../../../global/widgets/my_dialog_box.dart';
import '../../../global/widgets/my_shimmer.dart';
import '../../tracking_data_page/tracking_data_page.dart';
import '../bloc/tracking_storage_bloc/tracking_storage_bloc.dart';

class RecentTrackingItemTile extends StatefulWidget {
  const RecentTrackingItemTile({
    super.key,
    required this.trackingData,
    this.loadingTitle = false,
    this.shouldLoadData = true,
    this.dismissible = true,
    // required this.animation,
    this.onTap,
  });

  final TrackingData trackingData;

  final bool loadingTitle;

  final bool shouldLoadData;

  final bool dismissible;

  final VoidCallback? onTap;

  @override
  State<RecentTrackingItemTile> createState() => _RecentTrackingItemTileState();
}

class _RecentTrackingItemTileState extends State<RecentTrackingItemTile> {
  late TextEditingController _editNameController;

  // final Animation<double> animation;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final themeData = Theme.of(context);
    final trackingStorageBloc = BlocProvider.of<TrackingStorageBloc>(context);
    // debugPrint("${trackingData.name}:${trackingData.trackingNumber}");
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: InkWell(
        borderRadius: kButtonBorderRadius,
        onTap: () async {
          dismissFocus(context);
          final navigator = Navigator.of(context);
          await Future.delayed(const Duration(milliseconds: 85));
          widget.onTap?.call();
          navigator.push(
            MaterialPageRoute(
              builder: (context) => TrackingDataPage(
                trackingData: widget.trackingData,
              ),
            ),
          );
        },
        onLongPress: () {
          showDialog(
            context: context,
            // backgroundColor: themeData.scaffoldBackgroundColor,
            // constraints: BoxConstraints(
            //   minHeight: 0.0,
            // ),
            builder: (context) => AlertDialog(
              backgroundColor: themeData.scaffoldBackgroundColor,
              clipBehavior: Clip.antiAlias,
              contentPadding: EdgeInsets.zero,
              content: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text(
                        localizations.copyTrackingNumber,
                        style: themeData.textTheme.titleSmall,
                      ),
                      onTap: () async {
                        Navigator.of(context).pop();
                        await Clipboard.setData(
                          ClipboardData(
                            text: widget.trackingData.trackingNumber,
                          ),
                        );
                        Fluttertoast.showToast(
                          msg: localizations.copied,
                          gravity: ToastGravity.TOP,
                        );
                      },
                    ),
                    ListTile(
                      title: Text(localizations.editName),
                      onTap: () async {
                        Navigator.of(context).pop();

                        _editNameController = TextEditingController(
                          text: widget.trackingData.name ?? "",
                        );
                        await showModalBottomSheet(
                          context: context,
                          backgroundColor: themeData.scaffoldBackgroundColor,
                          builder: (context) {
                            return DismissibleFocus(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 24.0,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    MyTextField(
                                      controller: _editNameController,
                                      labelText: localizations.packageName,
                                      autoFocus: true,
                                    ),
                                    const SizedBox(
                                      height: 16.0,
                                    ),
                                    AppButton(
                                      text: localizations.save,
                                      dismissFocusOnTap: false,
                                      onTap: () {
                                        if (_editNameController.text
                                            .trim()
                                            .isNotEmpty) {
                                          trackingStorageBloc.add(
                                            UpdateTrackingName(
                                              trackingNumber: widget
                                                  .trackingData.trackingNumber,
                                              newName: _editNameController.text
                                                  .trim(),
                                            ),
                                          );
                                          Navigator.of(context).pop();
                                        } else {
                                          Fluttertoast.showToast(
                                            msg: localizations.shouldEnterAName,
                                            backgroundColor:
                                                themeData.colorScheme.error,
                                            gravity: ToastGravity.TOP,
                                            textColor: Colors.white,
                                          );
                                        }
                                      },
                                    ),
                                    SizedBox(
                                      height: MediaQuery.viewInsetsOf(context)
                                          .bottom,
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    ListTile(
                      title: Text(
                        localizations.delete,
                        style: themeData.textTheme.titleSmall!.apply(
                          color: themeData.colorScheme.error,
                        ),
                      ),
                      onTap: () async {
                        Navigator.of(context).pop();

                        final deleteConfirmed = await showDialog(
                          context: context,
                          builder: (context) => MyDialogBox(
                            title: widget.trackingData.name ??
                                localizations.deleteTrackingNumber,
                            description: localizations.confirmDelete(
                                widget.trackingData.name ??
                                    localizations.thisTrackingNumber),
                            actionSubmitText: localizations.yes,
                            onSubmitted: () {
                              Navigator.of(context).pop(true);
                            },
                            actionCancelText: localizations.no,
                            onCanceled: () async {
                              Navigator.of(context).pop(false);
                            },
                          ),
                        );
                        if (deleteConfirmed) {
                          trackingStorageBloc.add(DeleteTrackingData(
                              trackingNumber:
                                  widget.trackingData.trackingNumber));
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: themeData.primaryColor,
              width: 1.0,
            ),
            borderRadius: kButtonBorderRadius,
          ),
          clipBehavior: Clip.antiAlias,
          width: double.infinity,
          child: widget.dismissible
              ? Dismissible(
                  key: ValueKey(widget.trackingData.trackingNumber),
                  background: Container(
                    decoration: BoxDecoration(
                      borderRadius: kButtonBorderRadius,
                      color: themeData.colorScheme.error,
                    ),
                    child: const Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Icon(
                          Icons.delete,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  secondaryBackground: Container(
                    decoration: BoxDecoration(
                      borderRadius: kButtonBorderRadius,
                      color: themeData.colorScheme.error,
                    ),
                    child: const Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Icon(
                          Icons.delete,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  confirmDismiss: (direction) async {
                    final result = await showDialog(
                      context: context,
                      builder: (context) => MyDialogBox(
                        title: widget.trackingData.name ??
                            localizations.deleteTrackingNumber,
                        description: localizations.confirmDelete(
                            widget.trackingData.name ??
                                localizations.thisTrackingNumber),
                        actionSubmitText: localizations.yes,
                        onSubmitted: () {
                          Navigator.of(context).pop(true);
                        },
                        actionCancelText: localizations.no,
                        onCanceled: () async {
                          Navigator.of(context).pop(false);
                        },
                      ),
                    );

                    return result ?? false;
                  },
                  onDismissed: (_) {
                    trackingStorageBloc.add(DeleteTrackingData(
                        trackingNumber: widget.trackingData.trackingNumber));
                  },
                  child: _buildContent(context),
                )
              : _buildContent(context),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final themeData = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    final name = widget.trackingData.name?.trim() ?? "";
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 8.0,
        horizontal: 20.0,
      ),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.loadingTitle)
            const MyShimmer(
              height: 20,
              width: 185,
            )
          else
            Text(
              name.isEmpty ? localizations.noName : widget.trackingData.name!,
              style: themeData.textTheme.labelLarge,
            ),
          const SizedBox(
            height: 4.0,
          ),
          Text(
            widget.trackingData.trackingNumber,
          ),
        ],
      ),
    );
  }
}
