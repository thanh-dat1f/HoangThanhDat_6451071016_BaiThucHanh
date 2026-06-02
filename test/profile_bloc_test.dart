import 'package:flutter_test/flutter_test.dart';
import 'package:th_movie_ticket_app/features/profile/data/models/profile_model.dart';
import 'package:th_movie_ticket_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/bloc/profile_event.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/bloc/profile_state.dart';

class MockProfileRepository implements ProfileRepository {
  ProfileInfoModel _info = const ProfileInfoModel(
    id: 1,
    name: 'Nguyễn Văn A',
    email: 'nva@example.com',
    location: 'TP. Hồ Chí Minh',
    avatarUrl: 'https://i.pravatar.cc/150',
    aboutMe: 'Xin chào, tôi là lập trình viên.',
    followers: '120',
    following: '80',
  );

  final List<WorkExperienceModel> _workExps = [
    const WorkExperienceModel(id: 1, title: 'Developer', company: 'FPT', duration: '2024 - Hiện tại'),
  ];

  final List<EducationModel> _edus = [
    const EducationModel(id: 1, major: 'Công nghệ phần mềm', institution: 'UTC2', duration: '2020 - 2024'),
  ];

  final List<SkillModel> _skills = [
    const SkillModel(id: 1, name: 'Flutter'),
  ];

  final List<LanguageModel> _langs = [
    const LanguageModel(id: 1, name: 'Tiếng Việt'),
  ];

  final List<AppreciationModel> _apps = [
    const AppreciationModel(id: 1, title: 'Nhân viên xuất sắc', award: 'FPT Software', year: '2025'),
  ];

  @override
  Future<ProfileInfoModel> getProfileInfo() async => _info;

  @override
  Future<void> updateProfileInfo(ProfileInfoModel info) async {
    _info = info;
  }

  @override
  Future<List<WorkExperienceModel>> getWorkExperiences() async => _workExps;

  @override
  Future<void> addWorkExperience(WorkExperienceModel exp) async {
    _workExps.add(WorkExperienceModel(
      id: _workExps.length + 1,
      title: exp.title,
      company: exp.company,
      duration: exp.duration,
    ));
  }

  @override
  Future<void> updateWorkExperience(WorkExperienceModel exp) async {
    final index = _workExps.indexWhere((element) => element.id == exp.id);
    if (index != -1) {
      _workExps[index] = exp;
    }
  }

  @override
  Future<void> deleteWorkExperience(int id) async {
    _workExps.removeWhere((element) => element.id == id);
  }

  @override
  Future<List<EducationModel>> getEducations() async => _edus;

  @override
  Future<void> addEducation(EducationModel edu) async {
    _edus.add(EducationModel(
      id: _edus.length + 1,
      major: edu.major,
      institution: edu.institution,
      duration: edu.duration,
    ));
  }

  @override
  Future<void> updateEducation(EducationModel edu) async {
    final index = _edus.indexWhere((element) => element.id == edu.id);
    if (index != -1) {
      _edus[index] = edu;
    }
  }

  @override
  Future<void> deleteEducation(int id) async {
    _edus.removeWhere((element) => element.id == id);
  }

  @override
  Future<List<SkillModel>> getSkills() async => _skills;

  @override
  Future<void> updateSkills(List<String> skillNames) async {
    _skills.clear();
    for (int i = 0; i < skillNames.length; i++) {
      _skills.add(SkillModel(id: i + 1, name: skillNames[i]));
    }
  }

  @override
  Future<List<LanguageModel>> getLanguages() async => _langs;

  @override
  Future<void> updateLanguages(List<String> langNames) async {
    _langs.clear();
    for (int i = 0; i < langNames.length; i++) {
      _langs.add(LanguageModel(id: i + 1, name: langNames[i]));
    }
  }

  @override
  Future<List<AppreciationModel>> getAppreciations() async => _apps;

  @override
  Future<void> addAppreciation(AppreciationModel app) async {
    _apps.add(AppreciationModel(
      id: _apps.length + 1,
      title: app.title,
      award: app.award,
      year: app.year,
    ));
  }

  @override
  Future<void> updateAppreciation(AppreciationModel app) async {
    final index = _apps.indexWhere((element) => element.id == app.id);
    if (index != -1) {
      _apps[index] = app;
    }
  }

  @override
  Future<void> deleteAppreciation(int id) async {
    _apps.removeWhere((element) => element.id == id);
  }
}

void main() {
  group('ProfileBloc Unit Tests', () {
    late MockProfileRepository repository;
    late ProfileBloc bloc;

    setUp(() {
      repository = MockProfileRepository();
      bloc = ProfileBloc(repository: repository);
    });

    tearDown(() {
      bloc.close();
    });

    test('Trạng thái ban đầu là ProfileInitial', () {
      expect(bloc.state, isA<ProfileInitial>());
    });

    test('Sự kiện LoadProfile tải dữ liệu và phát ProfileLoaded', () async {
      final expectedStates = [
        isA<ProfileLoading>(),
        isA<ProfileLoaded>(),
      ];

      expectLater(bloc.stream, emitsInOrder(expectedStates));
      bloc.add(LoadProfile());
    });

    test('Sự kiện UpdateProfileInfoEvent cập nhật thông tin và tải lại dữ liệu', () async {
      final updatedInfo = const ProfileInfoModel(
        id: 1,
        name: 'Nguyễn Văn B',
        email: 'nvb@example.com',
        location: 'Hà Nội',
        avatarUrl: 'https://i.pravatar.cc/150',
        aboutMe: 'Giới thiệu mới',
        followers: '200',
        following: '100',
      );

      final expectedStates = [
        isA<ProfileLoading>(), // Load ban đầu
        isA<ProfileLoaded>(),  // Sau Load ban đầu
        isA<ProfileLoaded>(),  // Dữ liệu mới đã được cập nhật
      ];

      expectLater(
        bloc.stream,
        emitsInOrder(expectedStates),
      ).then((_) {
        final loadedState = bloc.state as ProfileLoaded;
        expect(loadedState.profileInfo.name, 'Nguyễn Văn B');
        expect(loadedState.profileInfo.location, 'Hà Nội');
      });

      bloc.add(LoadProfile());
      // Đợi load hoàn thành trước khi cập nhật
      await Future.delayed(const Duration(milliseconds: 50));
      bloc.add(UpdateProfileInfoEvent(updatedInfo));
    });
  });
}
