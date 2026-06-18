import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_task/core/failures/failure.dart';
import 'package:test_task/core/router/app_router.dart';
import 'package:test_task/features/onboarding/presentation/state/onboarding_page_state.dart';
import 'package:test_task/features/onboarding/presentation/widgets/onboarding_bottom_bar_widget.dart';
import 'package:test_task/features/onboarding/presentation/widgets/onboarding_slide_widget.dart';
import 'package:test_task/features/onboarding/riverpod/onboarding_completed_provider.dart';
import 'package:test_task/features/onboarding/riverpod/onboarding_controller.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(onboardingCompletedProvider.notifier).markCompletedOnVisit();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    ref.read(onboardingControllerProvider.notifier).setCurrentPage(index);
  }

  void _onNextPressed(OnboardingPageState state) {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onContinuePressed() {
    ref.read(appRouterProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<bool>>(onboardingCompletedProvider, (
      AsyncValue<bool>? previous,
      AsyncValue<bool> next,
    ) {
      if (!next.hasError) {
        return;
      }

      final Object error = next.error!;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error is Failure ? error.message : 'Не удалось сохранить прогресс',
          ),
        ),
      );
    });

    final OnboardingPageState state = ref.watch(onboardingControllerProvider);

    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: state.slides.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (BuildContext context, int index) {
                return OnboardingSlideWidget(slide: state.slides[index]);
              },
            ),
          ),
          OnboardingBottomBarWidget(
            pageCount: state.slides.length,
            currentPageIndex: state.currentPageIndex,
            isLastPage: state.isLastPage,
            onNextPressed: () => _onNextPressed(state),
            onContinuePressed: _onContinuePressed,
          ),
        ],
      ),
    );
  }
}
