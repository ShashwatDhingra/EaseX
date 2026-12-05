import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 💾 EaseX Cache Utilities
class EaseXCache {
  static SharedPreferences? _prefs;
  static Directory? _cacheDir;

  /// Initialize cache system
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _cacheDir = await getTemporaryDirectory();
  }

  /// Cache data with optional TTL (Time To Live)
  static Future<void> cacheData(
    String key,
    dynamic data, {
    Duration? ttl,
  }) async {
    _ensureInitialized();

    final cacheItem = {
      'data': data,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'ttl': ttl?.inMilliseconds,
    };

    await _prefs!.setString(key, jsonEncode(cacheItem));
  }

  /// Retrieve cached data
  static T? getCachedData<T>(String key) {
    _ensureInitialized();

    final cachedString = _prefs!.getString(key);
    if (cachedString == null) return null;

    try {
      final cacheItem = jsonDecode(cachedString);
      final timestamp = cacheItem['timestamp'] as int;
      final ttl = cacheItem['ttl'] as int?;

      // Check if cache has expired
      if (ttl != null) {
        final now = DateTime.now().millisecondsSinceEpoch;
        if (now - timestamp > ttl) {
          // Cache expired, remove it
          removeCachedData(key);
          return null;
        }
      }

      return cacheItem['data'] as T?;
    } catch (e) {
      // If there's an error parsing, remove the corrupted cache
      removeCachedData(key);
      return null;
    }
  }

  /// Check if cached data exists and is not expired
  static bool hasCachedData(String key) {
    return getCachedData(key) != null;
  }

  /// Remove specific cached data
  static Future<void> removeCachedData(String key) async {
    _ensureInitialized();
    await _prefs!.remove(key);
  }

  /// Clear all cached data
  static Future<void> clearAllCache() async {
    _ensureInitialized();
    await _prefs!.clear();
  }

  /// Cache a file to temporary storage
  static Future<String> cacheFile(String key, File file) async {
    _ensureInitialized();

    final cacheDir = _cacheDir!;
    final cachedFile = File('${cacheDir.path}/$key');

    if (await file.exists()) {
      await file.copy(cachedFile.path);
      return cachedFile.path;
    }

    throw Exception('Source file does not exist');
  }

  /// Get cached file path
  static String? getCachedFilePath(String key) {
    _ensureInitialized();

    final cachedFile = File('${_cacheDir!.path}/$key');
    return cachedFile.existsSync() ? cachedFile.path : null;
  }

  /// Remove cached file
  static Future<void> removeCachedFile(String key) async {
    _ensureInitialized();

    final cachedFile = File('${_cacheDir!.path}/$key');
    if (await cachedFile.exists()) {
      await cachedFile.delete();
    }
  }

  /// Get cache size in bytes
  static Future<int> getCacheSize() async {
    _ensureInitialized();

    int totalSize = 0;

    // Calculate SharedPreferences size
    final keys = _prefs!.getKeys();
    for (final key in keys) {
      final value = _prefs!.getString(key);
      if (value != null) {
        totalSize += value.length;
      }
    }

    // Calculate file cache size
    if (await _cacheDir!.exists()) {
      await for (final entity in _cacheDir!.list()) {
        if (entity is File) {
          totalSize += await entity.length();
        }
      }
    }

    return totalSize;
  }

  /// Get cache size as human readable string
  static Future<String> getCacheSizeFormatted() async {
    final size = await getCacheSize();
    return _formatBytes(size);
  }

  /// Clear expired cache entries
  static Future<void> clearExpiredCache() async {
    _ensureInitialized();

    final keys = _prefs!.getKeys();
    final now = DateTime.now().millisecondsSinceEpoch;

    for (final key in keys) {
      try {
        final cachedString = _prefs!.getString(key);
        if (cachedString != null) {
          final cacheItem = jsonDecode(cachedString);
          final timestamp = cacheItem['timestamp'] as int;
          final ttl = cacheItem['ttl'] as int?;

          if (ttl != null && now - timestamp > ttl) {
            await _prefs!.remove(key);
          }
        }
      } catch (e) {
        // Remove corrupted cache entries
        await _prefs!.remove(key);
      }
    }
  }

  /// Cache image from network
  static Future<String?> cacheImageFromUrl(String url, String key) async {
    _ensureInitialized();

    try {
      final uri = Uri.parse(url);
      final request = await HttpClient().getUrl(uri);
      final response = await request.close();

      if (response.statusCode == 200) {
        final bytes = await consolidateHttpClientResponseBytes(response);
        final cachedFile = File('${_cacheDir!.path}/$key');
        await cachedFile.writeAsBytes(bytes);
        return cachedFile.path;
      }
    } catch (e) {
      // Return null if caching fails
    }

    return null;
  }

  /// Get cached image
  static File? getCachedImage(String key) {
    _ensureInitialized();

    final cachedFile = File('${_cacheDir!.path}/$key');
    return cachedFile.existsSync() ? cachedFile : null;
  }

  /// Cache list of items
  static Future<void> cacheList<T>(
    String key,
    List<T> items, {
    Duration? ttl,
  }) async {
    await cacheData(key, items, ttl: ttl);
  }

  /// Get cached list
  static List<T>? getCachedList<T>(String key) {
    final data = getCachedData<List<dynamic>>(key);
    if (data == null) return null;

    try {
      return data.cast<T>();
    } catch (e) {
      removeCachedData(key);
      return null;
    }
  }

  /// Cache map data
  static Future<void> cacheMap(
    String key,
    Map<String, dynamic> data, {
    Duration? ttl,
  }) async {
    await cacheData(key, data, ttl: ttl);
  }

  /// Get cached map
  static Map<String, dynamic>? getCachedMap(String key) {
    final data = getCachedData<Map<String, dynamic>>(key);
    return data;
  }

  /// Get all cache keys
  static Set<String> getCacheKeys() {
    _ensureInitialized();
    return _prefs!.getKeys();
  }

  /// Get cache statistics
  static Future<Map<String, dynamic>> getCacheStats() async {
    _ensureInitialized();

    final keys = _prefs!.getKeys();
    int totalEntries = keys.length;
    int expiredEntries = 0;
    int validEntries = 0;
    final now = DateTime.now().millisecondsSinceEpoch;

    for (final key in keys) {
      try {
        final cachedString = _prefs!.getString(key);
        if (cachedString != null) {
          final cacheItem = jsonDecode(cachedString);
          final timestamp = cacheItem['timestamp'] as int;
          final ttl = cacheItem['ttl'] as int?;

          if (ttl != null && now - timestamp > ttl) {
            expiredEntries++;
          } else {
            validEntries++;
          }
        }
      } catch (e) {
        expiredEntries++;
      }
    }

    return {
      'totalEntries': totalEntries,
      'validEntries': validEntries,
      'expiredEntries': expiredEntries,
      'cacheSize': await getCacheSizeFormatted(),
    };
  }

  /// Ensure cache is initialized
  static void _ensureInitialized() {
    if (_prefs == null) {
      throw Exception(
        'EaseXCache not initialized. Call EaseXCache.init() first.',
      );
    }
  }

  /// Format bytes to human readable format
  static String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Import missing dependencies
  static Future<List<int>> consolidateHttpClientResponseBytes(
    HttpClientResponse response,
  ) async {
    final builder = BytesBuilder();
    await for (final chunk in response) {
      builder.add(chunk);
    }
    return builder.takeBytes();
  }
}

