import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';

/// Base page scaffold enforcing the naari cream background (#FAF0E7)
/// and clean non-scrolling viewport composition (except chat).
class NaariPageScaffold extends StatelessWidget {
  const new({
    required this.child,
    this.backgroundColor = NaariColors.cream,
    this.padding,
    this.safeTop = true,
    this.safeBottom = true,
    this.resizeToAvoidBottomInset = false,
    super.key,
  });

  final Widget child;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding;
  final bool safeTop;
  final bool safeBottom;
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      body: SafeArea(
        top: safeTop,
        bottom: safeBottom,
        child: padding != null
            ? Padding(padding: padding!, child: child)
            : child,
      ),
    );
  }
}
