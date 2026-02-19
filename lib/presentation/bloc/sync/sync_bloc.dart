import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/repositories/sync_repository.dart';
import '../../../core/network/network_info.dart';

part 'sync_event.dart';
part 'sync_state.dart';

class SyncBloc extends Bloc<SyncEvent, SyncState> {
  final SyncRepository syncRepository;
  final NetworkInfo networkInfo;

  SyncBloc({required this.syncRepository, required this.networkInfo})
    : super(SyncInitial()) {
    on<SyncProcessRequested>(_onProcessRequested);
    on<SyncQueueLoadRequested>(_onQueueLoadRequested);
  }

  Future<void> _onProcessRequested(
    SyncProcessRequested event,
    Emitter<SyncState> emit,
  ) async {
    emit(SyncInProgress());
    try {
      await syncRepository.processQueue();
      emit(SyncCompleted());
    } catch (e) {
      emit(SyncError(message: e.toString()));
    }
  }

  Future<void> _onQueueLoadRequested(
    SyncQueueLoadRequested event,
    Emitter<SyncState> emit,
  ) async {
    try {
      final queue = await syncRepository.getQueue();
      final isConnected = await networkInfo.isConnected;
      emit(
        SyncQueueLoaded(queueLength: queue.length, isConnected: isConnected),
      );
    } catch (e) {
      emit(SyncError(message: e.toString()));
    }
  }
}
