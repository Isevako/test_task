import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_task/features/home/domain/entities/home_item_entity.dart';
import 'package:test_task/features/home/presentation/constants/home_constants.dart';
import 'package:test_task/features/home/presentation/state/home_page_state.dart';
import 'package:test_task/features/home/presentation/widgets/home_list_item_widget.dart';
import 'package:test_task/features/home/riverpod/home_controller.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final HomePageState state = ref.watch(homeControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(HomeConstants.appBarTitle),
      ),
      body: ListView.builder(
        itemCount: state.items.length,
        itemBuilder: (BuildContext context, int index) {
          final HomeItemEntity item = state.items[index];

          return HomeListItemWidget(item: item);
        },
      ),
    );
  }
}
