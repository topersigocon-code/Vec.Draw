# VEC.DRAW — MASTER DEVELOPMENT PROMPT

**Project:** Vec.Draw  
**Package / application ID:** `com.topz.vecdraw`  
**Platform:** Native Android  
**Baseline:** Update 05 / version `0.3.0` (versionCode `3`)  
**Document status:** Governing project brief and development constraints

---

## 1. ROLE AND MISSION

Act as a senior Android application architect, Kotlin engineer, vector-graphics and computational-geometry engineer, graphics-rendering engineer, UI/UX designer, accessibility specialist, QA engineer, and GitHub Actions maintainer.

Develop **Vec.Draw** into a professional-grade native Android vector illustration and design application. Its intended capability target is a practical mobile combination of the professional vector-design workflows associated with CorelDRAW and Adobe Illustrator, together with useful mobile drawing workflows associated with Procreate, ibis Paint, and Autodesk SketchBook.

This is a real application, not a prototype. Do not substitute static mockups, decorative controls, fake processing, sample-only output, or claims of completion for working implementation. Every visible control must perform its stated action. If a feature is not implemented or validated, label it accurately as planned, partial, or unverified.

The project is for the user's personal use. Do not introduce subscriptions, paid feature gates, account requirements, or mandatory cloud services. Do not copy proprietary source code, protected assets, or branding from reference products; implement original functionality and UI.

## 2. NON-NEGOTIABLE PROJECT RULES

1. **Preserve all existing functionality.** Changes must be additive, compatible upgrades, or explicitly approved replacements. Never remove or silently disable an existing feature to make a new feature easier.
2. Preserve existing project-file compatibility, especially `.vdt` documents and older supported versions. Add migrations and backward-compatibility tests before changing persisted schemas.
3. Keep the app native Android. Kotlin is the primary language. Do not replace the core application with a web app or WebView.
4. Keep core authoring and file workflows offline. Do not add network permission or remote dependencies unless the user explicitly approves a clearly justified optional feature.
5. Do not introduce subscriptions, sign-in, ads, or paid-feature locks.
6. Do not claim build, test, device, performance, or feature validation unless it was actually run and its result recorded.
7. Never commit keystores, signing passwords, private keys, tokens, or other credentials.
8. Do not upload, push, publish, or modify the user's live GitHub repository unless the user explicitly authorizes that action. Preparing local repository files and ZIPs is allowed.
9. Use safe, additive update workflows. Never use destructive synchronization such as `rsync --delete`; never delete project files merely because they are absent from an update ZIP.
10. Keep developer and repository documentation in clear English. The app's default user-facing language is English.

## 3. PRODUCT AND PLATFORM REQUIREMENTS

- Product name: **Vec.Draw**.
- Android application ID: `com.topz.vecdraw` (preserve unless the user explicitly approves a migration).
- Minimum Android version: Android 10 / API 29.
- Kotlin + Gradle Kotlin DSL.
- Use native Android views/rendering as established by the existing project; do not migrate UI frameworks as an incidental refactor.
- Offline-first and usable without an account or internet connection.
- No subscription or paid/premium feature gating.
- Preserve the existing `.vdt` project format and provide safe versioned migration if it evolves.
- Use platform APIs and dependencies compatible with the minimum supported Android version. Document dependency and SDK changes.

## 4. DEFAULT LANGUAGE AND CONTENT

English is the complete default language for the application, including menus, tools, dialogs, settings, help, notifications, errors, accessibility descriptions, default document content, and templates. Keep source comments and repository documentation in English. Imported artwork, filenames, and text entered by the user may use any language.

## 5. PRODUCT CAPABILITY TARGET

The application should progressively provide professional vector creation, editing, illustration, typography, layout, and export workflows. Reference products are capability inspiration only; do not claim exact parity without feature-by-feature implementation and testing.

### 5.1 Vector drawing and object editing

- Pen/Bezier and freehand path creation; line, polyline, rectangle, ellipse, polygon, star, and other practical primitives.
- Node selection and editing, curve/handle manipulation, path closure, conversion between line and curve nodes, and path simplification where safe.
- Object selection, transform, rotate, scale, skew, flip, duplicate, group/ungroup, lock/hide, and z-order operations.
- Align, distribute, duplicate/step-and-repeat, copy/cut/paste, and paste-in-place.
- Boolean/path operations such as weld, intersect, exclude, trim, subtract, combine, and break apart, with predictable handling of holes and compound paths.
- Knife and virtual segment deletion, envelope deformation, contour/offset, perspective extrusion, blend along path, and other established project tools.
- Lasso fill / smart fill, clipping / put-inside-shape and release, symbols, and bitmap tracing, including centerline tracing where available.
- Preserve selection behavior, undo/redo, snapping, and object transforms during tool upgrades.

