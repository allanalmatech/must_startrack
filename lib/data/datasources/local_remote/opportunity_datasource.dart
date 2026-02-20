import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../core/constants/app_constants.dart';
import '../../models/opportunity_model.dart';
import '../../models/application_model.dart';

abstract class OpportunityLocalDataSource {
  Future<List<OpportunityModel>> getCachedOpportunities();
  Future<void> cacheOpportunities(List<OpportunityModel> opportunities);
  Future<void> clearOpportunities();
}

class OpportunityLocalDataSourceImpl implements OpportunityLocalDataSource {
  final Box<OpportunityModel> _opportunityBox;

  OpportunityLocalDataSourceImpl(this._opportunityBox);

  @override
  Future<List<OpportunityModel>> getCachedOpportunities() async {
    return _opportunityBox.values.toList();
  }

  @override
  Future<void> cacheOpportunities(List<OpportunityModel> opportunities) async {
    await _opportunityBox.clear();
    for (var opp in opportunities) {
      await _opportunityBox.put(opp.id, opp);
    }
  }

  @override
  Future<void> clearOpportunities() async {
    await _opportunityBox.clear();
  }
}

abstract class OpportunityRemoteDataSource {
  Future<List<OpportunityModel>> getOpportunities({
    int limit = 20,
    String? lastDocId,
    String? type,
    String? status,
  });
  Future<OpportunityModel> getOpportunity(String id);
  Future<OpportunityModel> createOpportunity(OpportunityModel opportunity);
  Future<OpportunityModel> updateOpportunity(OpportunityModel opportunity);
  Future<void> deleteOpportunity(String id);
  Future<List<OpportunityModel>> searchOpportunities(String query);
  Future<List<OpportunityModel>> getMatchedOpportunities(String userId);
  Future<List<ApplicationModel>> getApplications(String userId,
      {String? status});
  Future<ApplicationModel> getApplication(String id);
  Future<ApplicationModel> createApplication(ApplicationModel application);
  Future<ApplicationModel> updateApplication(ApplicationModel application);
  Future<void> deleteApplication(String id);
}

class OpportunityRemoteDataSourceImpl implements OpportunityRemoteDataSource {
  final FirebaseFirestore _firestore;
  final http.Client _httpClient;
  final String? _geminiApiKey;

  OpportunityRemoteDataSourceImpl(
    this._firestore,
    this._httpClient,
    this._geminiApiKey,
  );

  CollectionReference get _opportunitiesCollection =>
      _firestore.collection(AppConstants.opportunitiesCollection);

  CollectionReference get _applicationsCollection =>
      _firestore.collection(AppConstants.applicationsCollection);

  @override
  Future<List<OpportunityModel>> getOpportunities({
    int limit = 20,
    String? lastDocId,
    String? type,
    String? status,
  }) async {
    Query query = _opportunitiesCollection.where('status', isEqualTo: 'open');
    if (type != null) {
      query = query.where('type', isEqualTo: type);
    }
    query = query.orderBy('createdAt', descending: true).limit(limit);

    QuerySnapshot querySnapshot;
    if (lastDocId != null) {
      final lastDoc = await _opportunitiesCollection.doc(lastDocId).get();
      querySnapshot = await query.startAfterDocument(lastDoc).get();
    } else {
      querySnapshot = await query.get();
    }
    return querySnapshot.docs
        .map(
          (doc) =>
              OpportunityModel.fromJson(doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<OpportunityModel> getOpportunity(String id) async {
    final doc = await _opportunitiesCollection.doc(id).get();
    return OpportunityModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  @override
  Future<OpportunityModel> createOpportunity(
    OpportunityModel opportunity,
  ) async {
    await _opportunitiesCollection
        .doc(opportunity.id)
        .set(opportunity.toJson());
    return opportunity;
  }

  @override
  Future<OpportunityModel> updateOpportunity(
    OpportunityModel opportunity,
  ) async {
    await _opportunitiesCollection
        .doc(opportunity.id)
        .update(opportunity.toJson());
    return opportunity;
  }

  @override
  Future<void> deleteOpportunity(String id) async {
    await _opportunitiesCollection.doc(id).delete();
  }

  @override
  Future<List<OpportunityModel>> searchOpportunities(String query) async {
    final querySnapshot =
        await _opportunitiesCollection.where('status', isEqualTo: 'open').get();
    final allOpps = querySnapshot.docs
        .map(
          (doc) =>
              OpportunityModel.fromJson(doc.data() as Map<String, dynamic>),
        )
        .toList();
    return allOpps
        .where(
          (opp) =>
              opp.title.toLowerCase().contains(query.toLowerCase()) ||
              opp.description.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  @override
  Future<List<OpportunityModel>> getMatchedOpportunities(String userId) async {
    if (_geminiApiKey == null) {
      return getOpportunities();
    }
    try {
      final response = await _httpClient.post(
        Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$_geminiApiKey',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text':
                      'Based on user ID $userId, return a list of opportunity IDs that would be a good match. Format as JSON array of IDs.',
                },
              ],
            },
          ],
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text =
            data['candidates']?[0]['content']?['parts']?[0]['text'] ?? '';
        final ids = _parseOpportunityIds(text);
        if (ids.isNotEmpty) {
          final opportunities = <OpportunityModel>[];
          for (var id in ids) {
            try {
              final opp = await getOpportunity(id);
              opportunities.add(opp);
            } catch (_) {}
          }
          return opportunities;
        }
      }
    } catch (_) {}
    return getOpportunities();
  }

  List<String> _parseOpportunityIds(String text) {
    final pattern = RegExp('["\']?([a-zA-Z0-9-]+)["\']?');
    final matches = pattern.allMatches(text);
    return matches.map((m) => m.group(1)!).toList();
  }

  @override
  Future<List<ApplicationModel>> getApplications(
    String userId, {
    String? status,
  }) async {
    Query query = _applicationsCollection.where('studentId', isEqualTo: userId);
    if (status != null) {
      query = query.where('status', isEqualTo: status);
    }
    final querySnapshot = await query.get();
    return querySnapshot.docs
        .map(
          (doc) =>
              ApplicationModel.fromJson(doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<ApplicationModel> getApplication(String id) async {
    final doc = await _applicationsCollection.doc(id).get();
    return ApplicationModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  @override
  Future<ApplicationModel> createApplication(
    ApplicationModel application,
  ) async {
    await _applicationsCollection.doc(application.id).set(application.toJson());
    return application;
  }

  @override
  Future<ApplicationModel> updateApplication(
    ApplicationModel application,
  ) async {
    await _applicationsCollection
        .doc(application.id)
        .update(application.toJson());
    return application;
  }

  @override
  Future<void> deleteApplication(String id) async {
    await _applicationsCollection.doc(id).delete();
  }
}
