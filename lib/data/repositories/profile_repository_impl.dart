import '../../core/network/network_info.dart';
import '../../domain/entities/student_profile.dart';
import '../../domain/entities/skill.dart';
import '../../domain/repositories/profile_repository.dart';
import '../models/student_profile_model.dart';
import '../models/skill_model.dart';
import '../datasources/local_remote/profile_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;
  final ProfileRemoteDataSource? remoteDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl({
    required this.localDataSource,
    this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<StudentProfile?> getProfile(String userId) async {
    final cached = await localDataSource.getCachedProfile(userId);
    if (cached != null) return cached.toEntity();
    return null;
  }

  @override
  Future<StudentProfile> createProfile(StudentProfile profile) async {
    final model = StudentProfileModel.fromEntity(profile);
    await localDataSource.cacheProfile(model);
    return profile;
  }

  @override
  Future<StudentProfile> updateProfile(StudentProfile profile) async {
    final model = StudentProfileModel.fromEntity(
      profile.copyWith(updatedAt: DateTime.now()),
    );
    await localDataSource.cacheProfile(model);
    return model.toEntity();
  }

  @override
  Future<void> deleteProfile(String userId) async {
    await localDataSource.clearProfile(userId);
  }

  @override
  Future<List<StudentProfile>> getPublicProfiles({
    int limit = 20,
    String? lastDocId,
  }) async {
    return [];
  }

  @override
  Future<List<StudentProfile>> searchProfiles(String query) async {
    return [];
  }

  @override
  Future<List<Skill>> getSkills(String userId) async {
    final cached = await localDataSource.getCachedSkills(userId);
    return cached.map((s) => s.toEntity()).toList();
  }

  @override
  Future<Skill> addSkill(Skill skill) async {
    final model = SkillModel.fromEntity(skill);
    await localDataSource.cacheSkills([model]);
    return skill;
  }

  @override
  Future<Skill> updateSkill(Skill skill) async {
    final model = SkillModel.fromEntity(
      skill.copyWith(updatedAt: DateTime.now()),
    );
    await localDataSource.cacheSkills([model]);
    return model.toEntity();
  }

  @override
  Future<void> deleteSkill(String skillId) async {}

  @override
  Future<List<Skill>> searchSkills(String query) async {
    return [];
  }
}
