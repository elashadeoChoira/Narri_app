import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariOtpBoxes extends StatefulWidget {
  const new({required this.otp, required this.onChanged, super.key});

  final String otp;
  final ValueChanged<String> onChanged;

  @override
  State<NaariOtpBoxes> createState() => _NaariOtpBoxesState();
}

class _NaariOtpBoxesState extends State<NaariOtpBoxes> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.otp);
    _focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant NaariOtpBoxes oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.otp != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.otp,
        selection: TextSelection.collapsed(offset: widget.otp.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _focusNode.requestFocus(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            children: List<Widget>.generate(6, (index) {
              final digit = index < widget.otp.length ? widget.otp[index] : '';
              final isCurrent = widget.otp.length == index;
              final borderColor = isCurrent
                  ? NaariColors.blue
                  : (digit.isNotEmpty ? NaariColors.ink1 : NaariColors.line1);

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: index == 5 ? 0 : 8),
                  child: AnimatedContainer(
                    duration: NaariMotion.fast,
                    curve: NaariMotion.ease,
                    height: 60,
                    decoration: BoxDecoration(
                      color: NaariColors.paper,
                      borderRadius: NaariRadii.fieldRadius,
                      border: Border.all(color: borderColor),
                      boxShadow: isCurrent
                          ? NaariSpacing.focusRingShadow
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      digit,
                      style: NaariTypography.mono(
                        size: 24,
                        color: NaariColors.ink1,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          Opacity(
            opacity: 0,
            child: SizedBox(
              height: 60,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: true,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(6),
                ],
                onChanged: widget.onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
