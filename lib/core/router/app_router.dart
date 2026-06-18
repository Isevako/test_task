import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_task/core/router/router_refresh_notifier.dart';
import 'package:test_task/features/home/presentation/pages/home_page.dart';
import 'package:test_task/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:test_task/features/onboarding/riverpod/onboarding_completed_provider.dart';
import 'package:test_task/features/paywall/presentation/pages/paywall_page.dart';
import 'package:test_task/features/paywall/riverpod/active_subscription_provider.dart';

part 'app_router.g.dart';

abstract final class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String paywall = '/paywall';
  static const String home = '/home';
}

@Riverpod(keepAlive: true)
class AppRouter extends _$AppRouter {
  late final RouterRefreshNotifier _refreshNotifier = RouterRefreshNotifier();

  @override
  GoRouter build() {
    ref.onDispose(_refreshNotifier.dispose);

    return GoRouter(
      initialLocation: AppRoutes.onboarding,
      refreshListenable: _refreshNotifier,
      redirect: _redirect,
      routes: <RouteBase>[
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (BuildContext context, GoRouterState state) {
            return const OnboardingPage();
          },
        ),
        GoRoute(
          path: AppRoutes.paywall,
          builder: (BuildContext context, GoRouterState state) {
            return const PaywallPage();
          },
        ),
        GoRoute(
          path: AppRoutes.home,
          builder: (BuildContext context, GoRouterState state) {
            return const HomePage();
          },
        ),
      ],
    );
  }

  void refresh() {
    _refreshNotifier.refresh();
  }

  Future<String?> _redirect(BuildContext context, GoRouterState state) async {
    final bool isOnboardingCompleted =
        await ref.read(onboardingCompletedProvider.future);

    final String location = state.matchedLocation;

    if (!isOnboardingCompleted) {
      return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
    }

    final bool hasSubscription =
        await ref.read(activeSubscriptionProvider.future).then(
              (subscription) => subscription != null,
            );

    if (!hasSubscription) {
      return location == AppRoutes.paywall ? null : AppRoutes.paywall;
    }

    if (location == AppRoutes.home) {
      return null;
    }

    return AppRoutes.home;
  }
}
