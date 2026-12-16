import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:video_player/video_player.dart';

/// Plays the slide animation when requested, with line art as a fallback.
class NaariIntroIllustration extends StatefulWidget {
  const new({required this.slideIndex, this.playVideo = false, super.key});

  final int slideIndex;
  final bool playVideo;

  @override
  State<NaariIntroIllustration> createState() => _NaariIntroIllustrationState();
}

class _NaariIntroIllustrationState extends State<NaariIntroIllustration> {
  static const _videoAssets = <int, String>{
    0: 'assets/images/wireless_line_draw_4x.mp4',
    1: 'assets/images/audio_controls_4x.mp4',
    2: 'assets/images/global_voice_4x.mp4',
  };

  VideoPlayerController? _controller;
  Future<void>? _initialization;

  @override
  void initState() {
    super.initState();
    if (widget.playVideo) _startVideo();
  }

  @override
  void didUpdateWidget(covariant NaariIntroIllustration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slideIndex != widget.slideIndex ||
        oldWidget.playVideo != widget.playVideo) {
      _releaseController();
      if (widget.playVideo) _startVideo();
    }
  }

  void _startVideo() {
    final asset = _videoAssets[widget.slideIndex];
    if (asset == null) {
      throw ArgumentError.value(widget.slideIndex, 'slideIndex');
    }

    final controller = VideoPlayerController.asset(asset);
    _controller = controller;
    _initialization = _initializeController(controller);
  }

  Future<void> _initializeController(VideoPlayerController controller) async {
    await controller.initialize();
    if (!mounted || !identical(_controller, controller)) return;
    await controller.setLooping(true);
    await controller.setVolume(0);
    await controller.play();
  }

  void _releaseController() {
    final controller = _controller;
    _controller = null;
    _initialization = null;
    if (controller != null) unawaited(controller.dispose());
  }

  @override
  void dispose() {
    _releaseController();
    super.dispose();
  }

  Widget _buildStaticIllustration() {
    return CustomPaint(
      painter: _IntroSlidePainter(widget.slideIndex),
      size: Size.infinite,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final initialization = _initialization;
    if (controller == null || initialization == null) {
      return _buildStaticIllustration();
    }

    return FutureBuilder<void>(
      future: initialization,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Stack(
            children: [
              Positioned.fill(child: _buildStaticIllustration()),
              const Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  'Animation unavailable',
                  style: TextStyle(color: NaariColors.creamText),
                ),
              ),
            ],
          );
        }
        if (snapshot.connectionState != ConnectionState.done ||
            !controller.value.isInitialized) {
          return _buildStaticIllustration();
        }

        return Center(
          child: AspectRatio(
            aspectRatio: controller.value.aspectRatio,
            child: VideoPlayer(controller),
          ),
        );
      },
    );
  }
}

class NaariWelcomeLineArt extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _WelcomeLineArtPainter(), size: Size.infinite);
  }
}

class _IntroSlidePainter extends CustomPainter {
  new(this.slideIndex);
  final int slideIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 320;
    final sy = size.height / 240;
    final scale = sx < sy ? sx : sy;
    final dx = (size.width - 320 * scale) / 2;
    final dy = (size.height - 240 * scale) / 2;

    canvas
      ..save()
      ..translate(dx, dy)
      ..scale(scale);

    final stroke = Paint()
      ..color = NaariColors.creamText
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fill = Paint()
      ..color = NaariColors.creamText
      ..style = PaintingStyle.fill;

    if (slideIndex == 0) {
      _paintSlide0(canvas, stroke, fill);
    } else if (slideIndex == 1) {
      _paintSlide1(canvas, stroke, fill);
    } else {
      _paintSlide2(canvas, stroke, fill);
    }

