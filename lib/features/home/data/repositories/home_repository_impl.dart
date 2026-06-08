import '../../domain/entities/home_item.dart';
import '../../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  @override
  List<HomeItem> getItems() {
    return List.generate(
      10,
      (index) => HomeItem(
        id: index + 1,
        title: 'Карточка ${index + 1}',
        subtitle: 'Описание элемента ${index + 1}',
      ),
    );
  }
}
