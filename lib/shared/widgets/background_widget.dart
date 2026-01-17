import "package:flutter/material.dart";
import "package:flutter_template/configs/colors/app_color.dart";

class _GradientBackground extends Background {
  final List<double>? stops;
  const _GradientBackground({
    super.key,
    super.child,
    super.fit = StackFit.expand,
    super.gradient,
    super.image,
    this.stops,
  }) : super._();

  @override
  Gradient? get buildGradient =>
      super.buildGradient ??
      LinearGradient(
        colors: [Colors.white, AppColor.primary.shade100],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: stops ?? [.1, 1],
      );
}

class Background extends StatelessWidget {
  final Widget? child;
  final StackFit fit;
  final Gradient? gradient;
  final DecorationImage? image;
  const Background._({
    super.key,
    this.child,
    this.fit = StackFit.expand,
    this.gradient,
    this.image,
  });

  factory Background({
    Key? key,
    Widget? child,
    StackFit fit = StackFit.expand,
    Gradient? gradient,
    DecorationImage? image,
  }) {
    return Background._(key: key, fit: fit, gradient: gradient, image: image, child: child);
  }
  const factory Background.gradient({
    Key? key,
    Widget? child,
    StackFit fit,
    Gradient? gradient,
    DecorationImage? image,
    List<double>? stops,
  }) = _GradientBackground;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: fit,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(image: image, gradient: buildGradient),
        ),
        child ?? const SizedBox.shrink(),
      ],
    );
  }

  Gradient? get buildGradient => gradient;
}
