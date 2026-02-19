part of 'opportunities_bloc.dart';

abstract class OpportunitiesState extends Equatable {
  const OpportunitiesState();

  @override
  List<Object?> get props => [];
}

class OpportunitiesInitial extends OpportunitiesState {}

class OpportunitiesLoading extends OpportunitiesState {}

class OpportunitiesLoaded extends OpportunitiesState {
  final List<Opportunity> opportunities;

  const OpportunitiesLoaded({required this.opportunities});

  @override
  List<Object?> get props => [opportunities];
}

class OpportunityLoaded extends OpportunitiesState {
  final Opportunity opportunity;

  const OpportunityLoaded({required this.opportunity});

  @override
  List<Object?> get props => [opportunity];
}

class OpportunitiesError extends OpportunitiesState {
  final String message;

  const OpportunitiesError({required this.message});

  @override
  List<Object?> get props => [message];
}