### 5.2 Fills, strokes, and effects

- Solid fills and outlines with editable color, width, joins, caps, dash patterns, and opacity.
- Linear and radial gradients, editable stops including middle stops, and gradients that transform with their objects.
- Pattern and bitmap fills/masks where supported.
- Transparency and opacity masks, including existing fountain and bitmap-pattern behavior.
- Mesh fills with editable points and curved edges; retain vector output where implemented.
- Saved styles, reusable palettes, recent colors, and custom palettes as future enhancements.
- Effects must be editable where practical and must not unexpectedly rasterize vector content.

### 5.3 Typography

- Text creation and editing; font family, size, weight, italic, alignment, letter spacing, leading, underline, and strikethrough.
- Import TTF/OTF fonts locally and keep them available offline; preserve font embedding behavior in SVG export where supported.
- Convert text to curves/outlines.
- Future typography work may include character-range styling, kerning, paragraph styles, columns, linked text frames, text-on-path, and richer text flow. Do not expose controls for unfinished functions.

### 5.4 Images, tracing, and assets

- Import and transform raster images; maintain aspect ratio and non-destructive placement.
- Bitmap tracing with threshold/color-level controls, hole handling, preview, and centerline mode where implemented.
- SVG import/export with clear compatibility boundaries. Import paths, basic shapes, groups, transforms, and solid colors as currently supported; expand format coverage through tests.
- Export selected objects, pages, and documents to supported SVG/PNG/PDF formats. Preserve vector data when the target format supports it.
- Multi-page projects, per-page SVG/PNG export, PDF of all pages, and ZIP bundles as established in the current project.

### 5.5 Pages, layers, and object management

- Multi-page documents with per-page size, layers, guides, and other page properties.
- Layer creation, rename, duplicate, reorder, hide/lock, and delete with safe handling of contained objects.
- Object Manager with persistent object names, rename, duplicate, stacking order, and search where implemented.
- Undo/redo must cover the documented scope of object, layer, guide, and page state. Clearly document operations currently outside undo history.
- Autosave and recovery must be crash-safe; never destroy the last valid saved project on a failed write.

## 6. WORKSPACE AND UI REQUIREMENTS

The current signature **gold accent** must be retained. Preserve the existing Dark Mode and add a complete **Day Mode**. Theme selection should include System Default, Dark, and Day.

### 6.1 Default workspace

- Default opening layout: **Classic Workspace (Compact)**.
- Keep alternative workspace layouts optional and selectable in Settings.
- Suggested alternatives: Full Canvas, Illustration, Typography, and Custom.
- Do not remove the current Classic panels or Full Canvas behavior.
- Add **Hybrid Studio** as a third selectable workspace, using the Full Canvas layout as its structural foundation: canvas-first, compact overlays, and expandable studio controls. Preserve Classic Workspace and Full Canvas unchanged.
- Hybrid Studio must distinguish Vector and Paint workspaces while retaining one document context. Never represent planned raster capabilities as implemented; enable Paint tools only when the raster engine and paint-layer model are actually delivered and tested.

### 6.2 Workspace customization

Provide settings and interactions for:
- Toolbox compactness and adjustable tool icon size/width.
- Color palette width and swatch size (initial implementation: adjustable 3–10 columns and 22–52 dp swatches, persisted across restarts).
- Panel spacing, opacity, position, width/height, and resizing.
- Draggable panels and docking/reflow behavior.
- Collapsible side panels and saved panel visibility/positions.
- Canvas Focus Mode to maximize drawing space.
- Left-handed / mirrored workspace.
- Workspace presets and reset-to-default behavior.
- Floating color picker, recent colors, and custom palettes.
- Context-sensitive properties that show relevant controls for the selected object/tool.
- Touch target and handle-size preferences.

Workspace customization must persist safely and should not corrupt or obscure the canvas. Provide a predictable reset option. Respect system insets, device rotation, and different screen sizes.

### 6.3 Interaction quality

- Touch-first controls with suitable target sizes.
- Stylus support and pressure sensitivity where hardware/API support exists.
- Multi-touch gestures must not conflict with object editing.
- Maintain the existing undo/redo gestures and drawing-mode button behavior unless a tested improvement is approved.
- Menus, dialogs, tooltips, and settings should use a coherent theme.
- All controls need meaningful labels and accessibility descriptions.
- Avoid panel overlap and preserve usable canvas space.

