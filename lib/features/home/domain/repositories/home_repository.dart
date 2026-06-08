import '../entities/home_item.dart';

abstract class HomeRepository {
  List<HomeItem> getItems();
}
