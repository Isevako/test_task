import 'package:test_task/features/home/domain/entities/home_item_entity.dart';

class HomePageState {
  const HomePageState({
    required this.items,
  });

  final List<HomeItemEntity> items;
}
