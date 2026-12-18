import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../theme/index.dart';

/// 环形加载指示器。[value] 为 null 时持续旋转，否则按进度绘制。
class AntSpinner extends StatefulWidget {
  const AntSpinner({
    super.key,
    this.color,
    this.backgroundColor,
    this.value,
    this.size = 36,
    this.strokeWidth = 4,
  });

  final Color? color;
  final Color? backgroundColor;
  final double? value;
  final double size;
  final double strokeWidth;

  @override
  State<AntSpinner> createState() => _AntSpinnerState();
}

class _AntSpinnerState extends State<AntSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(AntSpinner oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    if (widget.value == null) {
      if (!_controller.isAnimating) _controller.repeat();
    } else {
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
    return SizedBox.square(
      dimension: widget.size,
      child: CustomPaint(
        painter: _SpinnerPainter(
          animation: _controller,
          value: widget.value,
          color: widget.color ?? AntTheme.of(context).colorPrimary,
          backgroundColor: widget.backgroundColor,
          strokeWidth: widget.strokeWidth,
        ),
      ),
    );
  }
}

class _SpinnerPainter extends CustomPainter {
  _SpinnerPainter({
    required this.animation,
    required this.value,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
  }) : super(repaint: animation);

  final Animation<double> animation;
  final double? value;
  final Color color;
  final Color? backgroundColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final Paint paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth;
    if (backgroundColor != null) {
      canvas.drawArc(
        rect,
        0,
        math.pi * 2,
        false,
        paint..color = backgroundColor!,
      );
    }
    final double t = animation.value;
    final double start = -math.pi / 2 + (value == null ? t * math.pi * 4 : 0);
    final double sweep =
        value == null
            ? math.pi * (0.1 + 1.4 * math.sin(t * math.pi))
            : math.pi * 2 * value!.clamp(0.0, 1.0);
    canvas.drawArc(rect, start, sweep, false, paint..color = color);
  }

  @override
  bool shouldRepaint(_SpinnerPainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.color != color ||
      oldDelegate.backgroundColor != backgroundColor ||
      oldDelegate.strokeWidth != strokeWidth;
}
