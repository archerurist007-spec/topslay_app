// models.dart
// Этот файл служит точкой входа для всех моделей
// и экспортирует их, чтобы можно было импортировать сразу все модели

// Используем экспорт с указанием конкретных типов
export 'user.dart' show User;
export 'post.dart' show Post;
export 'comment.dart' show Comment;

// Дополнительно можно добавить вспомогательные функции
// или типы, которые используются во всех моделях

// Пример дополнительных типов:
typedef UserId = String;
typedef PostId = String;
typedef CommentId = String;

// Константы нужно переименовать в camelCase
const String defaultProfilePicture = 'assets/images/default_profile.png';
const String defaultBio = 'Привет! Это мой профиль в TOPSTAY';