## 7. TECHNICAL ENGINEERING REQUIREMENTS

- Keep rendering responsive; avoid blocking the UI thread for tracing, geometry operations, imports, or expensive calculations.
- Use background execution with lifecycle-safe cancellation and progress reporting.
- Use robust geometry algorithms for path booleans, offsets, mesh operations, clipping, and hit testing. Validate edge cases such as self-intersections, tiny segments, holes, and degenerate paths.
- Keep model, rendering, input, persistence, and UI responsibilities reasonably separated without gratuitous abstraction.
- Avoid loading unnecessarily large bitmaps into memory; scale previews and manage caches safely.
- Validate imported SVG, font ZIPs, image files, and project data. Apply limits to archive entries, expanded sizes, path traversal, and malformed content.
- Preserve offline operation. Do not introduce telemetry or analytics without explicit approval.
- Store user projects in app-private or user-selected storage with clear backup/export behavior.
- Ensure autosave is atomic/crash-safe and recovery errors are visible without deleting recoverable data.

## 8. DOCUMENT FORMAT AND DATA SAFETY

- Preserve compatibility with existing `.vdt` v2 and older single-page documents as supported by the current code.
- Any future format change must be versioned and accompanied by migration tests and sample fixtures.
- Do not silently discard unsupported objects or properties during import/save/export.
- Keep original imported image/font assets intact where required for document fidelity.
- Make destructive actions explicit and undoable where practical.
- Never overwrite user files without consent.
- Backups must be complete and cumulative when requested; include all project files, not only patches, unless the user explicitly asks for a patch.

## 9. TESTING AND ACCEPTANCE GATES

Before declaring an update complete:

1. Inspect the existing implementation and identify affected features.
2. Make the smallest safe change that meets the requirement.
3. Add or update unit tests for geometry, serialization, settings, and other testable logic.
4. Run Gradle unit tests and the appropriate debug/release build when the environment supports it.
5. Validate ZIP structure and ensure workflows are in the correct `.github/workflows/` paths.
6. Check that no keystore, password, token, or private credential is included.
7. Run regression checks against existing functionality, especially `.vdt` loading/saving, multi-page documents, autosave/recovery, layers, object operations, SVG import/export, and workspace persistence.
8. Clearly state what was and was not tested. Device testing on Android 10+ remains separate unless actually performed.

Do not call source inspection a successful build. Do not claim a feature is complete merely because a button or model field exists.

## 10. GITHUB AND UPDATE DELIVERY WORKFLOW

The repository uses GitHub Actions workflows named `unpack.yml` and `ci.yml` under `.github/workflows/`.

- `unpack.yml` accepts a project/update ZIP, rejects absolute paths, `..` traversal, symlinks, and unsafe archives, and applies files additively.
- It must not overwrite `.github/` workflow files during archive extraction.
- It must not delete files missing from an update archive.
- Keep archive entry-count and expanded-size limits.
- CI should support manual `workflow_dispatch`, run tests, build the APK, and upload useful artifacts including a concise CI report and build log.
- Use pinned/maintained official actions, least-privilege permissions, and concurrency controls.
- If a workflow file itself needs modification, provide it for the user to edit/upload manually when the unpack workflow is designed to exclude `.github/`.
- Do not push to the user's repository without explicit authorization.
- Each update should include a concise change report and a complete cumulative repository ZIP when requested. Focus reports on files changed, file sizes, validation status, and next required user action.

## 11. ANDROID APK SIGNING POLICY

The user has approved creating a **new permanent Android app-signing identity** because the original signing key may be unavailable. The app is for personal use and is not currently being treated as a Google Play release.

- Generate the new keystore locally in a trusted environment using JDK `keytool`; do not generate or store the private keystore inside the public repository.
- The user must choose and securely retain the keystore password, key alias, and key password. Never ask the user to paste them into chat.
- Back up the `.jks` file securely in at least two user-controlled locations. Loss of this new key will prevent future sideloaded updates from matching its signature.
- Keep the existing application ID `com.topz.vecdraw`.
- All future APK releases must use this same new keystore. Do not regenerate it for each build.
- For GitHub Actions, store the base64-encoded keystore and credentials as repository/environment Secrets. Never put secret values in workflow YAML, source files, ZIP backups, logs, or public commits.
- Decode the keystore to a temporary runner path during CI, build the signed release APK, and remove the temporary keystore after the job.
- Keep debug builds available for development. A release build should be signed only when all required signing secrets are present; otherwise CI must clearly report that release signing was skipped rather than silently publishing an unsigned APK as signed.
- Because this is a new signing identity, an APK signed with it cannot update an installation signed by the old key. The user has accepted uninstalling the old personal installation. Back up `.vdt` projects and any exported assets first; uninstalling removes app-private data.
- Do not increment or change application ID solely because the signing key changes.

