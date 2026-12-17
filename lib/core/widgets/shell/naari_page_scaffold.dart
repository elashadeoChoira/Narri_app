import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';

/// Base page scaffold with safe areas and responsive content constraints.
class NaariPageScaffold extends StatelessWidget {
  const new({
    required this.child,
    this.backgroundColor = NaariColors.cream,
    this.padding,
    this.drawer,
    this.safeTop = true,
    this.safeBottom = true,
    this.resizeToAvoidBottomInset = false,
    this.scrollContent = true,
    super.key,
  });

  final Widget child;
  final Color backgroundColor;
  final EdgeInsetsGeometry? padding;
  final Widget? drawer;
  final bool safeTop;
  final bool safeBottom;
  final bool resizeToAvoidBottomInset;
  final bool scrollContent;

  @override
  Widget build(BuildContext context) {
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final maxContentWidth = switch (viewportWidth) {
      >= 1040 => 960.0,
      >= 800 => viewportWidth - 80,
      _ => double.infinity,
    };
    return Scaffold(
      backgroundColor: backgroundColor,
      drawer: drawer,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      body: SafeArea(
        top: safeTop,
        bottom: safeBottom,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final pageContent = padding != null
                ? Padding(padding: padding!, child: child)
                : child;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxContentWidth),
                child: SizedBox(
                  width: double.infinity,
                  child: scrollContent
                      ? SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: IntrinsicHeight(child: pageContent),
                          ),
                        )
                      : pageContent,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
