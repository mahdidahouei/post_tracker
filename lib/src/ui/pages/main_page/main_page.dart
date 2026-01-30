import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uni_links5/uni_links.dart';

// import 'package:uni_links5/uni_links.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../data/models/tracking_data.dart';
import '../../global/utils/constants.dart';
import '../../global/widgets/designed_with_love.dart';
import '../../global/widgets/my_app_bar.dart';
import '../../global/widgets/my_scaffold.dart';
import '../../global/widgets/responsive_single_child_scroll_view.dart';
import '../tracking_data_page/tracking_data_page.dart';
import 'widgets/recent_tracking_numbers.dart';
import 'widgets/tracking_number_input.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    super.initState();
    handleIncomingText();
  }

  void handleIncomingText() async {
    Uri? initialUri = await getInitialUri();
    if (initialUri != null) {
      final incomingText = initialUri.queryParameters["selected_text"];
      final actualPostalCode =
          incomingText == null ? null : extract24DigitNumber(incomingText);
      if (actualPostalCode != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => TrackingDataPage(
                  trackingData: TrackingData(
                    name: null,
                    trackingNumber: actualPostalCode,
                  ),
                ),
              ),
            );
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final themeData = Theme.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: themeData.brightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
      ),
      child: MyScaffold(
        appBar: MyAppBar(
          title: localizations.trackingPostalGoods,
        ),
        body: const ResponsiveSingleChildScrollView(
          child: Padding(
            padding: kPagesPadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    kSpaceL,
                    TrackingNumberInput(),
                    kSpaceL,
                    RecentTrackingNumbers(),
                    kSpaceL,
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 24.0,
                      horizontal: 8.0,
                    ),
                    child: DesignedWithLove(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
