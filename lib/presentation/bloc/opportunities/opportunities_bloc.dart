import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/opportunity.dart';
import '../../../domain/repositories/opportunity_repository.dart';

part 'opportunities_event.dart';
part 'opportunities_state.dart';

class OpportunitiesBloc extends Bloc<OpportunitiesEvent, OpportunitiesState> {
  final OpportunityRepository opportunityRepository;

  OpportunitiesBloc({required this.opportunityRepository})
    : super(OpportunitiesInitial()) {
    on<OpportunitiesLoadRequested>(_onLoadRequested);
    on<OpportunitiesSearchRequested>(_onSearchRequested);
    on<OpportunityLoadRequested>(_onOpportunityLoadRequested);
    on<OpportunitiesMatchedRequested>(_onMatchedRequested);
  }

  Future<void> _onLoadRequested(
    OpportunitiesLoadRequested event,
    Emitter<OpportunitiesState> emit,
  ) async {
    emit(OpportunitiesLoading());
    try {
      final opportunities = await opportunityRepository.getOpportunities(
        type: event.type,
        status: event.status,
      );
      emit(OpportunitiesLoaded(opportunities: opportunities));
    } catch (e) {
      emit(OpportunitiesError(message: e.toString()));
    }
  }

  Future<void> _onSearchRequested(
    OpportunitiesSearchRequested event,
    Emitter<OpportunitiesState> emit,
  ) async {
    emit(OpportunitiesLoading());
    try {
      final opportunities = await opportunityRepository.searchOpportunities(
        event.query,
      );
      emit(OpportunitiesLoaded(opportunities: opportunities));
    } catch (e) {
      emit(OpportunitiesError(message: e.toString()));
    }
  }

  Future<void> _onOpportunityLoadRequested(
    OpportunityLoadRequested event,
    Emitter<OpportunitiesState> emit,
  ) async {
    emit(OpportunitiesLoading());
    try {
      final opportunity = await opportunityRepository.getOpportunity(event.id);
      emit(OpportunityLoaded(opportunity: opportunity));
    } catch (e) {
      emit(OpportunitiesError(message: e.toString()));
    }
  }

  Future<void> _onMatchedRequested(
    OpportunitiesMatchedRequested event,
    Emitter<OpportunitiesState> emit,
  ) async {
    emit(OpportunitiesLoading());
    try {
      final opportunities = await opportunityRepository.getMatchedOpportunities(
        event.userId,
      );
      emit(OpportunitiesLoaded(opportunities: opportunities));
    } catch (e) {
      emit(OpportunitiesError(message: e.toString()));
    }
  }
}
