# Vec.Draw manual regression checklist

Run these checks on a debug APK built from the same commit. Record device model, Android version, commit, and result.

## Project compatibility
- [ ] Open a legacy single-page `.vdt` project.
- [ ] Open a multi-page v2 `.vdt` project.
- [ ] Save As, close, reopen, and compare page count, dimensions, layers, guides, text, paths, and embedded images.
- [ ] Pause/resume the app and verify autosave recovery.

## Undo/redo and document state
- [ ] Draw an object, undo, and redo; verify geometry and styling are restored.
- [ ] Add, rename, duplicate, reorder, and delete layers; undo and redo each operation.
- [ ] Toggle layer and object visibility/locking; undo and redo each change.
- [ ] Change page dimensions, units, and grid spacing; undo and redo each change.
- [ ] Add/move/remove guides; verify guide edits participate in undo/redo.
- [ ] Cancel an in-progress drag and verify the full pre-gesture document state is restored.
- [ ] Verify the configured undo limit is respected on a large document.
- [ ] Confirm page add/delete/reorder history behavior is documented (project-level history is not yet implemented).

## Layers and Object Manager
- [ ] Add and rename a layer; verify the name persists after save/reopen.
- [ ] Duplicate a populated layer; verify objects are copied and remain independently editable.
- [ ] Move a layer up and down; verify objects stay on the intended layer and visual stacking changes correctly.
- [ ] Delete a layer with objects; verify objects move to the indicated surviving layer.
- [ ] Attempt to delete the final layer; verify the app keeps one layer.
- [ ] Toggle layer/object visibility and lock; verify hidden/locked content cannot be edited unintentionally.

## Editing and rendering
- [ ] Draw and edit paths with straight and curved nodes.
- [ ] Test group, ungroup, combine, break apart, weld, intersect, exclude, trim, and subtract.
- [ ] Test gradients, mesh fills, transparency, clipping, shadows, and rotation.
- [ ] Test text, imported fonts, text on path, and convert to curves.
- [ ] Test stylus pressure if supported by the device.

## Import/export
- [ ] Import representative SVG files containing paths, groups, transforms, gradients, clipping, and text.
- [ ] Export SVG and reopen it in Vec.Draw and at least one independent SVG viewer.
- [ ] Export PDF and verify page size, page count, transparency, and text/vector fidelity.
- [ ] Export PNG/JPEG at multiple resolutions and verify dimensions.

## Stability and performance
- [ ] Test a document with 500+ objects and several complex paths.
- [ ] Repeatedly undo/redo long edit sequences.
- [ ] Rotate the device and switch between Classic and Full Canvas layouts.
- [ ] Confirm no crash, ANR, or unrecoverable project corruption during the above workflows.

## Update 3 — Object Manager

- [ ] Open a legacy VDT document; confirm unnamed objects display generated labels.
- [ ] Rename an object, save, close, reopen; confirm its name persists.
- [ ] Duplicate PATH, TEXT, and IMAGE objects; confirm geometry and appearance remain intact and copies are offset.
- [ ] Reorder objects within a layer; confirm stacking changes and other layers remain intact.
- [ ] Search by object name, text contents, type, and layer name; clear search and confirm all entries return.
- [ ] Undo/redo rename, duplicate, and reorder operations.
- [ ] Build and install on Android API 29 and a current Android release.

## Release signing

- [ ] Confirm the keystore file is the original by comparing its certificate SHA-256 fingerprint with a previously released APK.
- [ ] Confirm alias and passwords using secure CI secrets, not committed files.
- [ ] Build release and verify APK certificate with apksigner.
- [ ] Test upgrade over the existing installed app before distribution.

## Font import (Update 4.1)
- [ ] Import one `.ttf` from internal storage and select it in the text editor.
- [ ] Import one `.ttf` from an external SD card using the system document picker.
- [ ] Import a `.zip` containing multiple `.ttf` / `.otf` files; verify all valid fonts appear in the text font list.
- [ ] Import a ZIP containing folders and unrelated files; verify unsupported entries are skipped without crashing.
- [ ] Import a corrupt ZIP and a ZIP with invalid font data; verify a clear failure/empty result and no app crash.
- [ ] Import a font whose filename already exists; verify the existing font is not overwritten.
- [ ] Force-close and reopen the app; verify imported fonts remain available.


