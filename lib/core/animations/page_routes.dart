import 'package:flutter/material.dart';

class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  FadePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = 0.0;
            const end = 1.0;
            var fadeAnimation = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: Curves.easeInOut))
                .animate(animation);

            var slideAnimation = Tween<Offset>(
              begin: const Offset(0.0, 0.1),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ));

            return FadeTransition(
              opacity: fadeAnimation,
              child: SlideTransition(
                position: slideAnimation,
                child: child,
              ),
            );
          },
        );
}

class ScalePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  final Offset? center;

  ScalePageRoute({required this.page, this.center})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = 0.0;
            const end = 1.0;
            var scaleAnimation = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: Curves.easeOutExpo))
                .animate(animation);

            return ScaleTransition(
              scale: scaleAnimation,
              alignment: center != null ? Alignment(center.dx, center.dy) : Alignment.center,
              child: child,
            );
          },
        );
}
