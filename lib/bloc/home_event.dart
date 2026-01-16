// home_event.dart
abstract class HomeEvent {}

class LoadPostsEvent extends HomeEvent {}

// Можно добавить другие события:
class RefreshPostsEvent extends HomeEvent {}

class DeletePostEvent extends HomeEvent {
  final int postId;
  DeletePostEvent(this.postId);
}
