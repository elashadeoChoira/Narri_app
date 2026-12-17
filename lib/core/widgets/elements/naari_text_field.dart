import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

class NaariTextField extends StatefulWidget {
  const new({
    this.label,
    this.helperText,
    this.hintText,
    this.value = '',
    this.onChanged,
    this.onSubmitted,
    this.readOnly = false,
    this.isMono = false,
    this.keyboardType,
    this.height = 56,
    this.fontSize = 16,
    this.fontWeight,
    this.autofocus = false,
    super.key,
  });

  final String? label;
  final String? helperText;
  final String? hintText;
  final String value;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final bool isMono;
  final TextInputType? keyboardType;
  final double height;
  final double fontSize;
  final FontWeight? fontWeight;
  final bool autofocus;

  @override
  State<NaariTextField> createState() => _NaariTextFieldState();
}

class _NaariTextFieldState extends State<NaariTextField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode()
      ..addListener(() {
        if (mounted) setState(() => _focused = _focusNode.hasFocus);
      });
  }

  @override
  void didUpdateWidget(covariant NaariTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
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
    final textStyle = widget.isMono
        ? NaariTypography.mono(
            size: widget.fontSize,
            color: widget.readOnly ? NaariColors.inkMuted : NaariColors.ink1,
          )
        : widget.fontWeight == FontWeight.w800
        ? NaariTypography.display(
            size: widget.fontSize,
            color: widget.readOnly ? NaariColors.inkMuted : NaariColors.ink1,
            height: 1.2,
            letterSpacing: -0.02,
          )
        : NaariTypography.body(
            size: widget.fontSize,
            color: widget.readOnly ? NaariColors.inkMuted : NaariColors.ink1,
            height: 1.25,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: NaariTypography.uiLabel(size: 13, color: NaariColors.ink2),
          ),
          const SizedBox(height: 8),
        ],
        AnimatedContainer(
          duration: NaariMotion.fast,
          curve: NaariMotion.ease,
          height: widget.height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: widget.readOnly
                ? NaariColors.creamFieldMuted
                : NaariColors.paper,
            borderRadius: NaariRadii.fieldRadius,
            border: Border.all(
              color: _focused && !widget.readOnly
                  ? NaariColors.blue
                  : NaariColors.line1,
            ),
            boxShadow: _focused && !widget.readOnly
                ? NaariSpacing.focusRingShadow
                : null,
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            readOnly: widget.readOnly,
            autofocus: widget.autofocus,
            keyboardType: widget.keyboardType,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            style: textStyle,
            decoration: InputDecoration(
              isDense: true,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              hintText: widget.hintText,
              hintStyle: NaariTypography.body(
                size: widget.fontSize,
                color: NaariColors.inkMuted,
                height: 1.25,
              ),
            ),
          ),
        ),
        if (widget.helperText != null) ...[
          const SizedBox(height: 6),
          Text(
            widget.helperText!,
            style: NaariTypography.body(
              size: 13,
              color: NaariColors.ink3,
              height: 1.35,
            ),
          ),
        ],
      ],
    );
  }
}
