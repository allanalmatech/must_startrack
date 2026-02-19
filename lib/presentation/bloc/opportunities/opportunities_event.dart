part of 'opportunities_bloc.dart';

abstract class OpportunitiesEvent extends Equatable {
  const OpportunitiesEvent();

  @override
  List<Object?> get props => [];
}

class OpportunitiesLoadRequested extends OpportunitiesEvent {
  final String? type;
  final String? status;

  const OpportunitiesLoadRequested({this.type, this.status});

  @override
  List<Object?> get props => [type, status];
}

class OpportunitiesSearchRequested extends OpportunitiesEvent {
  final String query;

  const OpportunitiesSearchRequested({required this.query});

  @override
  List<Object?> get props => [query];
}

class OpportunityLoadRequested extends OpportunitiesEvent {
  final String id;

  const OpportunityLoadRequested({required this.id});

  @override
  List<Object?> get props => [id];
}

class OpportunitiesMatchedRequested extends OpportunitiesEvent {
  final String userId;

  const OpportunitiesMatchedRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}
