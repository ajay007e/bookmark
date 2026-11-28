import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Downloads a picture for a notification. Null when there is none or on
/// any failure.
Future<ByteArrayAndroidBitmap?> downloadNotificationImage(String? url) async {
  if (url == null) return null;
  try {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
    final res = await dio.get<List<int>>(
      url,
      options: Options(responseType: ResponseType.bytes),
    );
    final data = res.data;
    if (data == null || data.isEmpty) return null;
    return ByteArrayAndroidBitmap(Uint8List.fromList(data));
  } catch (_) {
    return null;
  }
}
