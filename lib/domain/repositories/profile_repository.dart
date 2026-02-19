import '../entities/student_profile.dart';
import '../entities/skill.dart';

abstract class ProfileRepository {
  Future<StudentProfile?> getProfile(String userId);
  Future<StudentProfile> createProfile(StudentProfile profile);
  Future<StudentProfile> updateProfile(StudentProfile profile);
  Future<void> deleteProfile(String userId);
  Future<List<StudentProfile>> getPublicProfiles({
    int limit = 20,
    String? lastDocId,
  });
  Future<List<StudentProfile>> searchProfiles(String query);

  Future<List<Skill>> getSkills(String userId);
  Future<Skill> addSkill(Skill skill);
  Future<Skill> updateSkill(Skill skill);
  Future<void> deleteSkill(String skillId);
  Future<List<Skill>> searchSkills(String query);
}
