import 'package:flutter/material.dart';

import './my_back_button.dart';

const kMyAppbarHeight = 76.0;

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  static const _toolbarHeight = 116.0;
  final String? title;
  final Widget? titleWidget;
  final PreferredSizeWidget? bottom;
  final Color? backgroundColor;
  final String? popUntil;
  final List<Widget>? actions;
  final TextAlign? titleTextAlign;

  MyAppBar({
    super.key,
    this.title,
    this.bottom,
    this.backgroundColor,
    this.popUntil,
    this.titleTextAlign,
    this.actions,
    this.titleWidget,
  }) : preferredSize =
            Size.fromHeight(bottom == null ? kMyAppbarHeight : _toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final canPop = Navigator.of(context).canPop();
    return Ink(
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      color: backgroundColor ?? Colors.transparent,
      child: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment:
                  canPop ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                if (canPop)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: MyBackButton(
                      popUntil: popUntil,
                    ),
                  ),
                Expanded(
                  child: titleWidget ??
                      Padding(
                        padding: EdgeInsetsDirectional.only(start: 2.0),
                        child: Text(
                          title!,
                          textAlign: titleTextAlign ??
                              (canPop ? TextAlign.start : TextAlign.center),
                          style: themeData.textTheme.titleMedium,
                        ),
                      ),
                ),
                if (actions != null) ...[
                  ...actions!,
                  const SizedBox(
                    width: 4.0,
                  ),
                ],
              ],
            ),
          ),
          if (bottom != null) bottom!,
        ],
      ),
    );
  }

  @override
  final Size preferredSize;
}
