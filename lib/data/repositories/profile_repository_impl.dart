import '../../core/network/network_info.dart';
import '../../domain/entities/student_profile.dart';
import '../../domain/entities/skill.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../data/models/student_profile_model.dart';
import '../../data/models/skill_model.dart';
import '../../data/datasources/local_remote/profile_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;
  final ProfileRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<StudentProfile?> getProfile(String userId) async {
    final cached = await localDataSource.getCachedProfile(userId);
    if (cached != null) return cached.toEntity();

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return null;

    final profile = await remoteDataSource.getProfile(userId);
    if (profile != null) {
      await localDataSource.cacheProfile(profile);
    }
    return profile?.toEntity();
  }

  @override
  Future<StudentProfile> createProfile(StudentProfile profile) async {
    final model = StudentProfileModel.fromEntity(profile);
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.createProfile(model);
    }
    await localDataSource.cacheProfile(model);
    return profile;
  }

  @override
  Future<StudentProfile> updateProfile(StudentProfile profile) async {
    final model = StudentProfileModel.fromEntity(
      profile.copyWith(updatedAt: DateTime.now()),
    );
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.updateProfile(model);
    }
    await localDataSource.cacheProfile(model);
    return model.toEntity();
  }

  @override
  Future<void> deleteProfile(String userId) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      await remoteDataSource.deleteProfile(userId);
    }
    await localDataSource.clearProfile(userId);
  }

  @override
  Future<List<StudentProfile>> getPublicProfiles({
    int limit = 20,
    String? lastDocId,
  }) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];

    final profiles = await remoteDataSource.getPublicProfiles(
      limit: limit,
      lastDocId: lastDocId,
    );
    return profiles.map((p) => p.toEntity()).toList();
  }

  @override
  Future<List<StudentProfile>> searchProfiles(String query) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];

    final profiles = await remoteDataSource.getPublicProfiles();
    return profiles
        .where(
          (p) =>
              p.firstName.toLowerCase().contains(query.toLowerCase()) ||
              p.lastName.toLowerCase().contains(query.toLowerCase()) ||
              (p.major?.toLowerCase().contains(query.toLowerCase()) ?? false),
        )
        .map((p) => p.toEntity())
        .toList();
  }

  @override
  Future<List<Skill>> getSkills(String userId) async {
    final cached = await localDataSource.getCachedSkills(userId);
    if (cached.isNotEmpty) return cached.map((s) => s.toEntity()).toList();

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];

    final skills = await remoteDataSource.getSkills(userId);
    await localDataSource.cacheSkills(skills);
    return skills.map((s) => s.toEntity()).toList();
  }

  @override
  Future<Skill> addSkill(Skill skill) async {
    final model = SkillModel.fromEntity(skill);
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.addSkill(model);
    }
    await localDataSource.cacheSkills([model]);
    return skill;
  }

  @override
  Future<Skill> updateSkill(Skill skill) async {
    final model = SkillModel.fromEntity(
      skill.copyWith(updatedAt: DateTime.now()),
    );
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.updateSkill(model);
    }
    await localDataSource.cacheSkills([model]);
    return model.toEntity();
  }

  @override
  Future<void> deleteSkill(String skillId) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      await remoteDataSource.deleteSkill(skillId);
    }
  }

  @override
  Future<List<Skill>> searchSkills(String query) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];
    return [];
  }
}
