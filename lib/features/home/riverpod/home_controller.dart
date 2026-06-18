import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:test_task/features/home/presentation/constants/home_constants.dart';
import 'package:test_task/features/home/presentation/state/home_page_state.dart';

part 'home_controller.g.dart';

@Riverpod(keepAlive: true)
class HomeController extends _$HomeController {
  @override
  HomePageState build() {
    return HomePageState(
      items: HomeConstants.buildItems(),
    );
  }
}
