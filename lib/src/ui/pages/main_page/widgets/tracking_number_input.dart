import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tracker/src/data/models/tracking_data.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../global/utils/constants.dart';
import '../../../global/widgets/app_button.dart';
import '../../../global/widgets/dismissible_focus.dart';
import '../../../global/widgets/my_text_field.dart';
import '../../tracking_data_page/tracking_data_page.dart';

class TrackingNumberInput extends StatefulWidget {
  const TrackingNumberInput({super.key});

  @override
  State<TrackingNumberInput> createState() => _TrackingNumberInputState();
}

class _TrackingNumberInputState extends State<TrackingNumberInput> {
  late final TextEditingController _textEditingController;
  final _textFieldKey = GlobalKey<MyTextFieldState>();

  @override
  void initState() {
    super.initState();
    _textEditingController = TextEditingController();
  }

  void _onTap() async {
    final isValid = _textFieldKey.currentState?.validate() ?? true;
    if (isValid) {
      dismissFocus(context);
    }
    if (isValid) {
      final navigator = Navigator.of(context);
      await Future.delayed(const Duration(milliseconds: 85));
      navigator.push(
        MaterialPageRoute(
          builder: (context) => TrackingDataPage(
            trackingData: TrackingData(
              name: null,
              trackingNumber: _textEditingController.text,
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Column(
      children: [
        MyTextField(
          key: _textFieldKey,
          controller: _textEditingController,
          labelText: localizations.postalId,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          onFieldSubmitted: (_) {
            _onTap();
          },
          validator: (text) {
            final trimmedText = text.trim();
            if (trimmedText.isEmpty) {
              return localizations.enterPostalId;
            } else if (trimmedText.length != 24) {
              return localizations.postalId24;
            } else {
              return null;
            }
          },
          keyboardType: const TextInputType.numberWithOptions(
            decimal: false,
            signed: false,
          ),
        ),
        kSpaceL,
        AppButton(
          text: localizations.inquiry,
          // enable: _textEditingController.text.length == 24,
          dismissFocusOnTap: false,
          onTap: _onTap,
        ),
      ],
    );
  }
}
