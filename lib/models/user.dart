// models/user.dart
class User {
  final String id;
  final String username;
  final String profilePicture;
  final String email;
  final String bio;
  final List<String> followers;
  final List<String> following;

  User({
    required this.id,
    required this.username,
    required this.profilePicture,
    required this.email,
    required this.bio,
    required this.followers,
    required this.following,
  });
}
