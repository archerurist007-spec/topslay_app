import 'package:flutter_test/flutter_test.dart';
import 'package:topslay_app/models/user.dart'; // Убедитесь, что путь верный

void main() {
  group('User Model Tests', () {
    test('Create a new User', () {
      final user = User(
        id: '1',
        username: 'testuser',
        profilePicture: 'url',
        email: 'test@example.com',
        bio: 'Test bio',
        followers: ['follower1'],
        following: ['following1'],
      );

      expect(user.id, '1');
      expect(user.username, 'testuser');
    });
  });
}
