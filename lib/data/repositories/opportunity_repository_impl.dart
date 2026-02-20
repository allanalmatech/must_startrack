import '../../core/network/network_info.dart';
import '../../domain/entities/opportunity.dart';
import '../../domain/entities/application.dart';
import '../../domain/repositories/opportunity_repository.dart';
import '../datasources/local_remote/opportunity_datasource.dart';

class OpportunityRepositoryImpl implements OpportunityRepository {
  final OpportunityLocalDataSource localDataSource;
  final OpportunityRemoteDataSource? remoteDataSource;
  final NetworkInfo networkInfo;

  OpportunityRepositoryImpl({
    required this.localDataSource,
    this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<Opportunity>> getOpportunities({
    int limit = 20,
    String? lastDocId,
    String? type,
    String? status,
  }) async {
    final cached = await localDataSource.getCachedOpportunities();
    return cached.map((o) => o.toEntity()).toList();
  }

  @override
  Future<Opportunity> getOpportunity(String id) async {
    final cached = await localDataSource.getCachedOpportunities();
    final opp = cached.where((o) => o.id == id).firstOrNull;
    if (opp != null) return opp.toEntity();
    throw Exception('Opportunity not found');
  }

  @override
  Future<Opportunity> createOpportunity(Opportunity opportunity) async {
    return opportunity;
  }

  @override
  Future<Opportunity> updateOpportunity(Opportunity opportunity) async {
    return opportunity;
  }

  @override
  Future<void> deleteOpportunity(String id) async {}

  @override
  Future<List<Opportunity>> searchOpportunities(String query) async {
    final cached = await localDataSource.getCachedOpportunities();
    return cached
        .where(
          (o) =>
              o.title.toLowerCase().contains(query.toLowerCase()) ||
              o.description.toLowerCase().contains(query.toLowerCase()),
        )
        .map((o) => o.toEntity())
        .toList();
  }

  @override
  Future<List<Opportunity>> getMatchedOpportunities(String userId) async {
    return getOpportunities();
  }

  @override
  Future<List<Application>> getApplications(
    String userId, {
    String? status,
  }) async {
    return [];
  }

  @override
  Future<Application> getApplication(String id) async {
    throw Exception('Application not found');
  }

  @override
  Future<Application> createApplication(Application application) async {
    return application;
  }

  @override
  Future<Application> updateApplication(Application application) async {
    return application;
  }

  @override
  Future<void> deleteApplication(String id) async {}

  @override
  Future<List<Application>> getOpportunityApplications(
    String opportunityId,
  ) async {
    return [];
  }
}
