import 'package:test_task/features/home/domain/entities/home_item_entity.dart';

abstract final class HomeConstants {
  static const int itemCount = 500;
  static const String appBarTitle = 'Главная';

  static const List<String> emojis = <String>[
    '🚀',
    '✨',
    '🎉',
    '💎',
    '🔥',
    '⭐️',
    '🌈',
    '🎯',
    '💡',
    '📱',
    '🎨',
    '🎵',
    '🍀',
    '🦄',
    '🌟',
    '⚡️',
    '🎁',
    '🏆',
    '💫',
    '🤖',
  ];

  static HomeItemEntity itemAt(int index) {
    return HomeItemEntity(
      id: index,
      emoji: emojis[index % emojis.length],
      title: 'Элемент ${index + 1}',
    );
  }

  static List<HomeItemEntity> buildItems() {
    return List<HomeItemEntity>.generate(
      itemCount,
      itemAt,
    );
  }
}
