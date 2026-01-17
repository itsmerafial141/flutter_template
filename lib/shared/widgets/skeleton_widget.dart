import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";

class Skeleton extends StatelessWidget {
  final double? width;
  final double? height;
  final Color? color;
  final BorderRadiusGeometry? borderRadius;

  const Skeleton._({this.width, this.height, this.color, this.borderRadius});
  factory Skeleton({
    double? width,
    double? height,
    Color? color,
    BorderRadiusGeometry? borderRadius,
  }) => Skeleton._(width: width, height: height, color: color, borderRadius: borderRadius);

  const factory Skeleton.fromWidget({
    double? width,
    double? height,
    Color? color,
    BorderRadiusGeometry? borderRadius,
    Widget? child,
  }) = _SkeletonFromWidget;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: borderRadius ?? BorderRadius.circular(12.r),
      ),
      child: buildChild(),
    );
  }

  Widget buildChild() => SizedBox(width: width, height: height);
}

class _SkeletonFromWidget extends Skeleton {
  final Widget? child;
  const _SkeletonFromWidget({
    super.width,
    super.height,
    super.color,
    super.borderRadius,
    this.child,
  }) : super._();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child ?? const SizedBox(),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color ?? Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: borderRadius ?? BorderRadius.circular(12.r),
            ),
          ),
        ),
      ],
    );
  }
}