/// 🕐 Cache TTL Extensions
extension CacheTTLExtensions on Duration {
  /// Convert to cache TTL format
  int get toCacheTTL => inMilliseconds;
}

/// 📊 Cache Extensions for common operations
extension CacheExtensions on String {
  /// Cache this string
  Future<void> cache(String key, {Duration? ttl}) async {
    await EaseXCache.cacheData(key, this, ttl: ttl);
  }

  /// Get cached string
  static String? fromCache(String key) {
    return EaseXCache.getCachedData<String>(key);
  }
}

/// 📋 List Cache Extensions
extension ListCacheExtensions<T> on List<T> {
  /// Cache this list
  Future<void> cache(String key, {Duration? ttl}) async {
    await EaseXCache.cacheList(key, this, ttl: ttl);
  }

  /// Get cached list
  static List<T>? fromCache<T>(String key) {
    return EaseXCache.getCachedList<T>(key);
  }
}

/// 🗺️ Map Cache Extensions
extension MapCacheExtensions on Map<String, dynamic> {
  /// Cache this map
  Future<void> cache(String key, {Duration? ttl}) async {
    await EaseXCache.cacheMap(key, this, ttl: ttl);
  }

  /// Get cached map
  static Map<String, dynamic>? fromCache(String key) {
    return EaseXCache.getCachedMap(key);
  }
}
