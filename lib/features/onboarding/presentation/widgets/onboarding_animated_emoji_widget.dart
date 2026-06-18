import 'package:flutter/material.dart';

class OnboardingAnimatedEmojiWidget extends StatefulWidget {
  const OnboardingAnimatedEmojiWidget({
    required this.emoji,
    super.key,
  });

  final String emoji;

  @override
  State<OnboardingAnimatedEmojiWidget> createState() =>
      _OnboardingAnimatedEmojiWidgetState();
}

class _OnboardingAnimatedEmojiWidgetState
    extends State<OnboardingAnimatedEmojiWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _floatAnimation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.35),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                widget.emoji,
                style: const TextStyle(fontSize: 72),
              ),
            ),
          ),
        );
      },
    );
  }
}
