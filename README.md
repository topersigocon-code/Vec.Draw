# VecDraw by Topz
Offline CorelDRAW-inspired vector editor for Android 10+ (Kotlin, no Compose, no network permission).

Build: run GitHub Actions → Android CI. For normal app updates, install `VecDraw-signed-release-apk` (requires the permanent signing secrets); `VecDraw-debug-apk` is for testing and cannot update a release-signed installation. If the currently installed app was signed with a different key, Android requires a one-time uninstall before installing the new-key release. Future releases must reuse the same keystore. Or locally: `gradle assembleDebug` (JDK 17, Android SDK 34).
Project is `app/` + Gradle Kotlin DSL; Gradle wrapper is intentionally not committed (CI uses setup-gradle 8.4; run `gradle wrapper` locally if you want one).

Added: Knife, Virtual Segment Delete, Envelope (4-corner), Mesh fill (colour grid, vector output).
Transparency: uniform (α slider), fountain and bitmap-pattern masks (built-in patterns or your own image).
Mesh points can be dragged. Mesh edges are cubic curves (drag a selected point's 4 handles)., true contour offset, perspective extrude, panel re-flow on docking.

Docking: Properties/Status/Toolbox/Palette are docked by default; docked panels shrink the canvas, floating ones overlay it. Dragging Properties/Palette/Status to a left/right edge turns them into a column, to top/bottom into a strip.
Saved between sessions (SharedPreferences, on pause): panel positions/sizes/visibility, snapping and grid toggles, last tool, default fill/outline style, mesh/polygon/star settings. Menu: Reset panel layout.
Autosave: the drawing is written to internal storage (autosave.vdt) whenever the app is paused and restored on next launch (undo history is not kept). Use Save project to keep a copy you can share.
SVG import (paths, basic shapes, groups, transforms, solid colours), true contour offset (path booleans), perspective extrude, and mesh / gradient / pattern frames that rotate with the object.
Settings (☰ → Settings…): canvas/grid/guide/selection colours, grid opacity, panel opacity, tool icon size, palette column count (3–10), palette swatch size (22–52 dp), snap radius and object-snap types, freehand smoothing, undo steps. Panels: drag title to move, ◢ to resize, tap title for dock/size menu; panels never overlap each other (they snap flush or are moved to the nearest free spot).
Toolbox is a single column; ▾ on any panel opens a flyout with everything in it. Hiding a panel collapses it to its title bar (tap the title to bring it back).
Settings now include Touch handle size. Properties controls are grouped (Colour / Outline / Effects / Size & position) and wrap in the vertical / flyout layout. Panels → Tidy titles lines up collapsed title bars.
Group / Ungroup, Copy / Cut / Paste (+ in place), Align and Distribute (groups move as one), Combine / Break apart with real holes (even-odd), Weld / Intersect / Exclude / Trim / Subtract. Results of shape operations are fine polylines. Holes of compound shapes are not node-editable.
Rulers with drag-out guides (drag a guide back onto its ruler to delete it), View menu (zoom to page / selection / 100%), Export selection, Step and repeat, saved Styles, two-finger tap = undo / three-finger tap = redo.
Lasso fill tool (tap a region = smart fill, drag a loop = lasso, modes via long-press), fonts (built-in + imported .ttf/.otf, embedded in SVG), text and image rotation, convert text to curves, radial gradients and a middle colour stop.
Batch A: Trace bitmap (threshold / colour levels, holes), Put inside shape (live clip, also for text and images; Release from shape), Blend along path, Symbols library (saved in app storage), stylus pressure for Freehand.
Trace bitmap now has a live preview panel (canvas stays visible; computed off the UI thread) and a centerline mode (thinning -> open stroked lines).
B1 multi-page: a project is a list of pages (each its own size, layers, guides); Quick bar ◀ n/m ▶ and ☰ → Pages…; PDF of all pages, ZIP of per-page SVG / PNG; .vdt v2 (older single-page files still open). Undo history resets when switching page.
Layouts: Classic panels (default) or Full canvas (Settings -> Layout, or menu -> Layout): small buttons (menu, last-3-tools hotbar, undo/redo/settings, zoom/fit, colours), contextual bar when something is selected, popup tree menu with any depth, left-handed mirror, buttons fade while drawing. All menus and dialogs share the app theme; colour dialog has a colour wheel.

## Development status

See [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) for the staged plan and [QA_CHECKLIST.md](QA_CHECKLIST.md) for regression testing. Autosave now uses Android AtomicFile to protect the previous committed project against interrupted writes; invalid recovery data is retained for diagnosis. The Object Manager includes layer rename, duplicate, reorder, and delete actions; deleting a layer moves its objects to a surviving layer. These operations retain the existing `.vdt` layer-index representation. Undo/redo snapshots now cover the active page's object data, layers, guides, dimensions, unit, grid spacing, and active layer; page-list operations remain outside undo history for now.

Build validation is still required on an Android SDK-equipped environment. Do not treat source inspection alone as proof that a release APK works on-device.


## Update 4 — Typography foundation

- Added underline and strikethrough controls to the text editor.
- Decorations render on the Android canvas and are exported as SVG `text-decoration` attributes.
- New properties are stored in `.vdt` documents; older files default to no decoration.
- Existing bold, italic, font family, alignment, letter spacing, and leading controls remain available.

This is the first typography increment; character-range formatting, per-letter kerning, paragraph styles, columns, and linked frames remain planned work.

### Importing custom fonts
Use **Edit → Import font (.ttf / .otf)…** to add one font, or **Edit → Import font collections (select multiple ZIPs)…** to choose several ZIP archives in one picker session and import their valid TTF/OTF files. In the text editor, the live preview follows the selected font and sample text; **Browse & preview all fonts** opens a searchable browser that renders the sample in each installed font. The Android document picker can browse supported external SD-card locations. Imported fonts are copied into Vec.Draw's private app storage and remain available offline; they are not installed system-wide. ZIP import ignores non-font files and applies size/entry limits for safety.


### Update 5 — crash-safe autosave
Autosave is committed with Android `AtomicFile`. An interrupted write can fall back to the previous committed file. If project JSON cannot be restored, Vec.Draw retains the recovery data and reports the problem instead of deleting the file.

### Release APK signing and direct updates
- GitHub Actions Secrets must contain the Base64 permanent keystore and its store password, key alias, and key password. Keep these values private; never put the keystore or credentials in the repository or update ZIP.
- The `unpack.yml` workflow deliberately excludes `.github/`. Therefore, if the repository still produces only `VecDraw-debug-apk`, manually replace `.github/workflows/ci.yml` in GitHub with the version in this project before running Android CI again.
- Download `VecDraw-signed-release-apk` for normal installation/update. The Debug APK uses a different debug certificate and cannot update a Release-signed app.
- A one-time uninstall is required only when the currently installed APK has a different signing certificate (for example, an old debug-signed install or an APK signed with the lost old key). After installing a release signed by the permanent new key, every future release must use that same keystore so Android can update in place. Back up `.vdt` files before any required uninstall.

### GitHub update/build workflow
- Upload a full project ZIP to `updates/` to run `unpack.yml`. The workflow rejects unsafe ZIP paths and symbolic links, applies files additively, and never replaces `.github/` workflows. It does not delete files missing from an update archive.
- Run `ci.yml` manually from GitHub Actions to execute the Android unit-test task and debug APK build. It uploads `VecDraw-debug-apk` on success and always uploads `VecDraw-CI-report` with the build log when the job reaches the build step.


### Update 08 — palette workspace controls
Palette column count and swatch size are adjustable in Settings and persist across app restarts. The colour panel and full-canvas palette flyout both use these preferences.


### Update 13 — Font collections, live previews, and Palette refinement
- Import multiple ZIP archives in one Android document-picker selection; processing reports the total imported and skipped font files.
- The text editor shows a live sample preview that responds to font, text, bold, and italic changes.
- A searchable Font Browser renders the sample text using each actual installed font before selection.
- Palette controls and swatches now adapt to narrow panel widths, including the 20 dp minimum; its vertical scroll area works with the bottom height-resize grip.
- Existing font files, custom palettes, text settings, and project compatibility are preserved.

### Toolbox customization (Update 09)
Settings → Panels provides adjustable toolbox width (20–88 dp), three vertical spacing presets (Compact, Standard, Comfortable), and independent tool icon sizing. Update 10 makes Compact (48 dp) the default; Update 11 allows widths down to 20 dp, scales icons to fit, and adds a bottom drag grip to resize Toolbox height. Width, spacing, and panel height are restored automatically. Existing tool selection and long-press options remain available.
\n\n## Update 12 — Palette panel compactness\n- Palette panel width is configurable from 20–88 dp, with a 48 dp default.\n- Drag the Palette bottom handle vertically to resize its height.\n- Palette swatches remain horizontally scrollable in narrow layouts.\n- Width, height, and panel position are persisted.\n
## GitHub Actions CI outputs

The CI workflow produces three separate artifacts: `VecDraw-debug-apk` for testing, `VecDraw-signed-release-apk` for normal installation and updates, and `VecDraw-CI-diagnostics` for diagnosis. The diagnostic artifact is uploaded even when the build fails and contains the report, full Gradle logs, test results, and environment information. Release builds use the permanent signing key supplied through GitHub Secrets. Never add the keystore or passwords to the repository.