## Update 5 — Crash-safe autosave recovery
- [ ] Draw a project with multiple pages, layers, paths, text, and imported images; background the app and reopen it.
- [ ] Force-stop the app after a successful autosave; verify the last committed project restores.
- [ ] Simulate an interrupted autosave write in a test build; verify AtomicFile restores the previous committed version.
- [ ] Make the autosave file invalid in a test build; verify the app remains usable and retains the recovery file rather than deleting it.
- [ ] Start a new empty single-page drawing; verify the previous autosave is cleared.
- [ ] Confirm autosave remains entirely app-private and requires no storage permission.

## Update 10 — compact Toolbox and signed update continuity
- [ ] On upgrade from Update 09, confirm the factory-default Toolbox migrates to 48 dp / Compact without changing a deliberately customized width or spacing.
- [ ] Set Toolbox width to 44 dp with the largest global tool icon preference; confirm icons scale to fit with no horizontal clipping.
- [ ] Test 48 dp Compact, Standard, and Comfortable spacing; verify tool hit targets remain usable.
- [ ] Change Toolbox width and icon size, close/reopen the app, and confirm preferences persist.
- [ ] Confirm every existing tool still selects correctly and long-press still opens its tool options.
- [ ] Run CI with all four signing secrets; confirm both Debug and signed Release artifacts are produced.
- [ ] Install the signed Release APK, then install the next Release APK over it without uninstalling; confirm project files and settings remain.
- [ ] Do not use the Debug APK as an update to a Release installation.


## Update 11 — ultra-slim and vertically resizable Toolbox
- [ ] Set Toolbox width to 20 dp; confirm icons fit without horizontal overflow and the panel remains usable.
- [ ] Test intermediate widths and 88 dp maximum.
- [ ] Drag the bottom grip downward and upward; confirm only Toolbox height changes.
- [ ] Confirm the tool list scrolls when more tools exist than fit in the selected height.
- [ ] Close/reopen the app and confirm Toolbox width, height, and position persist.
- [ ] Confirm narrow-width header remains draggable and normal-width header controls return when widened.
- [ ] Confirm all tools, long-press options, docking, and other panels remain functional.


## Update 13 — font import, preview, and Palette panel
- [ ] In Edit, select multiple ZIP files in one picker session; confirm all selected archives are processed and the final imported/skipped summary is accurate.
- [ ] Include a ZIP with valid TTF/OTF files, unsupported files, a corrupt archive, and duplicate filenames; confirm valid fonts remain available and invalid files are skipped safely.
- [ ] Open New/Edit Text; type sample text and change font, bold, and italic; confirm the live preview updates immediately.
- [ ] Open Font Browser; search by font name, change sample text, inspect actual font rendering, and select a font.
- [ ] Narrow Palette to 20 dp and confirm controls/swatch cells remain usable and clipped content scrolls vertically.
- [ ] Widen Palette, change swatch size, and confirm settings update without affecting Toolbox.
- [ ] Drag Palette bottom grip shorter/taller; confirm height and position persist after closing/reopening the app.
- [ ] Confirm Classic and Full Canvas modes, existing palette modes, fill tap, outline long-press, custom colours, and all previous tools still work.


## Update 15 — Contextual Properties / long-press regression checks
- [ ] With no selected object, Properties collapses to its title; tapping the title can still reveal it manually.
- [ ] Selecting a shape expands Properties and shows fill, outline, effects, and size/position controls.
- [ ] Selecting a text object shows Typography controls; font browser, size, bold, italic, underline, strikethrough, alignment, letter spacing, and line leading apply to the selection.
- [ ] Mixed text/non-text selection does not expose text-only controls.
- [ ] Deselecting all objects collapses Properties again unless the user manually revealed it.
- [ ] Single-tap tool selection and existing toolbox long-press options still work.
- [ ] Single-tap Object Manager selection still works; long-press opens object actions without triggering a second selection action.
- [ ] Full Canvas contextual bar still appears only while a selection exists.
- [ ] Existing documents open and save without format migration or data loss.


## Update 16 — Hybrid Studio checks
- [ ] Select Hybrid Studio from Layout and confirm the canvas remains dominant.
- [ ] Confirm Vector / Paint selection persists after closing and reopening the app.
- [ ] Confirm Vector mode retains existing vector tools and selection controls.
- [ ] Confirm Paint foundation clearly reports that raster painting is not yet implemented.
- [ ] Open Hybrid Studio menu and verify Layers & Objects, Colour, Brush Studio foundation, and Paint categories are reachable.
- [ ] Switch between Classic, Full Canvas, and Hybrid Studio without losing document content.
- [ ] Confirm CI uploads the Debug APK on success and diagnostic artifact on both success and failure.
