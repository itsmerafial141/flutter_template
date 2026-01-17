import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_template/configs/colors/app_color.dart";

class ModernLoadingIndicator extends StatefulWidget {
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final Duration duration;

  const ModernLoadingIndicator({
    super.key,
    this.size = 40.0,
    this.color,
    this.backgroundColor,
    this.strokeWidth = 3.0,
    this.duration = const Duration(milliseconds: 1200),
  });

  @override
  State<ModernLoadingIndicator> createState() => _ModernLoadingIndicatorState();
}

class _ModernLoadingIndicatorState extends State<ModernLoadingIndicator>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Rotation animation
    _rotationController = AnimationController(duration: widget.duration, vsync: this);
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2.0 * pi,
    ).animate(CurvedAnimation(parent: _rotationController, curve: Curves.linear));

    // Pulse animation for scale effect
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    // Start animations
    _rotationController.repeat();
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_rotationAnimation, _pulseAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value,
            child: CustomPaint(
              size: Size(widget.size.w, widget.size.w),
              painter: ModernLoadingPainter(
                color: widget.color ?? AppColor.primary,
                backgroundColor:
                    widget.backgroundColor ??
                    (widget.color ?? AppColor.primary).withValues(alpha: 0.15),
                strokeWidth: widget.strokeWidth.w,
                progress: _rotationAnimation.value / (2 * pi),
              ),
            ),
          ),
        );
      },
    );
  }
}

class ModernLoadingPainter extends CustomPainter {
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;
  final double progress;

  ModernLoadingPainter({
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Active arc with gradient effect
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Create gradient paint
    final gradientPaint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [
          color.withValues(alpha: 0.1),
          color.withValues(alpha: 0.3),
          color,
          color,
          color.withValues(alpha: 0.3),
          color.withValues(alpha: 0.1),
        ],
        stops: const [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
      ).createShader(rect);

    // Draw the gradient arc
    canvas.drawArc(
      rect,
      -pi / 2, // Start from top
      2 * pi * 0.75, // Draw 75% of circle
      false,
      gradientPaint,
    );

    // Add glowing dot at the end of arc
    final dotAngle = -pi / 2 + (2 * pi * 0.75);
    final dotPosition = Offset(
      center.dx + radius * cos(dotAngle),
      center.dy + radius * sin(dotAngle),
    );

    // Outer glow
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);

    canvas.drawCircle(dotPosition, strokeWidth * 0.8, glowPaint);

    // Inner dot
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(dotPosition, strokeWidth * 0.5, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Alternative modern loading indicator with multiple rings
class MultiRingLoadingIndicator extends StatefulWidget {
  final double size;
  final Color? color;
  final int ringCount;

  const MultiRingLoadingIndicator({super.key, this.size = 40.0, this.color, this.ringCount = 3});

  @override
  State<MultiRingLoadingIndicator> createState() => _MultiRingLoadingIndicatorState();
}

class _MultiRingLoadingIndicatorState extends State<MultiRingLoadingIndicator>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(widget.ringCount, (index) {
      return AnimationController(
        duration: Duration(milliseconds: 1500 + (index * 200)),
        vsync: this,
      );
    });

    _animations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 2 * pi,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.linear));
    }).toList();

    // Start animations with staggered delay
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) {
          _controllers[i].repeat();
        }
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size.w,
      height: widget.size.w,
      child: Stack(
        alignment: Alignment.center,
        children: List.generate(widget.ringCount, (index) {
          final ringSize = widget.size * (0.4 + (index * 0.2));

          return AnimatedBuilder(
            animation: _animations[index],
            builder: (context, child) {
              return Transform.rotate(
                angle: _animations[index].value,
                child: Container(
                  width: ringSize.w,
                  height: ringSize.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: (widget.color ?? AppColor.primary).withValues(
                        alpha: 0.3 - (index * 0.1),
                      ),
                      width: 2.w,
                    ),
                  ),
                  child: CustomPaint(
                    painter: RingDotPainter(
                      color: widget.color ?? AppColor.primary,
                      angle: _animations[index].value,
                      alpha: 1.0 - (index * 0.2),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

class RingDotPainter extends CustomPainter {
  final Color color;
  final double angle;
  final double alpha;

  RingDotPainter({required this.color, required this.angle, required this.alpha});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    final dotPosition = Offset(center.dx + radius * cos(angle), center.dy + radius * sin(angle));

    final paint = Paint()
      ..color = color.withValues(alpha: alpha)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(dotPosition, 3.w, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
