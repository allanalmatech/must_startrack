import '../../core/network/network_info.dart';
import '../../domain/entities/sync_queue_item.dart';
import '../../domain/repositories/sync_repository.dart';
import '../../data/datasources/local_remote/sync_service.dart';

class SyncRepositoryImpl implements SyncRepository {
  final SyncService syncService;
  final NetworkInfo networkInfo;

  SyncRepositoryImpl({required this.syncService, required this.networkInfo});

  @override
  Future<void> addToQueue(SyncQueueItem item) async {
    await syncService.addToQueue(
      entityType: item.entityType,
      entityId: item.entityId,
      operation: item.operation,
      data: item.data,
    );
  }

  @override
  Future<List<SyncQueueItem>> getQueue() async {
    final items = await syncService.getQueue();
    return items.map((i) => i.toEntity()).toList();
  }

  @override
  Future<void> removeFromQueue(String id) async {
    await syncService.removeFromQueue(id);
  }

  @override
  Future<void> clearQueue() async {
    await syncService.clearQueue();
  }

  @override
  Future<void> processQueue() async {
    await syncService.processQueue();
  }

  @override
  Future<void> syncEntity(
    String entityType,
    String entityId,
    SyncOperation operation,
    Map<String, dynamic> data,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      await syncService.processQueue();
    } else {
      await addToQueue(
        SyncQueueItem(
          id: '',
          entityType: entityType,
          entityId: entityId,
          operation: operation,
          data: data,
          createdAt: DateTime.now(),
        ),
      );
    }
  }

  @override
  Future<bool> get isSyncing async => syncService.isSyncing;

  @override
  Stream<bool> get syncStatus => syncService.syncStatus;
}
