# Vec.Draw development roadmap

This roadmap prioritizes a reliable Android vector editor while preserving the existing offline-first design and `.vdt` compatibility.

## Development rules

- Keep existing documents readable; changes to the native format must be versioned and migration-tested.
- Prefer non-destructive operations and explicit confirmation before destructive document changes.
- Do not advertise a feature as complete until it has an implementation and a reproducible test.
- Keep rendering and geometry independent from UI wherever practical.
- Test on Android 10 (API 29) and a current Android release, including a mid-range device.

## Milestone 0 — Baseline and safety

- [x] Review the supplied source archive and identify the current architecture.
- [x] Add layer rename, duplicate, reorder, and delete-with-object-preservation actions to the Object Manager.
- [x] Preserve the legacy integer layer-index representation and `.vdt` serialization.
- [ ] Establish a repeatable CI build and retain build artifacts.
- [ ] Add regression fixtures for legacy single-page `.vdt` and multi-page v2 projects.
- [ ] Add automated geometry, serialization, and SVG import/export tests.

## Milestone 1 — Core editing reliability

- [x] Expand undo/redo snapshots to cover the active page's objects, layers, guides, page dimensions, unit, and grid settings.
- [ ] Extend undo/redo to page-list operations (add, duplicate, delete, reorder) with project-level history.
- [ ] Add stable object names and a searchable object/layer tree.
- [ ] Add object rename, duplicate, reorder, isolate, and multi-select operations.
- [ ] Ensure hidden and locked objects cannot be accidentally selected or edited.
- [ ] Improve clipboard interoperability and preserve vector data where possible.
- [ ] Add crash-safe, atomic autosave and recovery validation.

## Milestone 2 — Typography

- [ ] Character-level formatting and per-glyph kerning controls.
- [x] Add persistent underline and strikethrough character decorations (object-level formatting).
- [ ] Paragraph styles, indentation, lists, and columns.
- [ ] Linked text frames and text wrap around objects.
- [ ] OpenType feature support where the Android text stack permits it.
- [ ] Font substitution warnings and robust font embedding/licensing metadata.

## Milestone 3 — Effects and illustration

- [ ] Non-destructive effect stack with editable parameters.
- [ ] Gaussian blur, glow, bevel/emboss, and richer shadow controls.
- [ ] Artistic Media brush engine with stylus pressure and tilt where available.
- [ ] Distortion and perspective tools with stable geometry behavior.
- [ ] Performance profiling for large paths and complex documents.

## Milestone 4 — Print and interoperability

- [ ] Separate document color model from UI color-picker modes.
- [ ] ICC profile-aware RGB/CMYK conversion and soft proofing.
- [ ] Spot colors, overprint preview, bleed, and crop/registration marks.
- [ ] PDF preflight and print-focused export validation.
- [ ] EPS/DXF support and documented SVG/PDF compatibility subsets.
- [ ] Import/export fidelity test corpus; do not claim full AI/CDR compatibility without it.

## Milestone 5 — Bitmap and workflow ecosystem

- [ ] Non-destructive bitmap adjustments and masks.
- [ ] Templates, asset organization, and reusable document components.
- [ ] Customizable shortcuts and workspace profiles.
- [ ] Plugin/API boundary only after the document and rendering APIs stabilize.

## Definition of done

A feature is complete only when it has: (1) a documented user workflow, (2) input validation and failure handling, (3) undo/redo behavior defined, (4) save/reopen coverage, (5) accessibility/touch behavior checked, and (6) a regression test or documented manual test on a real Android build.

## Milestone 1 — Object Manager progress (Update 3)

- [x] Add backward-compatible optional object names in VDT records.
- [x] Add object rename, duplicate, and same-layer stacking reorder actions.
- [x] Add object/layer content search in the Object Manager.
- [ ] Add true nested group model and tree rendering (current group IDs remain flat).
- [ ] Add isolate mode and multi-selection controls.
- [ ] Add project-level page history and automated tests.


## Update 08 — Workspace customization foundation

- [x] Add persisted palette column count (3–10) to Settings.
- [x] Add persisted palette swatch size (22–52 dp) to Settings.
- [x] Apply palette layout preferences whenever the colour panel is opened.
- [ ] Add toolbox width/compactness and per-workspace presets in a later update.
- [ ] Add UI regression coverage on Android 10+ devices.


## Update 09 status — completed in source
Toolbox width and vertical density customization are implemented and persisted. Horizontal toolbox orientation remains a follow-up item pending layout/device validation so the existing dock and scroll behavior is not destabilized.


## Update 10 — compact toolbox and install continuity
- [x] Set the default toolbox width to 48 dp and add a 44–88 dp range.
- [x] Make Compact spacing the default and reduce cell padding/margins.
- [x] Scale toolbox icons to the available width while preserving global icon-size settings.
- [x] Document that routine updates must use the signed Release APK, not the Debug APK.
- [ ] Confirm the same permanent signing certificate is used by the installed app and every subsequent Release APK.
- [ ] Verify a direct in-place update on the user's phone after CI produces the signed Release APK.


## Update 11 — ultra-slim and vertically resizable Toolbox
- [x] Lower Toolbox minimum width to 20 dp while retaining the 88 dp maximum.
- [x] Scale tool icons and reduce cell padding/margins for very narrow widths.
- [x] Add a bottom drag grip to resize Toolbox height vertically.
- [x] Persist the resized Toolbox panel height with the existing panel layout.
- [ ] Verify 20 dp, intermediate, and maximum widths on the phone.
- [ ] Verify bottom-edge dragging, scrolling, docking, and panel restoration on the phone.
- [ ] Run GitHub Actions build and test all existing tool interactions.
\n## Completed in Update 12\n- Compact Palette panel with 20 dp minimum width and configurable width.\n- Vertical height resizing via bottom drag handle.\n- Persisted Palette panel dimensions and position.\n

## Update 16 — Hybrid Studio foundation (0.4.0)
- [x] Add Hybrid Studio as a third layout, built on the existing Full Canvas structure.
- [x] Preserve Classic Workspace and Full Canvas as separate selectable layouts.
- [x] Add persisted Vector / Paint workspace selection in Hybrid Studio.
- [x] Add compact Hybrid Studio access to Layers & Objects, Colour, Brush Studio foundation, and Paint categories.
- [x] Clearly identify raster painting and brush-engine features as planned; do not expose non-functional paint tools as working tools.
- [x] Change CI to Debug APK + always-uploaded diagnostics only; remove release-signing secret references from the CI workflow.
- [ ] Verify the Debug APK and all existing vector workflows on the user's Android device.
- [ ] Implement and validate the raster engine, raster paint layers, and brush rendering in later milestones before enabling Paint tools.
