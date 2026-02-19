import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/student_profile_model.dart';
import '../models/skill_model.dart';

abstract class ProfileLocalDataSource {
  Future<StudentProfileModel?> getCachedProfile(String userId);
  Future<void> cacheProfile(StudentProfileModel profile);
  Future<void> clearProfile(String userId);
  Future<List<SkillModel>> getCachedSkills(String userId);
  Future<void> cacheSkills(List<SkillModel> skills);
  Future<void> clearSkills(String userId);
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final Box<StudentProfileModel> _profileBox;
  final Box<SkillModel> _skillsBox;

  ProfileLocalDataSourceImpl(this._profileBox, this._skillsBox);

  @override
  Future<StudentProfileModel?> getCachedProfile(String userId) async {
    return _profileBox.get(userId);
  }

  @override
  Future<void> cacheProfile(StudentProfileModel profile) async {
    await _profileBox.put(profile.userId, profile);
  }

  @override
  Future<void> clearProfile(String userId) async {
    await _profileBox.delete(userId);
  }

  @override
  Future<List<SkillModel>> getCachedSkills(String userId) async {
    return _skillsBox.values.where((s) => s.userId == userId).toList();
  }

  @override
  Future<void> cacheSkills(List<SkillModel> skills) async {
    for (var skill in skills) {
      await _skillsBox.put(skill.id, skill);
    }
  }

  @override
  Future<void> clearSkills(String userId) async {
    final keys = _skillsBox.keys
        .where((key) => _skillsBox.get(key)?.userId == userId)
        .toList();
    for (var key in keys) {
      await _skillsBox.delete(key);
    }
  }
}

abstract class ProfileRemoteDataSource {
  Future<StudentProfileModel?> getProfile(String userId);
  Future<StudentProfileModel> createProfile(StudentProfileModel profile);
  Future<StudentProfileModel> updateProfile(StudentProfileModel profile);
  Future<void> deleteProfile(String userId);
  Future<List<StudentProfileModel>> getPublicProfiles({
    int limit = 20,
    String? lastDocId,
  });
  Future<List<SkillModel>> getSkills(String userId);
  Future<SkillModel> addSkill(SkillModel skill);
  Future<SkillModel> updateSkill(SkillModel skill);
  Future<void> deleteSkill(String skillId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore _firestore;

  ProfileRemoteDataSourceImpl(this._firestore);

  CollectionReference get _profilesCollection =>
      _firestore.collection(AppConstants.profilesCollection);

  CollectionReference get _skillsCollection =>
      _firestore.collection(AppConstants.skillsCollection);

  @override
  Future<StudentProfileModel?> getProfile(String userId) async {
    final doc = await _profilesCollection.doc(userId).get();
    if (!doc.exists) return null;
    return StudentProfileModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  @override
  Future<StudentProfileModel> createProfile(StudentProfileModel profile) async {
    await _profilesCollection.doc(profile.userId).set(profile.toJson());
    return profile;
  }

  @override
  Future<StudentProfileModel> updateProfile(StudentProfileModel profile) async {
    await _profilesCollection.doc(profile.userId).update(profile.toJson());
    return profile;
  }

  @override
  Future<void> deleteProfile(String userId) async {
    await _profilesCollection.doc(userId).delete();
  }

  @override
  Future<List<StudentProfileModel>> getPublicProfiles({
    int limit = 20,
    String? lastDocId,
  }) async {
    QuerySnapshot querySnapshot;
    if (lastDocId != null) {
      final lastDoc = await _profilesCollection.doc(lastDocId).get();
      querySnapshot = await _profilesCollection
          .where('isPublic', isEqualTo: true)
          .startAfterDocument(lastDoc)
          .limit(limit)
          .get();
    } else {
      querySnapshot = await _profilesCollection
          .where('isPublic', isEqualTo: true)
          .limit(limit)
          .get();
    }
    return querySnapshot.docs
        .map(
          (doc) =>
              StudentProfileModel.fromJson(doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<List<SkillModel>> getSkills(String userId) async {
    final querySnapshot = await _skillsCollection
        .where('userId', isEqualTo: userId)
        .get();
    return querySnapshot.docs
        .map((doc) => SkillModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<SkillModel> addSkill(SkillModel skill) async {
    await _skillsCollection.doc(skill.id).set(skill.toJson());
    return skill;
  }

  @override
  Future<SkillModel> updateSkill(SkillModel skill) async {
    await _skillsCollection.doc(skill.id).update(skill.toJson());
    return skill;
  }

  @override
  Future<void> deleteSkill(String skillId) async {
    await _skillsCollection.doc(skillId).delete();
  }
}
