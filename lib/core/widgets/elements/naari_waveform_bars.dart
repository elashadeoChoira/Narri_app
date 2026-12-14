import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class NaariWaveformBars extends StatefulWidget {
  const new({
    required this.count,
    required this.playing,
    required this.color,
    required this.maxHeight,
    required this.seed,
    this.barWidth = 3,
    this.gap = 2,
    super.key,
  });

  final int count;
  final bool playing;
  final Color color;
  final double maxHeight;
  final double seed;
  final double barWidth;
  final double gap;

  @override
  State<NaariWaveformBars> createState() => _NaariWaveformBarsState();
}

class _NaariWaveformBarsState extends State<NaariWaveformBars>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.playing) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant NaariWaveformBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.playing && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.playing && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final phase = _controller.value * 2 * math.pi;
        return SizedBox(
          height: widget.maxHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: List<Widget>.generate(widget.count, (i) {
              final baseHeight =
                  8 +
                  (math.sin(i * widget.seed + 1.3) * math.cos(i * 0.7)).abs() *
                      (widget.maxHeight - 8);
              final scale = widget.playing
                  ? 0.35 +
                        0.65 *
                            (0.5 +
                                0.5 *
                                    math.sin(
                                      phase * (0.8 + ((i * 7) % 5) * 0.2) +
                                          i * 0.45,
                                    ))
                  : 0.5;
              return Padding(
                padding: EdgeInsets.only(
                  right: i == widget.count - 1 ? 0 : widget.gap,
                ),
                child: Container(
                  width: widget.barWidth,
                  height: (baseHeight * scale).clamp(4.0, widget.maxHeight),
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
