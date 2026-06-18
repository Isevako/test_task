import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_task/core/failures/failure.dart';
import 'package:test_task/features/paywall/domain/entities/subscription_entity.dart';
import 'package:test_task/features/paywall/presentation/constants/paywall_constants.dart';
import 'package:test_task/features/paywall/presentation/state/paywall_page_state.dart';
import 'package:test_task/features/paywall/presentation/widgets/paywall_plan_card_widget.dart';
import 'package:test_task/features/paywall/riverpod/active_subscription_provider.dart';
import 'package:test_task/features/paywall/riverpod/paywall_controller.dart';

class PaywallPage extends ConsumerWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<SubscriptionEntity?>>(
      activeSubscriptionProvider,
      (AsyncValue<SubscriptionEntity?>? previous,
          AsyncValue<SubscriptionEntity?> next) {
        if (!next.hasError) {
          return;
        }

        final Object error = next.error!;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              error is Failure
                  ? error.message
                  : PaywallConstants.purchaseErrorFallback,
            ),
          ),
        );
      },
    );

    final PaywallPageState state = ref.watch(paywallControllerProvider);
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                PaywallConstants.title,
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                PaywallConstants.subtitle,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.65),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: state.plans
                    .map(
                      (plan) => PaywallPlanCardWidget(
                        plan: plan,
                        isSelected: plan.type == state.selectedPlanType,
                        onTap: () => ref
                            .read(paywallControllerProvider.notifier)
                            .selectPlan(plan.type),
                      ),
                    )
                    .toList(),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isPurchasing
                      ? null
                      : () => ref
                          .read(activeSubscriptionProvider.notifier)
                          .purchaseSelectedPlan(),
                  child: state.isPurchasing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(PaywallConstants.continueButtonLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
