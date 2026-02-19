import '../entities/sync_queue_item.dart';

abstract class SyncRepository {
  Future<void> addToQueue(SyncQueueItem item);
  Future<List<SyncQueueItem>> getQueue();
  Future<void> removeFromQueue(String id);
  Future<void> clearQueue();
  Future<void> processQueue();
  Future<void> syncEntity(
    String entityType,
    String entityId,
    SyncOperation operation,
    Map<String, dynamic> data,
  );
  Future<bool> get isSyncing;
  Stream<bool> get syncStatus;
}
