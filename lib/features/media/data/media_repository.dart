// lib/features/media/data/media_repository.dart
//
// Медиа-пайплайн. Порт ../frontend/src/features/media/{api,r2-upload,use-image-upload}.
//   1. POST /api/upload/presign {purpose, content_type, content_length}
//        → {asset_id, upload_url, key, expires_in}
//   2. PUT upload_url (R2, БЕЗ auth — подпись в URL; Content-Type ОБЯЗАН совпасть
//        с заявленным на presign, иначе SigV4 → 403)
//   3. POST /api/upload/confirm {asset_id} → MediaAsset (бэк делает HEAD на R2)
//   4. status=pending → poll GET /api/media/{asset_id} (≤60с, шаг 1.5с) до ready/failed.
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import 'media_models.dart';

/// Ошибка медиа-пайплайна с человеко-читаемым сообщением (для тоста/инлайна).
class MediaException implements Exception {
  const MediaException(this.message);
  final String message;
  @override
  String toString() => message;
}

class MediaRepository {
  MediaRepository(this._dio);

  /// Авторизованный клиент для presign/confirm/status (api.go-бэк).
  final Dio _dio;

  /// Голый клиент для PUT в R2: без baseUrl и без auth-интерсептора (подпись
  /// уже в presigned URL; лишний Authorization-заголовок только мешает).
  final Dio _r2 = Dio(
    BaseOptions(
      sendTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      validateStatus: (c) => c != null && c >= 200 && c < 300,
    ),
  );

  // --- Низкоуровневые шаги -------------------------------------------------

  Future<PresignResponse> requestPresign({
    required UploadPurpose purpose,
    required String contentType,
    required int contentLength,
  }) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/upload/presign',
      data: {
        'purpose': purpose.name,
        'content_type': contentType,
        'content_length': contentLength,
      },
    );
    return PresignResponse.fromJson(res.data!);
  }

  Future<void> uploadToR2({
    required String uploadUrl,
    required Uint8List bytes,
    required String contentType,
    void Function(double progress)? onProgress,
  }) async {
    await _r2.put<void>(
      uploadUrl,
      data: Stream<List<int>>.value(bytes),
      options: Options(
        contentType: contentType,
        headers: {Headers.contentLengthHeader: bytes.length},
      ),
      onSendProgress: (sent, total) {
        if (onProgress != null && total > 0) onProgress(sent / total);
      },
    );
  }

  Future<MediaAsset> confirmUpload(int assetId) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/api/upload/confirm',
      data: {'asset_id': assetId},
    );
    return MediaAsset.fromJson(res.data!);
  }

  Future<MediaAsset> fetchAssetStatus(int assetId) async {
    final res = await _dio.get<Map<String, dynamic>>('/api/media/$assetId');
    return MediaAsset.fromJson(res.data!);
  }

  // --- Оркестрация (≈ use-image-upload) ------------------------------------

  /// Полный цикл загрузки. Бросает [MediaException] на ошибке/таймауте.
  /// [bytes] уже сжаты/ресайзнуты (image_picker maxWidth/Quality на стороне UI).
  Future<UploadResult> uploadImage({
    required Uint8List bytes,
    required String contentType,
    required UploadPurpose purpose,
    void Function(UploadPhase phase)? onPhase,
    void Function(double progress)? onProgress,
    int pollTimeoutSec = 60,
    Duration pollInterval = const Duration(milliseconds: 1500),
  }) async {
    if (bytes.lengthInBytes > kMaxUploadBytes) {
      onPhase?.call(UploadPhase.error);
      throw const MediaException('Файл больше 10 МБ. Уменьшите размер.');
    }

    onPhase?.call(UploadPhase.uploading);
    final presign = await requestPresign(
      purpose: purpose,
      contentType: contentType,
      contentLength: bytes.lengthInBytes,
    );
    await uploadToR2(
      uploadUrl: presign.uploadUrl,
      bytes: bytes,
      contentType: contentType,
      onProgress: onProgress,
    );

    onPhase?.call(UploadPhase.confirming);
    var asset = await confirmUpload(presign.assetId);

    UploadResult result() => UploadResult(
          assetId: presign.assetId,
          key: presign.key,
          publicUrl: asset.publicUrl,
          status: asset.status,
        );

    if (asset.status == UploadStatus.ready) {
      onPhase?.call(UploadPhase.ready);
      return result();
    }
    if (asset.status == UploadStatus.failed) {
      onPhase?.call(UploadPhase.error);
      throw MediaException(asset.failureReason ?? 'Сервер отклонил файл.');
    }

    // pending → поллинг статуса.
    onPhase?.call(UploadPhase.processing);
    final start = DateTime.now();
    while (DateTime.now().difference(start).inSeconds < pollTimeoutSec) {
      await Future<void>.delayed(pollInterval);
      asset = await fetchAssetStatus(presign.assetId);
      if (asset.status == UploadStatus.ready) {
        onPhase?.call(UploadPhase.ready);
        return result();
      }
      if (asset.status == UploadStatus.failed) {
        onPhase?.call(UploadPhase.error);
        throw MediaException(
          asset.failureReason ?? 'Не удалось обработать изображение.',
        );
      }
    }
    onPhase?.call(UploadPhase.error);
    throw const MediaException(
      'Обработка фото заняла слишком много времени. Попробуйте ещё раз.',
    );
  }
}

final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  return MediaRepository(ref.watch(apiClientProvider).dio);
});
