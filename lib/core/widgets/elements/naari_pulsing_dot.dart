import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';

class NaariPulsingDot extends StatefulWidget {
  const new({
    this.dotSize = 10,
    this.dotColor = NaariColors.creamText,
    this.ringColor = NaariColors.creamText,
    super.key,
  });

  final double dotSize;
  final Color dotColor;
  final Color ringColor;

  @override
  State<NaariPulsingDot> createState() => _NaariPulsingDotState();
}

class _NaariPulsingDotState extends State<NaariPulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.dotSize * 2.2,
      height: widget.dotSize * 2.2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final scale = 1.0 + _controller.value * 0.8;
              final opacity = (1.0 - _controller.value) * 0.6;
              return Transform.scale(
                scale: scale,
                child: Container(
                  width: widget.dotSize + 4,
                  height: widget.dotSize + 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: widget.ringColor.withValues(alpha: opacity),
                      width: 2,
                    ),
                  ),
                ),
              );
            },
          ),
          Container(
            width: widget.dotSize,
            height: widget.dotSize,
            decoration: BoxDecoration(
              color: widget.dotColor,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
