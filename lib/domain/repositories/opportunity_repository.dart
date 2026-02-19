import '../entities/opportunity.dart';
import '../entities/application.dart';

abstract class OpportunityRepository {
  Future<List<Opportunity>> getOpportunities({
    int limit = 20,
    String? lastDocId,
    String? type,
    String? status,
  });
  Future<Opportunity> getOpportunity(String id);
  Future<Opportunity> createOpportunity(Opportunity opportunity);
  Future<Opportunity> updateOpportunity(Opportunity opportunity);
  Future<void> deleteOpportunity(String id);
  Future<List<Opportunity>> searchOpportunities(String query);
  Future<List<Opportunity>> getMatchedOpportunities(String userId);

  Future<List<Application>> getApplications(String userId, {String? status});
  Future<Application> getApplication(String id);
  Future<Application> createApplication(Application application);
  Future<Application> updateApplication(Application application);
  Future<void> deleteApplication(String id);
  Future<List<Application>> getOpportunityApplications(String opportunityId);
}
