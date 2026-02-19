part of 'sync_bloc.dart';

abstract class SyncState extends Equatable {
  const SyncState();

  @override
  List<Object?> get props => [];
}

class SyncInitial extends SyncState {}

class SyncInProgress extends SyncState {}

class SyncCompleted extends SyncState {}

class SyncError extends SyncState {
  final String message;

  const SyncError({required this.message});

  @override
  List<Object?> get props => [message];
}

class SyncQueueLoaded extends SyncState {
  final int queueLength;
  final bool isConnected;

  const SyncQueueLoaded({required this.queueLength, required this.isConnected});

  @override
  List<Object?> get props => [queueLength, isConnected];
}
