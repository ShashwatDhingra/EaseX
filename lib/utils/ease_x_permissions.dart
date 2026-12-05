import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

/// 🔐 EaseX Permission Utilities
class EaseXPermissions {
  /// Request camera permission
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  /// Request storage permission (for Android)
  static Future<bool> requestStoragePermission() async {
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  /// Request photos permission (for iOS)
  static Future<bool> requestPhotosPermission() async {
    final status = await Permission.photos.request();
    return status.isGranted;
  }

  /// Request microphone permission
  static Future<bool> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  /// Request location permission
  static Future<bool> requestLocationPermission() async {
    final status = await Permission.location.request();
    return status.isGranted;
  }

  /// Request location always permission
  static Future<bool> requestLocationAlwaysPermission() async {
    final status = await Permission.locationAlways.request();
    return status.isGranted;
  }

  /// Request location when in use permission
  static Future<bool> requestLocationWhenInUsePermission() async {
    final status = await Permission.locationWhenInUse.request();
    return status.isGranted;
  }

  /// Request contacts permission
  static Future<bool> requestContactsPermission() async {
    final status = await Permission.contacts.request();
    return status.isGranted;
  }

  /// Request calendar permission
  static Future<bool> requestCalendarPermission() async {
    final status = await Permission.calendarFullAccess.request();
    return status.isGranted;
  }

  /// Request phone permission
  static Future<bool> requestPhonePermission() async {
    final status = await Permission.phone.request();
    return status.isGranted;
  }

  /// Request SMS permission
  static Future<bool> requestSMSPermission() async {
    final status = await Permission.sms.request();
    return status.isGranted;
  }

  /// Request notification permission
  static Future<bool> requestNotificationPermission() async {
    final status = await Permission.notification.request();
    return status.isGranted;
  }

  /// Request multiple permissions at once
  static Future<Map<Permission, bool>> requestMultiplePermissions(
    List<Permission> permissions,
  ) async {
    final statuses = await permissions.request();
    final results = <Permission, bool>{};

    for (final permission in permissions) {
      results[permission] = statuses[permission]?.isGranted ?? false;
    }

    return results;
  }

  /// Check if permission is granted
  static Future<bool> isPermissionGranted(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }

  /// Check if permission is denied
  static Future<bool> isPermissionDenied(Permission permission) async {
    final status = await permission.status;
    return status.isDenied;
  }

  /// Check if permission is permanently denied
  static Future<bool> isPermissionPermanentlyDenied(
    Permission permission,
  ) async {
    final status = await permission.status;
    return status.isPermanentlyDenied;
  }

  /// Check if permission is limited (iOS only)
  static Future<bool> isPermissionLimited(Permission permission) async {
    final status = await permission.status;
    return status.isLimited;
  }

  /// Check if permission is restricted (iOS only)
  static Future<bool> isPermissionRestricted(Permission permission) async {
    final status = await permission.status;
    return status.isRestricted;
  }

  /// Open app settings
  static Future<void> openAppSettings() async {
    await openAppSettings();
  }

  /// Open specific permission settings
  static Future<void> openPermissionSettings() async {
    await openAppSettings();
  }

  /// Get permission status as string
  static Future<String> getPermissionStatus(Permission permission) async {
    final status = await permission.status;

    if (status.isGranted) return 'Granted';
    if (status.isDenied) return 'Denied';
    if (status.isPermanentlyDenied) return 'Permanently Denied';
    if (status.isLimited) return 'Limited';
    if (status.isRestricted) return 'Restricted';
    if (status.isProvisional) return 'Provisional';

    return 'Unknown';
  }

  /// Request permission with rationale dialog
  static Future<bool> requestPermissionWithRationale(
    BuildContext context,
    Permission permission, {
    String title = 'Permission Required',
    String message = 'This app needs permission to function properly.',
    String positiveText = 'Grant',
    String negativeText = 'Deny',
  }) async {
    // Check if permission is already granted
    if (await isPermissionGranted(permission)) {
      return true;
    }

    if (!context.mounted) return false;

    // Show rationale dialog
    final shouldRequest = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(negativeText),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(positiveText),
          ),
        ],
      ),
    );

    if (shouldRequest == true) {
      return await permission.request().isGranted;
    }

    return false;
  }

  /// Show permission denied dialog with option to open settings
  static Future<void> showPermissionDeniedDialog(
    BuildContext context, {
    String title = 'Permission Denied',
    String message =
        'To use this feature, please enable the permission in settings.',
    String settingsText = 'Open Settings',
    String cancelText = 'Cancel',
  }) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: Text(settingsText),
          ),
        ],
      ),
    );
  }

  /// Handle permission request with comprehensive flow
  static Future<bool> handlePermissionRequest(
    BuildContext context,
    Permission permission, {
    String title = 'Permission Required',
    String rationaleMessage = 'This app needs permission to function properly.',
    String deniedMessage =
        'Permission was denied. Please enable it in settings.',
    String permanentlyDeniedMessage =
        'Permission is permanently denied. Please enable it in settings.',
    bool showRationale = true,
  }) async {
    // Check if already granted
    if (await isPermissionGranted(permission)) {
      return true;
    }

    if (!context.mounted) return false;

    // Show rationale if enabled
    if (showRationale) {
      final granted = await requestPermissionWithRationale(
        context,
        permission,
        title: title,
        message: rationaleMessage,
      );

      if (granted) return true;
    } else {
      // Direct request without rationale
      final granted = await permission.request().isGranted;
      if (granted) return true;
    }

    // Handle denied or permanently denied
    if (!context.mounted) return false;

    final permanentlyDenied = await isPermissionPermanentlyDenied(permission);
    final denied = !permanentlyDenied && await isPermissionDenied(permission);

    if (!context.mounted) return false;

    if (permanentlyDenied) {
      await showPermissionDeniedDialog(
        context,
        title: title,
        message: permanentlyDeniedMessage,
      );
    } else if (denied) {
      await showPermissionDeniedDialog(
        context,
        title: title,
        message: deniedMessage,
      );
    }

    return false;
  }

  /// Get all permissions status
  static Future<Map<String, String>> getAllPermissionsStatus() async {
    final permissions = [
      Permission.camera,
      Permission.microphone,
      Permission.storage,
      Permission.photos,
      Permission.location,
      Permission.contacts,
      Permission.calendarFullAccess,
      Permission.phone,
      Permission.sms,
      Permission.notification,
    ];

    final statusMap = <String, String>{};

    for (final permission in permissions) {
      final status = await getPermissionStatus(permission);
      statusMap[permission.toString()] = status;
    }

    return statusMap;
  }

  /// Check if all required permissions are granted
  static Future<bool> areAllPermissionsGranted(
    List<Permission> permissions,
  ) async {
    for (final permission in permissions) {
      if (!await isPermissionGranted(permission)) {
        return false;
      }
    }
    return true;
  }

  /// Get missing permissions
  static Future<List<Permission>> getMissingPermissions(
    List<Permission> permissions,
  ) async {
    final missing = <Permission>[];

    for (final permission in permissions) {
      if (!await isPermissionGranted(permission)) {
        missing.add(permission);
      }
    }

    return missing;
  }

  /// Request all missing permissions
  static Future<Map<Permission, bool>> requestMissingPermissions(
    List<Permission> requiredPermissions,
  ) async {
    final missing = await getMissingPermissions(requiredPermissions);
    if (missing.isEmpty) {
      return {};
    }

    return await requestMultiplePermissions(missing);
  }
}

/// 🔐 Permission Extensions for convenience
extension PermissionExtensions on Permission {
  /// Check if this permission is granted
  Future<bool> get isGranted => EaseXPermissions.isPermissionGranted(this);

  /// Check if this permission is denied
  Future<bool> get isDenied => EaseXPermissions.isPermissionDenied(this);

  /// Check if this permission is permanently denied
  Future<bool> get isPermanentlyDenied =>
      EaseXPermissions.isPermissionPermanentlyDenied(this);

  /// Get status as string
  Future<String> get statusString => EaseXPermissions.getPermissionStatus(this);
}
