import 'package:flutter/foundation.dart';

/// Notifies [GoRouter] to re-evaluate redirects after app state changes.
class RouterRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}
