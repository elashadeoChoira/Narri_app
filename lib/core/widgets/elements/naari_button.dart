import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_theme.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';

enum NaariButtonVariant { primary, secondary, outline, ghost }

enum NaariButtonSize { md, lg }

class NaariButton extends StatefulWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.variant = NaariButtonVariant.primary,
    this.size = NaariButtonSize.lg,
    this.fullWidth = false,
    this.disabled = false,
    this.leadingIcon,
    this.trailingIcon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final NaariButtonVariant variant;
  final NaariButtonSize size;
  final bool fullWidth;
  final bool disabled;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  @override
  State<NaariButton> createState() => _NaariButtonState();
}

class _NaariButtonState extends State<NaariButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isEnabled = !widget.disabled && widget.onPressed != null;
    final height = widget.size == NaariButtonSize.lg ? 52.0 : 44.0;
    final fontSize = widget.size == NaariButtonSize.lg ? 16.0 : 14.0;

    final Color bg;
    final Color fg;
    final BorderSide borderSide;

    switch (widget.variant) {
      case NaariButtonVariant.primary:
        bg = isEnabled
            ? (_pressed ? NaariColors.crimsonDeep : NaariColors.crimson)
            : NaariColors.crimson.withValues(alpha: 0.42);
        fg = NaariColors.creamText;
        borderSide = BorderSide.none;
      case NaariButtonVariant.secondary:
        bg = isEnabled
            ? (_pressed ? NaariColors.blueDeep : NaariColors.blue)
            : NaariColors.blue.withValues(alpha: 0.42);
        fg = NaariColors.creamText;
        borderSide = BorderSide.none;
      case NaariButtonVariant.outline:
        bg = _pressed ? NaariColors.creamDeep : NaariColors.paper;
        fg = isEnabled ? NaariColors.ink1 : NaariColors.ink3;
        borderSide = const BorderSide(color: NaariColors.line2);
      case NaariButtonVariant.ghost:
        bg = _pressed
            ? NaariColors.creamDeep.withValues(alpha: 0.6)
            : Colors.transparent;
        fg = isEnabled ? NaariColors.ink2 : NaariColors.ink3;
        borderSide = BorderSide.none;
    }

    final content = AnimatedScale(
      scale: _pressed && isEnabled ? NaariMotion.pressScale : 1.0,
      duration: NaariMotion.fast,
      curve: NaariMotion.ease,
      child: AnimatedContainer(
        duration: NaariMotion.fast,
        curve: NaariMotion.ease,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: NaariRadii.pillRadius,
          border: borderSide == BorderSide.none
              ? null
              : Border.fromBorderSide(borderSide),
        ),
        child: Row(
          mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.leadingIcon != null) ...[
              Icon(widget.leadingIcon, size: 18, color: fg),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                widget.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: NaariTypography.uiLabel(size: fontSize, color: fg),
              ),
            ),
            if (widget.trailingIcon != null) ...[
              const SizedBox(width: 6),
              Icon(widget.trailingIcon, size: 18, color: fg),
            ],
          ],
        ),
      ),
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: isEnabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: isEnabled ? (_) => setState(() => _pressed = false) : null,
      onTapCancel: isEnabled ? () => setState(() => _pressed = false) : null,
      onTap: isEnabled ? widget.onPressed : null,
      child: widget.fullWidth
          ? SizedBox(width: double.infinity, child: content)
          : content,
    );
  }
}
