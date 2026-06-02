import 'package:flutter_test/flutter_test.dart';
import 'package:th_movie_ticket_app/features/profile/data/models/profile_model.dart';

void main() {
  group('Profile Model Serialization & Deserialization Unit Tests', () {
    test('ProfileInfoModel toMap and fromMap conversion works correctly', () {
      const model = ProfileInfoModel(
        id: 1,
        name: 'Nguyễn Văn A',
        email: 'nva@example.com',
        location: 'Hà Nội',
        avatarUrl: 'https://avatar.url',
        aboutMe: 'Lập trình viên Flutter',
        followers: '150',
        following: '99',
      );

      final map = model.toMap();
      expect(map['name'], 'Nguyễn Văn A');
      expect(map['email'], 'nva@example.com');
      expect(map['location'], 'Hà Nội');
      expect(map['avatar_url'], 'https://avatar.url');
      expect(map['about_me'], 'Lập trình viên Flutter');
      expect(map['followers'], '150');
      expect(map['following'], '99');

      final deserialized = ProfileInfoModel.fromMap(map);
      expect(deserialized.name, model.name);
      expect(deserialized.email, model.email);
      expect(deserialized.location, model.location);
      expect(deserialized.avatarUrl, model.avatarUrl);
      expect(deserialized.aboutMe, model.aboutMe);
      expect(deserialized.followers, model.followers);
      expect(deserialized.following, model.following);
    });

    test('WorkExperienceModel toMap and fromMap conversion works correctly', () {
      const model = WorkExperienceModel(
        id: 42,
        title: 'Senior Flutter Dev',
        company: 'VNG Corp',
        duration: '2023 - 2026',
      );

      final map = model.toMap();
      expect(map['id'], 42);
      expect(map['title'], 'Senior Flutter Dev');
      expect(map['company'], 'VNG Corp');
      expect(map['duration'], '2023 - 2026');

      final deserialized = WorkExperienceModel.fromMap(map);
      expect(deserialized.id, 42);
      expect(deserialized.title, model.title);
      expect(deserialized.company, model.company);
      expect(deserialized.duration, model.duration);
    });
  });
}
