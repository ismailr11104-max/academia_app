import 'package:academia_app/core/utils/colors_app.dart';
import 'package:flutter/material.dart';

class AuthBackground extends StatefulWidget {
  final Widget child;

  const AuthBackground({super.key, required this.child});

  @override
  State<AuthBackground> createState() => _AuthBackgroundState();
}

class _AuthBackgroundState extends State<AuthBackground>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _controller;
  late final Animation<double> _floatAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    final animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutSine,
    );

    _floatAnimation = Tween<double>(begin: -20, end: 20).animate(animation);

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.08).animate(animation);

    _updateAnimation();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _updateAnimation();
  }

  void _updateAnimation() {
    if (!mounted) return;

    if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
      if (!_controller.isAnimating) {
        _controller.repeat(reverse: true);
      }
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorsApp.scaffoldBg,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: -80 + _floatAnimation.value,
                      left: -90 - (_floatAnimation.value * 0.6),
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: const _BackgroundCircle(),
                      ),
                    ),
                    Positioned(
                      top: 150 - _floatAnimation.value,
                      right: -110 + (_floatAnimation.value * 0.6),
                      child: Transform.scale(
                        scale: 2 - _scaleAnimation.value,
                        child: const _BackgroundCircle(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SafeArea(child: widget.child),
        ],
      ),
    );
  }
}

class _BackgroundCircle extends StatelessWidget {
  const _BackgroundCircle();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 260,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ColorsApp.primary.withValues(alpha: 0.15),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
