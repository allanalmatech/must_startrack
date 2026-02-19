import '../../core/network/network_info.dart';
import '../../domain/entities/opportunity.dart';
import '../../domain/entities/application.dart';
import '../../domain/repositories/opportunity_repository.dart';
import '../../data/models/opportunity_model.dart';
import '../../data/models/application_model.dart';
import '../../data/datasources/local_remote/opportunity_datasource.dart';

class OpportunityRepositoryImpl implements OpportunityRepository {
  final OpportunityLocalDataSource localDataSource;
  final OpportunityRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  OpportunityRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<Opportunity>> getOpportunities({
    int limit = 20,
    String? lastDocId,
    String? type,
    String? status,
  }) async {
    final isConnected = await networkInfo.isConnected;

    if (!isConnected) {
      final cached = await localDataSource.getCachedOpportunities();
      return cached.map((o) => o.toEntity()).toList();
    }

    final opportunities = await remoteDataSource.getOpportunities(
      limit: limit,
      lastDocId: lastDocId,
      type: type,
      status: status,
    );
    await localDataSource.cacheOpportunities(opportunities);
    return opportunities.map((o) => o.toEntity()).toList();
  }

  @override
  Future<Opportunity> getOpportunity(String id) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      final cached = await localDataSource.getCachedOpportunities();
      final opp = cached.where((o) => o.id == id).firstOrNull;
      if (opp != null) return opp.toEntity();
      throw Exception('Opportunity not found offline');
    }
    final opportunity = await remoteDataSource.getOpportunity(id);
    return opportunity.toEntity();
  }

  @override
  Future<Opportunity> createOpportunity(Opportunity opportunity) async {
    final model = OpportunityModel.fromEntity(opportunity);
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.createOpportunity(model);
    }
    return opportunity;
  }

  @override
  Future<Opportunity> updateOpportunity(Opportunity opportunity) async {
    final model = OpportunityModel.fromEntity(
      opportunity.copyWith(updatedAt: DateTime.now()),
    );
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.updateOpportunity(model);
    }
    return model.toEntity();
  }

  @override
  Future<void> deleteOpportunity(String id) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      await remoteDataSource.deleteOpportunity(id);
    }
  }

  @override
  Future<List<Opportunity>> searchOpportunities(String query) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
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
    final opportunities = await remoteDataSource.searchOpportunities(query);
    return opportunities.map((o) => o.toEntity()).toList();
  }

  @override
  Future<List<Opportunity>> getMatchedOpportunities(String userId) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return getOpportunities();
    }
    final opportunities = await remoteDataSource.getMatchedOpportunities(
      userId,
    );
    return opportunities.map((o) => o.toEntity()).toList();
  }

  @override
  Future<List<Application>> getApplications(
    String userId, {
    String? status,
  }) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];
    final applications = await remoteDataSource.getApplications(
      userId,
      status: status,
    );
    return applications.map((a) => a.toEntity()).toList();
  }

  @override
  Future<Application> getApplication(String id) async {
    final application = await remoteDataSource.getApplication(id);
    return application.toEntity();
  }

  @override
  Future<Application> createApplication(Application application) async {
    final model = ApplicationModel.fromEntity(application);
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.createApplication(model);
    }
    return application;
  }

  @override
  Future<Application> updateApplication(Application application) async {
    final model = ApplicationModel.fromEntity(application);
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      await remoteDataSource.updateApplication(model);
    }
    return application;
  }

  @override
  Future<void> deleteApplication(String id) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      await remoteDataSource.deleteApplication(id);
    }
  }

  @override
  Future<List<Application>> getOpportunityApplications(
    String opportunityId,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return [];
    return [];
  }
}
