import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/profile_repository.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _repository;

  ProfileBloc({required ProfileRepository repository})
      : _repository = repository,
        super(ProfileInitial()) {
    on<LoadProfile>(_onLoadProfile);
    on<UpdateProfileInfoEvent>(_onUpdateProfileInfo);
    on<AddWorkExperienceEvent>(_onAddWorkExperience);
    on<UpdateWorkExperienceEvent>(_onUpdateWorkExperience);
    on<DeleteWorkExperienceEvent>(_onDeleteWorkExperience);
    on<AddEducationEvent>(_onAddEducation);
    on<UpdateEducationEvent>(_onUpdateEducation);
    on<DeleteEducationEvent>(_onDeleteEducation);
    on<UpdateSkillsEvent>(_onUpdateSkills);
    on<UpdateLanguagesEvent>(_onUpdateLanguages);
    on<AddAppreciationEvent>(_onAddAppreciation);
    on<UpdateAppreciationEvent>(_onUpdateAppreciation);
    on<DeleteAppreciationEvent>(_onDeleteAppreciation);
  }

  Future<void> _onLoadProfile(LoadProfile event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not load profile: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateProfileInfo(UpdateProfileInfoEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.updateProfileInfo(event.profileInfo);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not update profile info: ${e.toString()}'));
    }
  }

  Future<void> _onAddWorkExperience(AddWorkExperienceEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.addWorkExperience(event.experience);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not add work experience: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateWorkExperience(UpdateWorkExperienceEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.updateWorkExperience(event.experience);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not update work experience: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteWorkExperience(DeleteWorkExperienceEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.deleteWorkExperience(event.id);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not delete work experience: ${e.toString()}'));
    }
  }

  Future<void> _onAddEducation(AddEducationEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.addEducation(event.education);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not add education: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateEducation(UpdateEducationEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.updateEducation(event.education);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not update education: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteEducation(DeleteEducationEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.deleteEducation(event.id);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not delete education: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateSkills(UpdateSkillsEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.updateSkills(event.skillNames);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not update skills: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateLanguages(UpdateLanguagesEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.updateLanguages(event.langNames);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not update languages: ${e.toString()}'));
    }
  }

  Future<void> _onAddAppreciation(AddAppreciationEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.addAppreciation(event.appreciation);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not add appreciation: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateAppreciation(UpdateAppreciationEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.updateAppreciation(event.appreciation);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not update appreciation: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteAppreciation(DeleteAppreciationEvent event, Emitter<ProfileState> emit) async {
    try {
      await _repository.deleteAppreciation(event.id);
      final loadedState = await _fetchCurrentProfileState();
      emit(loadedState);
    } catch (e) {
      emit(ProfileError('Could not delete appreciation: ${e.toString()}'));
    }
  }

  // Helper method to query SQLite and construct the loaded state
  Future<ProfileLoaded> _fetchCurrentProfileState() async {
    final info = await _repository.getProfileInfo();
    final exps = await _repository.getWorkExperiences();
    final edus = await _repository.getEducations();
    final skills = await _repository.getSkills();
    final langs = await _repository.getLanguages();
    final apps = await _repository.getAppreciations();

    return ProfileLoaded(
      profileInfo: info!,
      workExperiences: exps,
      educations: edus,
      skills: skills,
      languages: langs,
      appreciations: apps,
    );
  }
}
