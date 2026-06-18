import 'package:flutter/material.dart';
import 'package:test_task/features/home/domain/entities/home_item_entity.dart';

class HomeListItemWidget extends StatelessWidget {
  const HomeListItemWidget({
    required this.item,
    super.key,
  });

  final HomeItemEntity item;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListTile(
      leading: Text(
        item.emoji,
        style: const TextStyle(fontSize: 28),
      ),
      title: Text(
        item.title,
        style: textTheme.bodyLarge,
      ),
    );
  }
}
