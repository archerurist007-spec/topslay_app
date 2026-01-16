import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Добавьте импорт

import 'home_state.dart'; // Убедитесь, что файл импортируется правильно
import 'home_event.dart'; // Добавьте импорт событий

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  // Добавляем явный конструктор
  HomeBloc() : super(HomeInitial());

  @override
  HomeState get initialState => HomeInitial();

  @override
  Stream<HomeState> mapEventToState(HomeEvent event) async* {
    if (event is LoadPostsEvent) {
      // Изменили имя события
      yield PostsLoading();
      try {
        // Здесь ваша логика загрузки данных
        final posts = await _fetchPosts();
        yield PostsLoaded(posts);
      } catch (e) {
        yield PostsError(e.toString());
      }
    }
  }

  // Добавляем приватный метод для загрузки постов
  Future<List<Post>> _fetchPosts() async {
    // Здесь реализуйте вашу логику загрузки данных
    // Например:
    // final response = await apiService.getPosts();
    // return response.posts;
    return Future.value([]); // Заглушка
  }
}

// Определяем событие загрузки постов
class LoadPostsEvent extends HomeEvent {}
