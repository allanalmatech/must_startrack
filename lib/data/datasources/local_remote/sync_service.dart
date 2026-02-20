import 'dart:async';
import 'package:rxdart/rxdart.dart';
import 'package:hive/hive.dart';
import '../../../core/network/network_info.dart';
import '../../../core/utils/utils.dart';
import '../../../domain/entities/sync_queue_item.dart';
import '../../models/sync_queue_item_model.dart';

class SyncService {
  final NetworkInfo _networkInfo;
  final Box<SyncQueueItemModel> _syncBox;
  final _syncStatusController = BehaviorSubject<bool>.seeded(false);
  bool _isSyncing = false;

  SyncService(this._networkInfo, this._syncBox) {
    _initConnectivityListener();
  }

  void _initConnectivityListener() {
    _networkInfo.onConnectivityChanged.listen((isConnected) {
      if (isConnected && !_isSyncing) {
        processQueue();
      }
    });
  }

  Future<void> addToQueue({
    required String entityType,
    required String entityId,
    required SyncOperation operation,
    required Map<String, dynamic> data,
  }) async {
    final item = SyncQueueItemModel(
      id: IdGenerator.generate(),
      entityType: entityType,
      entityId: entityId,
      operation: operation.name,
      data: data,
      createdAt: DateTime.now(),
    );
    await _syncBox.put(item.id, item);

    final isConnected = await _networkInfo.isConnected;
    if (isConnected) {
      processQueue();
    }
  }

  Future<List<SyncQueueItemModel>> getQueue() async {
    return _syncBox.values.toList();
  }

  Future<void> removeFromQueue(String id) async {
    await _syncBox.delete(id);
  }

  Future<void> clearQueue() async {
    await _syncBox.clear();
  }

  Future<void> processQueue() async {
    if (_isSyncing) return;

    final isConnected = await _networkInfo.isConnected;
    if (!isConnected) return;

    _isSyncing = true;
    _syncStatusController.add(true);

    try {
      final items = _syncBox.values.toList();
      for (var item in items) {
        if (!item.canRetry) {
          await _syncBox.delete(item.id);
          continue;
        }

        try {
          await _processItem(item);
          await _syncBox.delete(item.id);
        } catch (e) {
          final updatedItem = SyncQueueItemModel(
            id: item.id,
            entityType: item.entityType,
            entityId: item.entityId,
            operation: item.operation,
            data: item.data,
            createdAt: item.createdAt,
            retryCount: item.retryCount + 1,
            lastError: e.toString(),
          );
          await _syncBox.put(item.id, updatedItem);
        }
      }
    } finally {
      _isSyncing = false;
      _syncStatusController.add(false);
    }
  }

  Future<void> _processItem(SyncQueueItemModel item) async {
    // Implementation depends on entity type
    // This would call the appropriate repository to sync
  }

  bool get isSyncing => _isSyncing;
  Stream<bool> get syncStatus => _syncStatusController.stream;
  int get queueLength => _syncBox.length;

  void dispose() {
    _syncStatusController.close();
  }
}
