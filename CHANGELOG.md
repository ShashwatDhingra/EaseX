## 2.2.0 - Dependency Modernization Release 🚀

* **Updated all dependencies to latest stable versions**
  * `file_picker` `^12.0.0-beta.7` → `^13.4.1`
  * `fluttertoast` `^9.0.0` → `^10.0.3`
  * `image_picker` `^1.2.3` → `^1.2.4`
  * `mime` `^2.0.0` → `^2.1.0`
  * `permission_handler` `^12.0.3` → `^13.0.2`
  * `share_plus` `^13.2.0` → `^13.3.1`
  * `shared_preferences` `^2.5.5` → `^2.5.6`
  * `shimmer` `^3.0.0` → `^4.0.0`
  * `url_launcher` `^6.3.2` → `^6.3.3`
* **Migrated to `file_picker` 13 API** — `pickFile()`/`pickFiles()` now return `PlatformFile` directly; `FilePickerResult` and `allowMultiple` removed
* **Migrated to `SharePlus.instance.share(ShareParams(...))`** — deprecated `Share.share`/`shareXFiles` APIs replaced
* **Updated `Permission.calendar` → `Permission.calendarFullAccess`** (deprecated in permission_handler 11.1+)
* **Fixed deprecations**: `withOpacity()` → `withValues()`, `Color.value` → `toARGB32()`
* **Added `context.mounted` guards** for async gaps in permission flows
* **Raised minimum requirements**: Flutter `>=3.44.0`, Dart `>=3.12.0`

## 2.0.1 - Patch Release 🐛

* Update dependencies

## 2.0.0 - Major Release 🚀

* **Animation Extensions** - Beautiful widget animations (fade, slide, scale, bounce, shake)
* **Color Utilities** - Advanced color manipulation and material palette generation
* **Cache Utilities** - Smart caching with TTL support and file management
* **Permission Utilities** - Seamless permission handling with user-friendly dialogs
* **Enhanced Validation** - Credit card, URL, postal code, age, and username validators
* New dependencies: permission_handler, path_provider

## 1.6.3

* Minor bug fixes

## 1.5.0

* Add EaseXFileSaver for dynamic file saving
* Add Shimmer effect for loading states

## 1.4.0

* Add EaseXStorage for key-value persistence
* Add EaseXMedia for image/video picking

## 1.3.0

* Add EaseXShare for file and text sharing
* Add WhatsApp integration

## 1.2.0

* Add animated alert dialogs
* Add global loader with navigator key support

## 1.1.3

* Minor improvements

## 1.1.0

* Add light and dark theme presets (EaseXTheme)

## 1.0.0

* Initial release
* Core extensions: Navigation, UI, Text styling
* Device utilities and validators
* Toast notifications