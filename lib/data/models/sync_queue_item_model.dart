import 'package:hive/hive.dart';
import '../../domain/entities/sync_queue_item.dart';

part 'sync_queue_item_model.g.dart';

@HiveType(typeId: 5)
class SyncQueueItemModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String entityType;
  @HiveField(2)
  final String entityId;
  @HiveField(3)
  final String operation;
  @HiveField(4)
  final Map<String, dynamic> data;
  @HiveField(5)
  final DateTime createdAt;
  @HiveField(6)
  final int retryCount;
  @HiveField(7)
  final String? lastError;

  SyncQueueItemModel({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.data,
    required this.createdAt,
    this.retryCount = 0,
    this.lastError,
  });

  factory SyncQueueItemModel.fromEntity(SyncQueueItem item) {
    return SyncQueueItemModel(
      id: item.id,
      entityType: item.entityType,
      entityId: item.entityId,
      operation: item.operation.name,
      data: item.data,
      createdAt: item.createdAt,
      retryCount: item.retryCount,
      lastError: item.lastError,
    );
  }

  factory SyncQueueItemModel.fromJson(Map<String, dynamic> json) {
    return SyncQueueItemModel(
      id: json['id'] as String,
      entityType: json['entityType'] as String,
      entityId: json['entityId'] as String,
      operation: json['operation'] as String,
      data: Map<String, dynamic>.from(json['data'] as Map),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      retryCount: json['retryCount'] as int? ?? 0,
      lastError: json['lastError'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'entityType': entityType,
      'entityId': entityId,
      'operation': operation,
      'data': data,
      'createdAt': createdAt.toIso8601String(),
      'retryCount': retryCount,
      'lastError': lastError,
    };
  }

  SyncQueueItem toEntity() {
    return SyncQueueItem(
      id: id,
      entityType: entityType,
      entityId: entityId,
      operation: SyncOperation.values.firstWhere(
        (e) => e.name == operation,
        orElse: () => SyncOperation.create,
      ),
      data: data,
      createdAt: createdAt,
      retryCount: retryCount,
      lastError: lastError,
    );
  }

  bool get canRetry => retryCount < 3;
}
