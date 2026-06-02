import 'package:equatable/equatable.dart';
import 'package:th_movie_ticket_app/features/profile/data/models/profile_model.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfile extends ProfileEvent {}

class UpdateProfileInfoEvent extends ProfileEvent {
  final ProfileInfoModel profileInfo;
  const UpdateProfileInfoEvent(this.profileInfo);

  @override
  List<Object?> get props => [profileInfo];
}

class AddWorkExperienceEvent extends ProfileEvent {
  final WorkExperienceModel experience;
  const AddWorkExperienceEvent(this.experience);

  @override
  List<Object?> get props => [experience];
}

class UpdateWorkExperienceEvent extends ProfileEvent {
  final WorkExperienceModel experience;
  const UpdateWorkExperienceEvent(this.experience);

  @override
  List<Object?> get props => [experience];
}

class DeleteWorkExperienceEvent extends ProfileEvent {
  final int id;
  const DeleteWorkExperienceEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class AddEducationEvent extends ProfileEvent {
  final EducationModel education;
  const AddEducationEvent(this.education);

  @override
  List<Object?> get props => [education];
}

class UpdateEducationEvent extends ProfileEvent {
  final EducationModel education;
  const UpdateEducationEvent(this.education);

  @override
  List<Object?> get props => [education];
}

class DeleteEducationEvent extends ProfileEvent {
  final int id;
  const DeleteEducationEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class UpdateSkillsEvent extends ProfileEvent {
  final List<String> skillNames;
  const UpdateSkillsEvent(this.skillNames);

  @override
  List<Object?> get props => [skillNames];
}

class UpdateLanguagesEvent extends ProfileEvent {
  final List<String> langNames;
  const UpdateLanguagesEvent(this.langNames);

  @override
  List<Object?> get props => [langNames];
}

class AddAppreciationEvent extends ProfileEvent {
  final AppreciationModel appreciation;
  const AddAppreciationEvent(this.appreciation);

  @override
  List<Object?> get props => [appreciation];
}

class UpdateAppreciationEvent extends ProfileEvent {
  final AppreciationModel appreciation;
  const UpdateAppreciationEvent(this.appreciation);

  @override
  List<Object?> get props => [appreciation];
}

class DeleteAppreciationEvent extends ProfileEvent {
  final int id;
  const DeleteAppreciationEvent(this.id);

  @override
  List<Object?> get props => [id];
}
