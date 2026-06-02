import 'package:equatable/equatable.dart';
import 'package:th_movie_ticket_app/features/profile/data/models/profile_model.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final ProfileInfoModel profileInfo;
  final List<WorkExperienceModel> workExperiences;
  final List<EducationModel> educations;
  final List<SkillModel> skills;
  final List<LanguageModel> languages;
  final List<AppreciationModel> appreciations;

  const ProfileLoaded({
    required this.profileInfo,
    required this.workExperiences,
    required this.educations,
    required this.skills,
    required this.languages,
    required this.appreciations,
  });

  @override
  List<Object?> get props => [
        profileInfo,
        workExperiences,
        educations,
        skills,
        languages,
        appreciations,
      ];

  ProfileLoaded copyWith({
    ProfileInfoModel? profileInfo,
    List<WorkExperienceModel>? workExperiences,
    List<EducationModel>? educations,
    List<SkillModel>? skills,
    List<LanguageModel>? languages,
    List<AppreciationModel>? appreciations,
  }) {
    return ProfileLoaded(
      profileInfo: profileInfo ?? this.profileInfo,
      workExperiences: workExperiences ?? this.workExperiences,
      educations: educations ?? this.educations,
      skills: skills ?? this.skills,
      languages: languages ?? this.languages,
      appreciations: appreciations ?? this.appreciations,
    );
  }
}

class ProfileError extends ProfileState {
  final String message;
  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}
