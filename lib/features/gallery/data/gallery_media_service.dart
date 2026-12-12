import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'gallery_models.dart';

enum GallerySaveResult { saved, denied, failed }

/// Gets a card's full-resolution image onto the device, then saves it to
/// the photo library or hands it to the system share sheet.
class GalleryMediaService {
  GalleryMediaService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 60),
            ),
          );

  /// Album the saved cards go to.
  static const String album = 'Quran Pro';

  final Dio _dio;

  /// The original image in the cache folder, downloaded once ([onProgress]
  /// gets 0..1 while it downloads).
  Future<File> fetchOriginal(
    GreetingCard card, {
    void Function(double progress)? onProgress,
  }) async {
    final tmp = await getTemporaryDirectory();
    final dir = Directory('${tmp.path}/gallery');
    // Async file calls: the UI thread is the platform main thread here.
    await dir.create(recursive: true);
    final file = File('${dir.path}/${_safe(card.id)}${_extension(card)}');
    if (await file.exists() && await file.length() > 0) {
      onProgress?.call(1);
      return file;
    }
    final part = '${file.path}.part';
    final asset = galleryAssetPath(card.imageUrl);
    if (asset != null) {
      // Bundled card: copy it out of the app so Photos / share can read it.
      final data = await rootBundle.load(asset);
      await File(part).writeAsBytes(data.buffer.asUint8List(), flush: true);
      onProgress?.call(1);
      return File(part).rename(file.path);
    }
    try {
      await _dio.download(
        card.imageUrl,
        part,
        onReceiveProgress: (received, total) {
          if (total > 0) onProgress?.call(received / total);
        },
      );
      return await File(part).rename(file.path);
    } catch (_) {
      final leftover = File(part);
      if (await leftover.exists()) await leftover.delete();
      rethrow;
    }
  }

  /// Saves the original into the [album] album of the photo library.
  /// Android 10+ needs no permission; older Android asks for storage and
  /// iOS for photo access, the first time.
  Future<GallerySaveResult> saveToPhotos(
    GreetingCard card, {
    void Function(double progress)? onProgress,
  }) async {
    try {
      if (!await Gal.hasPermission(toAlbum: true) &&
          !await Gal.requestPermission(toAlbum: true)) {
        return GallerySaveResult.denied;
      }
      final file = await fetchOriginal(card, onProgress: onProgress);
      await Gal.putImage(file.path, album: album);
      return GallerySaveResult.saved;
    } on GalException catch (e) {
      return e.type == GalExceptionType.permissionDenied
          ? GallerySaveResult.denied
          : GallerySaveResult.failed;
    } catch (_) {
      return GallerySaveResult.failed;
    }
  }

  /// Opens the share sheet with the image file and [text].
  Future<void> share(
    GreetingCard card, {
    required String text,
    void Function(double progress)? onProgress,
  }) async {
    final file = await fetchOriginal(card, onProgress: onProgress);
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], text: text),
    );
  }

  static String _safe(String id) => id.replaceAll(RegExp(r'[^\w-]'), '_');

  static String _extension(GreetingCard card) {
    final path = Uri.tryParse(card.imageUrl)?.path.toLowerCase() ?? '';
    // ".../photo.png", or a format segment like placehold.co's ".../png".
    for (final ext in const ['png', 'webp', 'jpeg', 'jpg']) {
      if (path.endsWith('.$ext') || path.endsWith('/$ext')) return '.$ext';
    }
    return '.jpg';
  }
}
