# Vec.Draw 0.2.0 — Development Update 3

## Object Manager improvements

- Added optional persistent object names to the native VDT object record (`nm`). Old files without this field still load with an empty name and keep the existing generated label.
- Added object rename, duplicate, and same-layer stacking reorder controls.
- Added a search field for object names, text contents, object types, and layer names.
- Preserved the existing flat group representation; nested groups are not claimed as implemented.

## Android signing configuration

- Added environment-based release signing configuration. No key or password is stored in the repository.
- Bumped app version to `0.2.0` / versionCode `2`.
- The original permanent signing key was not present in any supplied archive. See `SIGNING_KEY_RECOVERY.md`.

## Verification

- Source-level compatibility checks and ZIP integrity checks performed.
- Android Gradle compilation and device UI testing remain pending in this environment.

## Update 4.1 — External font collection import
- Added ZIP font collection import through Android's Storage Access Framework, including external SD-card providers.
- ZIP import scans archive entries and installs valid `.ttf` / `.otf` files into app-private font storage; it does not extract arbitrary archive paths.
- Added per-font, total archive, and entry-count limits; invalid and unsupported entries are skipped.
- Prevented imported font filenames from overwriting existing fonts by generating unique names.
- Existing single-font `.ttf` / `.otf` import remains available.


## Vec.Draw 0.3.0 — Update 5: crash-safe autosave

- Replaced the delete-then-rename autosave fallback with Android `AtomicFile`.
- Writes are committed only after the complete project JSON has been flushed; failed writes call `failWrite` so the previous committed version can be recovered.
- Restore uses `AtomicFile.openRead()`, allowing Android to recover its backup after an interrupted write.
- Invalid autosave data is retained for diagnostics/recovery instead of being silently deleted; the app reports the restore problem and remains usable.
- Bumped app version to `0.3.0` / versionCode `3`.

Verification: source changes and ZIP structure checked. A local Android build and on-device interruption tests remain pending because this environment has no installed Gradle executable or Android SDK.


## Vec.Draw 0.3.1 — Update 08: palette workspace controls

- Added Settings controls for palette column count (3–10).
- Added Settings controls for palette swatch size (22–52 dp).
- Persisted both preferences across app restarts using the existing UI preferences store.
- The colour panel now rebuilds its swatch grid using the saved values.
- Preserved the existing colour modes, custom palette, colour picker, and editing behaviour.

Verification: source-level assertions and archive integrity checks performed. A fresh Android Gradle build and device-level layout test are still required in GitHub Actions/on the phone.


## Update 09 completed — Toolbox customization
- Added adjustable toolbox width and three vertical density presets.
- Preserved independent icon sizing, tool selection, and long-press options.
- Next: evaluate horizontal toolbox mode and workspace-aware responsive layout after device testing.


## Vec.Draw 0.3.3 — Update 10: compact toolbox and update signing clarity

- Reduced the default Toolbox width from 64 dp to 48 dp; available width is now 44–88 dp.
- Compact spacing is now the default; cell height, margins, and panel padding are reduced.
- Toolbox icons automatically scale down to fit the selected width without changing the global icon-size preference.
- Preserved all tool actions, long-press options, active-tool highlighting, and persisted user preferences.
- Clarified the distinction between Debug APK and signed Release APK: only the signed Release APK should be used for routine updates.
- Bumped app version to 0.3.3 / versionCode 6.

Verification: source-level checks and ZIP integrity checks performed. Android Gradle compilation and signed APK fingerprint verification must be completed by GitHub Actions.


## Vec.Draw 0.3.4 — Update 11: ultra-slim and vertically resizable Toolbox

- Reduced the minimum adjustable Toolbox width from 44 dp to 20 dp; maximum remains 88 dp.
- Tool icons scale down to a 10 dp minimum when the Toolbox is set to its narrowest width.
- Reduced cell margins and compact-mode spacing to make the ultra-slim setting practical.
- Added a dedicated bottom drag grip to increase or decrease Toolbox height independently of its width.
- Saved Toolbox height through the existing panel-layout persistence mechanism.
- Hid header controls that cannot fit at ultra-slim widths while retaining the header drag area.
- Preserved all tool actions, long-press options, active-tool highlighting, docking, and scrolling.
- Bumped app version to 0.3.4 / versionCode 7.

Verification: source-level checks and ZIP integrity checks performed. Android Gradle compilation and on-device drag/resize testing remain pending GitHub Actions and phone verification.
\n## 0.3.5 — Update 12\n- Palette panel width 20–88 dp (48 dp default).\n- Added bottom drag handle for vertical Palette height resizing.\n- Preserved horizontal swatch scrolling and existing palette actions.\n

## Update 13 delivered
Multi-archive font ZIP import, live text font preview, searchable Font Browser, and responsive narrow Palette controls. See `updates/update-13.txt`.


## Update 13.1 build correction
- Fixed missing explicit return in Font Browser adapter `getView()` (Kotlin compile error).
- Palette panel restore now honors the persisted `paletteWidthDp` setting rather than stale panel geometry.
