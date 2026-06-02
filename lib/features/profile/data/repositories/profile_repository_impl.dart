import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_db_helper.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileDatabaseHelper _dbHelper;

  ProfileRepositoryImpl({ProfileDatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? ProfileDatabaseHelper.instance;

  @override
  Future<ProfileInfoModel?> getProfileInfo() => _dbHelper.getProfileInfo();

  @override
  Future<void> updateProfileInfo(ProfileInfoModel info) async {
    await _dbHelper.updateProfileInfo(info);
  }

  @override
  Future<List<WorkExperienceModel>> getWorkExperiences() => _dbHelper.getWorkExperiences();

  @override
  Future<void> addWorkExperience(WorkExperienceModel exp) async {
    await _dbHelper.insertWorkExperience(exp);
  }

  @override
  Future<void> updateWorkExperience(WorkExperienceModel exp) async {
    await _dbHelper.updateWorkExperience(exp);
  }

  @override
  Future<void> deleteWorkExperience(int id) async {
    await _dbHelper.deleteWorkExperience(id);
  }

  @override
  Future<List<EducationModel>> getEducations() => _dbHelper.getEducations();

  @override
  Future<void> addEducation(EducationModel edu) async {
    await _dbHelper.insertEducation(edu);
  }

  @override
  Future<void> updateEducation(EducationModel edu) async {
    await _dbHelper.updateEducation(edu);
  }

  @override
  Future<void> deleteEducation(int id) async {
    await _dbHelper.deleteEducation(id);
  }

  @override
  Future<List<SkillModel>> getSkills() => _dbHelper.getSkills();

  @override
  Future<void> updateSkills(List<String> skillNames) => _dbHelper.updateSkillsList(skillNames);

  @override
  Future<List<LanguageModel>> getLanguages() => _dbHelper.getLanguages();

  @override
  Future<void> updateLanguages(List<String> langNames) => _dbHelper.updateLanguagesList(langNames);

  @override
  Future<List<AppreciationModel>> getAppreciations() => _dbHelper.getAppreciations();

  @override
  Future<void> addAppreciation(AppreciationModel app) async {
    await _dbHelper.insertAppreciation(app);
  }

  @override
  Future<void> updateAppreciation(AppreciationModel app) async {
    await _dbHelper.updateAppreciation(app);
  }

  @override
  Future<void> deleteAppreciation(int id) async {
    await _dbHelper.deleteAppreciation(id);
  }
}
