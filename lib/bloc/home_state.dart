// home_state.dart
abstract class HomeState {}

class HomeInitial extends HomeState {}

class PostsLoading extends HomeState {}

class PostsLoaded extends HomeState {
  final List<Post> posts; // Указали конкретный тип
  PostsLoaded(this.posts);
}

class PostsError extends HomeState {
  final String errorMessage;
  PostsError(this.errorMessage);
}
