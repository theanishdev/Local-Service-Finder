import 'package:flutter/material.dart';

class AppRoutes {
  static Route<T> fadeSlideRoute<T>(Widget page, {Duration duration = const Duration(milliseconds: 400)}) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 0.1);
        const end = Offset.zero;
        const curve = Curves.easeOutCubic;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: offsetAnimation,
            child: child,
          ),
        );
      },
    );
  }

  static Route<T> scaleFadeRoute<T>(Widget page, {Duration duration = const Duration(milliseconds: 350)}) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        var scaleTween = Tween<double>(begin: 0.95, end: 1.0).chain(
          CurveTween(curve: Curves.easeOutCubic),
        );
        var fadeTween = Tween<double>(begin: 0.0, end: 1.0).chain(
          CurveTween(curve: Curves.easeOut),
        );

        return ScaleTransition(
          scale: animation.drive(scaleTween),
          child: FadeTransition(
            opacity: animation.drive(fadeTween),
            child: child,
          ),
        );
      },
    );
  }
}

class StaggeredAnimationBuilder extends StatelessWidget {
  final List<Widget> children;
  final Duration duration;
  final Duration delay;
  final Curve curve;
  final Axis direction;
  final double offset;

  const StaggeredAnimationBuilder({
    super.key,
    required this.children,
    this.duration = const Duration(milliseconds: 500),
    this.delay = const Duration(milliseconds: 80),
    this.curve = Curves.easeOutCubic,
    this.direction = Axis.vertical,
    this.offset = 0.3,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(children.length, (index) {
        return _StaggeredItemWidget(
          index: index,
          delay: delay,
          duration: duration,
          curve: curve,
          direction: direction,
          offset: offset,
          child: children[index],
        );
      }),
    );
  }
}

class _StaggeredItemWidget extends StatefulWidget {
  final int index;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final Axis direction;
  final double offset;
  final Widget child;

  const _StaggeredItemWidget({
    required this.index,
    required this.delay,
    required this.duration,
    required this.curve,
    required this.direction,
    required this.offset,
    required this.child,
  });

  @override
  State<_StaggeredItemWidget> createState() => _StaggeredItemWidgetState();
}

class _StaggeredItemWidgetState extends State<_StaggeredItemWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );
    _slideAnimation = Tween<Offset>(
      begin: widget.direction == Axis.vertical
          ? Offset(0, widget.offset)
          : Offset(widget.offset, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

    Future.delayed(widget.delay * widget.index, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}

extension AnimatedWidgetExtension on Widget {
  Widget fadeIn({Duration duration = const Duration(milliseconds: 300), Curve curve = Curves.easeOut}) {
    return _FadeInWrapper(duration: duration, curve: curve, child: this);
  }

  Widget slideIn({Duration duration = const Duration(milliseconds: 400), Offset begin = const Offset(0, 0.2), Curve curve = Curves.easeOutCubic}) {
    return _SlideInWrapper(duration: duration, begin: begin, curve: curve, child: this);
  }

  Widget scaleIn({Duration duration = const Duration(milliseconds: 300), double begin = 0.9, Curve curve = Curves.easeOutBack}) {
    return _ScaleInWrapper(duration: duration, begin: begin, curve: curve, child: this);
  }
}

class _FadeInWrapper extends StatefulWidget {
  final Duration duration;
  final Curve curve;
  final Widget child;

  const _FadeInWrapper({
    required this.duration,
    required this.curve,
    required this.child,
  });

  @override
  State<_FadeInWrapper> createState() => _FadeInWrapperState();
}

class _FadeInWrapperState extends State<_FadeInWrapper> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation = CurvedAnimation(parent: _controller, curve: widget.curve);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _animation, child: widget.child);
  }
}

class _SlideInWrapper extends StatefulWidget {
  final Duration duration;
  final Offset begin;
  final Curve curve;
  final Widget child;

  const _SlideInWrapper({
    required this.duration,
    required this.begin,
    required this.curve,
    required this.child,
  });

  @override
  State<_SlideInWrapper> createState() => _SlideInWrapperState();
}

class _SlideInWrapperState extends State<_SlideInWrapper> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation = Tween<Offset>(begin: widget.begin, end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(position: _animation, child: widget.child);
  }
}

class _ScaleInWrapper extends StatefulWidget {
  final Duration duration;
  final double begin;
  final Curve curve;
  final Widget child;

  const _ScaleInWrapper({
    required this.duration,
    required this.begin,
    required this.curve,
    required this.child,
  });

  @override
  State<_ScaleInWrapper> createState() => _ScaleInWrapperState();
}

class _ScaleInWrapperState extends State<_ScaleInWrapper> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation = Tween<double>(begin: widget.begin, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _animation, child: widget.child);
  }
}