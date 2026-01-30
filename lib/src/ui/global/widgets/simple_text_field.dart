import 'package:flutter/material.dart';

class SimpleTextField extends StatefulWidget {
  const SimpleTextField(
    this.initialValue, {
    super.key,
    required this.controller,
    this.hintText,
    this.style,
    this.textAlign,
    this.focusNode,
    this.onFocusChanged,
  });

  final TextEditingController? controller;
  final String? hintText;
  final TextStyle? style;
  final TextAlign? textAlign;
  final String? initialValue;
  final FocusNode? focusNode;
  final VoidCallback? onFocusChanged;

  @override
  State<SimpleTextField> createState() => _SimpleTextFieldState();
}

class _SimpleTextFieldState extends State<SimpleTextField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ??
        TextEditingController(
          text: widget.initialValue,
        );

    if (widget.controller != null && widget.initialValue != null) {
      _controller.text = widget.initialValue!;
    }

    _focusNode = widget.focusNode ?? FocusNode();

    _focusNode.addListener(_focusNodeListener);
  }

  void _focusNodeListener() {
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );

    final hasFocus = _focusNode.hasFocus;

    if (!hasFocus) {}

    widget.onFocusChanged?.call();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _focusNode.removeListener(_focusNodeListener);
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      decoration: InputDecoration(
        // Reduces the height of the input field
        isDense: true,
        // Removes padding
        contentPadding: EdgeInsets.zero,
        // Removes the border
        border: InputBorder.none,
        focusedBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        hintText: widget.hintText,
        hintStyle: widget.style, // Apply the same style to the hint text
      ),
      style: widget.style,
    );
  }
}
