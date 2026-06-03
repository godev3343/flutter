// lib/features/media/data/media_models.dart
//
// Порт ../frontend/src/features/media/schemas.ts.
// Внутренние DTO медиа-пайплайна (presign → R2 → confirm → poll). Намеренно
// plain-классы, а не freezed: MediaAsset несёт transform бэк→фронт (маппинг
// status processed→ready и выбор public_url = url_feed||url_original), что
// естественнее выразить в factory; пайплайн самодостаточен и без кодогена.

/// Назначение загрузки — бэковский enum (apps/media). web uploadPurposeSchema.
enum UploadPurpose { avatar, checkin, place, review }

/// Статус обработки (фронтовый, после маппинга processed→ready).
enum UploadStatus { pending, ready, failed }

/// Лимит размера (web MAX_UPLOAD_BYTES) и максимальная сторона при ресайзе.
const int kMaxUploadBytes = 10 * 1024 * 1024; // 10 MB
const int kMaxResizeDimension = 2048;

/// Ответ POST /api/upload/presign: {asset_id, upload_url, key, expires_in}.
class PresignResponse {
  const PresignResponse({
    required this.assetId,
    required this.uploadUrl,
    required this.key,
    required this.expiresIn,
  });

  final int assetId;
  final String uploadUrl;
  final String key;
  final int expiresIn;

  factory PresignResponse.fromJson(Map<String, dynamic> j) => PresignResponse(
        assetId: j['asset_id'] as int,
        uploadUrl: j['upload_url'] as String,
        key: j['key'] as String,
        expiresIn: j['expires_in'] as int,
      );
}

/// MediaAsset из confirm/status (MediaAssetSerializer). Бэк: status
/// pending|processed|failed; здесь маппим processed→ready. public_url —
/// url_feed (1080px webp) либо url_original.
class MediaAsset {
  const MediaAsset({
    required this.id,
    required this.status,
    required this.publicUrl,
    this.failureReason,
  });

  final int id;
  final UploadStatus status;
  final String publicUrl;
  final String? failureReason;

  factory MediaAsset.fromJson(Map<String, dynamic> j) {
    final raw = j['status'] as String?;
    final status = raw == 'processed'
        ? UploadStatus.ready
        : raw == 'failed'
            ? UploadStatus.failed
            : UploadStatus.pending;
    final feed = (j['url_feed'] as String?) ?? '';
    final original = (j['url_original'] as String?) ?? '';
    return MediaAsset(
      id: j['id'] as int,
      status: status,
      publicUrl: feed.isNotEmpty ? feed : original,
      failureReason: j['failure_reason'] as String?,
    );
  }
}

/// Результат успешной загрузки (web UploadResult): asset_id + key (R2-ключ
/// оригинала, идёт как photo_key) + public_url + статус.
class UploadResult {
  const UploadResult({
    required this.assetId,
    required this.key,
    required this.publicUrl,
    required this.status,
  });

  final int assetId;
  final String key;
  final String publicUrl;
  final UploadStatus status;
}

/// Фаза загрузки для UI (web UploadPhase).
enum UploadPhase {
  idle,
  uploading, // presign + PUT в R2
  confirming,
  processing, // poll статуса
  ready,
  error,
}
