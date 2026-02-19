part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class ProfileLoadRequested extends ProfileEvent {
  final String userId;
  const ProfileLoadRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class ProfileCreateRequested extends ProfileEvent {
  final StudentProfile profile;
  const ProfileCreateRequested({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileUpdateRequested extends ProfileEvent {
  final StudentProfile profile;
  const ProfileUpdateRequested({required this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileSkillsLoadRequested extends ProfileEvent {
  final String userId;
  const ProfileSkillsLoadRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class ProfileSkillAddRequested extends ProfileEvent {
  final Skill skill;
  const ProfileSkillAddRequested({required this.skill});

  @override
  List<Object?> get props => [skill];
}

class ProfileSkillUpdateRequested extends ProfileEvent {
  final Skill skill;
  const ProfileSkillUpdateRequested({required this.skill});

  @override
  List<Object?> get props => [skill];
}

class ProfileSkillDeleteRequested extends ProfileEvent {
  final String skillId;
  final String userId;
  const ProfileSkillDeleteRequested({
    required this.skillId,
    required this.userId,
  });

  @override
  List<Object?> get props => [skillId, userId];
}
