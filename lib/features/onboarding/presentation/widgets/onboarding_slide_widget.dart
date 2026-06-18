import 'package:flutter/material.dart';
import 'package:test_task/features/onboarding/domain/entities/onboarding_slide_entity.dart';
import 'package:test_task/features/onboarding/presentation/widgets/onboarding_animated_emoji_widget.dart';

class OnboardingSlideWidget extends StatelessWidget {
  const OnboardingSlideWidget({
    required this.slide,
    super.key,
  });

  final OnboardingSlideEntity slide;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          OnboardingAnimatedEmojiWidget(emoji: slide.emoji),
          const SizedBox(height: 48),
          Text(
            slide.title,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            slide.description,
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
