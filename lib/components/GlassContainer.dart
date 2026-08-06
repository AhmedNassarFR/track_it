import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:track_it/AppColors.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? height;
  final double? width;
  final double borderRadius;
  final double blurSigma;
  final Color? fillColor;
  final Color? borderColor;

  final bool isPopup;

  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.height,
    this.width,
    this.borderRadius = 20,
    this.blurSigma = 0,
    this.fillColor,
    this.borderColor,
    this.isPopup = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveFill = fillColor ?? (isPopup ? AppColors.popupFill : AppColors.glassFill);
    final effectiveBorder = borderColor ?? (isPopup ? AppColors.white.withValues(alpha: 0.18) : AppColors.glassBorder);
    final effectiveBlur = blurSigma > 0 ? blurSigma : (isPopup ? 20.0 : 0.0);

    final innerContainer = Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: effectiveFill,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: effectiveBorder,
          width: 1,
        ),
      ),
      child: child,
    );

    if (effectiveBlur <= 0) {
      return Container(
        margin: margin,
        height: height,
        width: width,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: innerContainer,
        ),
      );
    }

    return Container(
      margin: margin,
      height: height,
      width: width,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: effectiveBlur, sigmaY: effectiveBlur),
          child: innerContainer,
        ),
      ),
    );
  }
}


