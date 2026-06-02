import 'package:th_movie_ticket_app/features/profile/data/models/profile_model.dart';

abstract class ProfileRepository {
  Future<ProfileInfoModel?> getProfileInfo();
  Future<void> updateProfileInfo(ProfileInfoModel info);

  Future<List<WorkExperienceModel>> getWorkExperiences();
  Future<void> addWorkExperience(WorkExperienceModel exp);
  Future<void> updateWorkExperience(WorkExperienceModel exp);
  Future<void> deleteWorkExperience(int id);

  Future<List<EducationModel>> getEducations();
  Future<void> addEducation(EducationModel edu);
  Future<void> updateEducation(EducationModel edu);
  Future<void> deleteEducation(int id);

  Future<List<SkillModel>> getSkills();
  Future<void> updateSkills(List<String> skillNames);

  Future<List<LanguageModel>> getLanguages();
  Future<void> updateLanguages(List<String> langNames);

  Future<List<AppreciationModel>> getAppreciations();
  Future<void> addAppreciation(AppreciationModel app);
  Future<void> updateAppreciation(AppreciationModel app);
  Future<void> deleteAppreciation(int id);
}