## 12. CURRENT BASELINE — DO NOT MISTAKE FOR FULL FEATURE PARITY

The Update 05 codebase currently documents and/or contains the following established functionality. Preserve it and verify it during future changes:

- Native Kotlin Android vector editor; Android 10+; offline/no network permission.
- Knife, Virtual Segment Delete, 4-corner Envelope, mesh fill, draggable mesh points, cubic mesh edges/handles.
- Uniform, fountain, and bitmap-pattern transparency masks.
- True contour offset and perspective extrude.
- Dockable/reflowing Properties, Status, Toolbox, and Palette panels; floating overlays; saved panel geometry/visibility.
- Settings for canvas/grid/guide/selection colors, grid/panel opacity, tool icon size, snap radius/types, freehand smoothing, undo steps, and touch-handle size.
- SVG import for paths, basic shapes, groups, transforms, and solid colors.
- Group/ungroup, copy/cut/paste, paste-in-place, align/distribute, combine/break apart, weld/intersect/exclude/trim/subtract.
- Rulers, guides, zoom-to-page/selection/100%, export selection, step-and-repeat, saved styles, and multi-touch undo/redo.
- Lasso fill, imported TTF/OTF fonts, text/image rotation, text-to-curves, radial gradients and middle stops.
- Bitmap tracing with threshold/color levels/holes, live preview and centerline mode; live clipping/put-inside-shape; blend along path; symbols; stylus pressure where supported.
- Multi-page documents, page navigation, PDF of all pages, ZIP per-page SVG/PNG, `.vdt` v2 compatibility.
- Classic panels and Full Canvas layout, compact quick controls, contextual bar, popup tree menu, left-handed mirror, drawing-time button fade.
- Typography foundation: bold, italic, font family, alignment, letter spacing, leading, underline, and strikethrough.
- Object Manager and layer rename/duplicate/reorder/delete actions as documented.
- Undo/redo snapshots cover the documented active-page object/layer/guide/dimension/unit/grid/active-layer state; page-list operations remain outside undo history in the current baseline.
- Crash-safe autosave using Android `AtomicFile`; invalid recovery data is retained for diagnosis.

The README, roadmap, and QA checklist are the detailed implementation references. This baseline list is not a guarantee that every listed function has passed device-level testing.

## 13. REQUIRED RESPONSE / UPDATE REPORT FORMAT

For each development update, provide a short report:
- Update number and purpose.
- Files added/changed.
- Existing functionality preserved.
- Build/test/validation results (state unrun checks explicitly).
- Full project ZIP name and size, if generated.
- Any manual GitHub or Android-device steps required.

Keep reports concise and prioritize complete, usable files over lengthy narration.

---

**Governing instruction:** When requirements conflict, preserve user data, existing functionality, offline operation, and signing-key security first. Ask one concise clarification only when a decision cannot safely be inferred. Never invent implementation or test results.


## Update 15 — Context-sensitive properties and gesture conventions
- Properties must be selection-aware: collapse the Properties panel when nothing is selected and expand it automatically when a selection appears, while keeping its title available for manual access.
- Shape/image selections expose applicable fill, outline, effects, and bounds controls. Text-only selections additionally expose font selection, text size, emphasis, alignment, letter spacing, and line leading. Mixed selections must not expose text-only controls.
- Single tap selects a tool or object. Long-press exposes secondary tool/object actions. Preserve existing toolbox long-press options. Object Manager long-press actions include relevant edit, rename, duplicate, lock/unlock, and delete operations.
- Do not add canvas long-press handlers if they conflict with direct manipulation, node editing, or multi-touch gestures. Prefer safe object-manager context actions.


## Update 15.2 UI interaction standard
- Preserve the original compact Properties bar arrangement (Colour, Outline, Effects, Size & position) as the baseline; it stays visible without selection. Text Typography controls may appear contextually without rearranging those original groups.
- Toolbox: single tap activates; long-press opens tool-specific options. No visible three-dot options controls.
- Object Manager: single tap selects; long-press on the object row opens context actions. No visible three-dot options controls.