    canvas.restore();
  }

  void _paintSlide0(Canvas canvas, Paint stroke, Paint fill) {
    final head = Path()
      ..moveTo(120, 60)
      ..cubicTo(134, 36, 166, 30, 190, 44)
      ..cubicTo(208, 54, 216, 74, 212, 94)
      ..cubicTo(211, 102, 206, 106, 205, 112)
      ..cubicTo(210, 114, 213, 118, 211, 122)
      ..cubicTo(208, 125, 204, 125, 202, 128)
      ..cubicTo(205, 132, 206, 136, 203, 139)
      ..cubicTo(199, 142, 195, 141, 192, 145)
      ..cubicTo(196, 151, 195, 159, 189, 164)
      ..cubicTo(181, 170, 169, 172, 159, 170);

    final hair = Path()
      ..moveTo(126, 60)
      ..cubicTo(112, 68, 102, 84, 104, 102)
      ..cubicTo(106, 116, 114, 124, 126, 128);

    final eye = Path()
      ..moveTo(156, 78)
      ..quadraticBezierTo(169, 74, 182, 78);

    final shoulder = Path()
      ..moveTo(40, 240)
      ..cubicTo(56, 200, 90, 182, 140, 182)
      ..cubicTo(164, 182, 184, 186, 202, 196);

    canvas
      ..drawCircle(const Offset(98, 70), 24, stroke)
      ..drawCircle(const Offset(80, 90), 4, stroke)
      ..drawCircle(const Offset(86, 102), 4, stroke)
      ..drawCircle(const Offset(96, 110), 4, stroke)
      ..drawCircle(const Offset(166, 64), 3, fill)
      ..drawPath(head, stroke)
      ..drawPath(hair, stroke)
      ..drawPath(eye, stroke)
      ..drawPath(shoulder, stroke)
      ..save()
      ..translate(239, 144)
      ..rotate(0.21)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-17, -32, 34, 64),
          const Radius.circular(7),
        ),
        stroke,
      )
      ..restore();

    for (var i = 0; i < 3; i++) {
      final dy = i * 14.0;
      final wave = Path()
        ..moveTo(258 + i * 4.0, 96 - dy)
        ..quadraticBezierTo(268 + i * 6.0, 89 - dy, 286 + i * 15.0, 90 - dy);
      canvas.drawPath(wave, stroke);
    }
  }

  void _paintSlide1(Canvas canvas, Paint stroke, Paint fill) {
    final shoulder = Path()
      ..moveTo(30, 240)
      ..cubicTo(38, 200, 64, 178, 100, 174);

    canvas
      ..drawArc(const Rect.fromLTWH(54, 64, 76, 56), 3.14, 3.14, false, stroke)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(42, 90, 14, 28),
          const Radius.circular(7),
        ),
        stroke,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(128, 90, 14, 28),
          const Radius.circular(7),
        ),
        stroke,
      )
      ..drawCircle(const Offset(92, 86), 3, fill)
      ..drawArc(const Rect.fromLTWH(76, 98, 22, 10), 3.4, 2.6, false, stroke)
      ..drawPath(shoulder, stroke);

    const heights = [10.0, 42.0, 26.0, 58.0, 38.0, 22.0, 46.0, 26.0];
    final wavePaint = Paint()
      ..color = NaariColors.creamText
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < heights.length; i++) {
      final x = 150.0 + i * 10.0;
      canvas.drawLine(
        Offset(x, 142 - heights[i] / 2),
        Offset(x, 142 + heights[i] / 2),
        wavePaint,
      );
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(150, 168, 150, 52),
        const Radius.circular(6),
      ),
      stroke,
    );
    const faderYs = [190.0, 180.0, 198.0, 186.0, 194.0];
    for (var i = 0; i < 5; i++) {
      final x = 170.0 + i * 26.0;
      canvas
        ..drawLine(Offset(x, 176), Offset(x, 212), stroke)
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x - 8, faderYs[i], 16, 9),
            const Radius.circular(2),
          ),
          fill,
        );
    }
  }

  void _paintSlide2(Canvas canvas, Paint stroke, Paint fill) {
    final head = Path()
      ..moveTo(78, 96)
      ..cubicTo(88, 78, 112, 72, 130, 84)
      ..cubicTo(144, 92, 150, 108, 147, 124)
      ..cubicTo(145, 136, 136, 150, 120, 158);

    final shoulder = Path()
      ..moveTo(10, 240)
      ..cubicTo(22, 206, 52, 186, 94, 184)
      ..cubicTo(120, 183, 142, 188, 160, 200);

    canvas
      ..drawCircle(const Offset(232, 66), 46, stroke)
      ..drawLine(const Offset(186, 66), const Offset(278, 66), stroke)
      ..drawOval(const Rect.fromLTWH(212, 20, 40, 92), stroke)
      ..drawArc(const Rect.fromLTWH(196, 36, 72, 24), 0.2, 2.7, false, stroke)
      ..drawArc(const Rect.fromLTWH(196, 72, 72, 24), 3.3, 2.7, false, stroke)
      ..drawCircle(const Offset(62, 106), 20, stroke)
      ..drawCircle(const Offset(116, 100), 2.5, fill)
      ..drawCircle(const Offset(48, 122), 3.5, stroke)
      ..drawCircle(const Offset(54, 132), 3.5, stroke)
      ..drawCircle(const Offset(64, 138), 3.5, stroke)
      ..drawPath(head, stroke)
      ..drawPath(shoulder, stroke)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(150, 150, 14, 26),
          const Radius.circular(7),
        ),
        stroke,
      )
      ..drawLine(const Offset(157, 176), const Offset(157, 228), stroke)
      ..drawLine(const Offset(143, 228), const Offset(171, 228), stroke);

    for (var i = 0; i < 3; i++) {
      final x = 196.0 + i * 36.0;
      canvas.drawArc(Rect.fromLTWH(x, 226, 36, 20), 3.4, 2.6, false, stroke);
    }
  }

  @override
  bool shouldRepaint(covariant _IntroSlidePainter oldDelegate) =>
      oldDelegate.slideIndex != slideIndex;
}

class _WelcomeLineArtPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 300;
    final sy = size.height / 300;
    final scale = sx < sy ? sx : sy;
    final dx = (size.width - 300 * scale) / 2;
    final dy = (size.height - 300 * scale) / 2;

    final paint = Paint()
      ..color = NaariColors.lineArtBg
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final left = Path()
      ..moveTo(112, 300)
      ..quadraticBezierTo(122, 210, 150, 162);
    final right = Path()
      ..moveTo(188, 300)
      ..quadraticBezierTo(178, 210, 150, 162);

    canvas
      ..save()
      ..translate(dx, dy)
      ..scale(scale)
      ..drawCircle(const Offset(150, 92), 44, paint)
      ..drawArc(const Rect.fromLTWH(102, 34, 96, 86), 3.1, 3.2, false, paint)
      ..drawLine(const Offset(150, 136), const Offset(150, 162), paint)
      ..drawPath(left, paint)
      ..drawPath(right, paint)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(216, 70, 20, 34),
          const Radius.circular(10),
        ),
        paint,
      )
      ..drawLine(const Offset(226, 104), const Offset(226, 126), paint)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
