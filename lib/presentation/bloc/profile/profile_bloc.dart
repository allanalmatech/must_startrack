import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/student_profile.dart';
import '../../../domain/entities/skill.dart';
import '../../../domain/repositories/profile_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;

  ProfileBloc({required this.profileRepository}) : super(ProfileInitial()) {
    on<ProfileLoadRequested>(_onLoadRequested);
    on<ProfileCreateRequested>(_onCreateRequested);
    on<ProfileUpdateRequested>(_onUpdateRequested);
    on<ProfileSkillsLoadRequested>(_onSkillsLoadRequested);
    on<ProfileSkillAddRequested>(_onSkillAddRequested);
    on<ProfileSkillUpdateRequested>(_onSkillUpdateRequested);
    on<ProfileSkillDeleteRequested>(_onSkillDeleteRequested);
  }

  Future<void> _onLoadRequested(
    ProfileLoadRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    try {
      final profile = await profileRepository.getProfile(event.userId);
      if (profile != null) {
        emit(ProfileLoaded(profile: profile));
      } else {
        emit(ProfileNotFound());
      }
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> _onCreateRequested(
    ProfileCreateRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    try {
      final profile = await profileRepository.createProfile(event.profile);
      emit(ProfileLoaded(profile: profile));
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> _onUpdateRequested(
    ProfileUpdateRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    try {
      final profile = await profileRepository.updateProfile(event.profile);
      emit(ProfileLoaded(profile: profile));
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> _onSkillsLoadRequested(
    ProfileSkillsLoadRequested event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final skills = await profileRepository.getSkills(event.userId);
      emit(SkillsLoaded(skills: skills));
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> _onSkillAddRequested(
    ProfileSkillAddRequested event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      await profileRepository.addSkill(event.skill);
      final skills = await profileRepository.getSkills(event.skill.userId);
      emit(SkillsLoaded(skills: skills));
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> _onSkillUpdateRequested(
    ProfileSkillUpdateRequested event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      await profileRepository.updateSkill(event.skill);
      final skills = await profileRepository.getSkills(event.skill.userId);
      emit(SkillsLoaded(skills: skills));
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }

  Future<void> _onSkillDeleteRequested(
    ProfileSkillDeleteRequested event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      await profileRepository.deleteSkill(event.skillId);
      final skills = await profileRepository.getSkills(event.userId);
      emit(SkillsLoaded(skills: skills));
    } catch (e) {
      emit(ProfileError(message: e.toString()));
    }
  }
}
