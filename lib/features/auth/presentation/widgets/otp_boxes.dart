import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Six digit boxes driven by one invisible text field.
class OtpBoxes extends StatefulWidget {
  const OtpBoxes({
    super.key,
    required this.controller,
    this.length = 6,
    this.onCompleted,
  });

  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpBoxes> createState() => _OtpBoxesState();
}

class _OtpBoxesState extends State<OtpBoxes> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_changed);
  }

  void _changed() {
    setState(() {});
    final t = widget.controller.text;
    if (t.length == widget.length) widget.onCompleted?.call(t);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.controller.text;
    return GestureDetector(
      onTap: () => _focus.requestFocus(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < widget.length; i++)
                Container(
                  width: 46,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.blush,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: i == text.length && _focus.hasFocus
                          ? AppColors.primary
                          : AppColors.line,
                      width: 1.5,
                    ),
                  ),
                  child: Text(i < text.length ? text[i] : '',
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w800)),
                ),
            ],
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                autofocus: true,
                keyboardType: TextInputType.number,
                maxLength: widget.length,
                enableInteractiveSelection: false,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(counterText: ''),
                onTap: () => setState(() {}),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
