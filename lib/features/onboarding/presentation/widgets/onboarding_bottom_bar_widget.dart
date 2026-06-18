import 'package:flutter/material.dart';
import 'package:test_task/features/onboarding/presentation/constants/onboarding_constants.dart';

class OnboardingBottomBarWidget extends StatelessWidget {
  const OnboardingBottomBarWidget({
    required this.pageCount,
    required this.currentPageIndex,
    required this.isLastPage,
    required this.onNextPressed,
    required this.onContinuePressed,
    super.key,
  });

  final int pageCount;
  final int currentPageIndex;
  final bool isLastPage;
  final VoidCallback onNextPressed;
  final VoidCallback onContinuePressed;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List<Widget>.generate(pageCount, (int index) {
              final bool isActive = index == currentPageIndex;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isActive
                      ? colorScheme.primary
                      : colorScheme.outline.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: isLastPage ? onContinuePressed : onNextPressed,
              child: Text(
                isLastPage
                    ? OnboardingConstants.continueButtonLabel
                    : OnboardingConstants.nextButtonLabel,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
