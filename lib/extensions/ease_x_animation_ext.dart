import 'package:flutter/material.dart';

/// 🎬 EaseX Animation Extensions
extension EaseXAnimation on Widget {
  /// Fade in animation
  Widget fadeIn({
    Duration duration = const Duration(milliseconds: 300),
    Duration delay = Duration.zero,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Slide in from bottom animation
  Widget slideInFromBottom({
    Duration duration = const Duration(milliseconds: 300),
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: Offset(0, offset / 100), end: Offset.zero),
      duration: duration,
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Slide in from top animation
  Widget slideInFromTop({
    Duration duration = const Duration(milliseconds: 300),
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: Offset(0, -offset / 100), end: Offset.zero),
      duration: duration,
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Slide in from left animation
  Widget slideInFromLeft({
    Duration duration = const Duration(milliseconds: 300),
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: Offset(-offset / 100, 0), end: Offset.zero),
      duration: duration,
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Slide in from right animation
  Widget slideInFromRight({
    Duration duration = const Duration(milliseconds: 300),
    double offset = 100.0,
  }) {
    return TweenAnimationBuilder<Offset>(
      tween: Tween(begin: Offset(offset / 100, 0), end: Offset.zero),
      duration: duration,
      builder: (context, value, child) {
        return FractionalTranslation(
          translation: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Scale animation
  Widget scaleIn({
    Duration duration = const Duration(milliseconds: 300),
    double beginScale = 0.0,
    double endScale = 1.0,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: beginScale, end: endScale),
      duration: duration,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: this,
    );
  }

  /// Rotation animation
  Widget rotateIn({
    Duration duration = const Duration(milliseconds: 300),
    double beginAngle = 0.0,
    double endAngle = 1.0,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: beginAngle, end: endAngle),
      duration: duration,
      builder: (context, value, child) {
        return Transform.rotate(
          angle: value * 3.14159265359, // Convert to radians
          child: child,
        );
      },
      child: this,
    );
  }

  /// Bounce animation
  Widget bounce({
    Duration duration = const Duration(milliseconds: 800),
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 1.0 - (0.1 * (1.0 - value).abs()),
          child: child,
        );
      },
      child: this,
    );
  }

  /// Shake animation
  Widget shake({
    Duration duration = const Duration(milliseconds: 500),
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(
            (1.0 - value) * 10 * (value % 0.5 == 0 ? 1 : -1),
            0.0,
          ),
          child: child,
        );
      },
      child: this,
    );
  }
}

/// 🎯 Animation Controller Extensions
extension EaseXAnimationController on AnimationController {
  /// Easy bounce in animation
  Future<void> bounceIn() async {
    await forward();
    await reverse();
    await forward();
  }

  /// Easy pulse animation
  Future<void> pulse({int repeatCount = 3}) async {
    for (int i = 0; i < repeatCount; i++) {
      await forward();
      await reverse();
    }
  }
}
