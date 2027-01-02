# Finder Menu, Duplicates, and Trash Can — Implementation Plan (for review)

**Status:** Draft for owner review. No feature code has been changed yet.
**Scope:** Selected Drive/Folder starting point, drive-aware Add/Remove, mask-based Find files, strict+fuzzy duplicate review, and a recoverable Finder Trash Can.

## Locked decisions

- **Trash Can:** one Trash Can per Finder area at `<finder-home>/trash/` (Option A). Non-kept duplicate copies are moved there with their original drive/folder/path recorded. Trash items are highlighted and can be restored to their original location.
- **Empty Trash Can:** the Empty Trash Can control/icon appears **only** when the selected location is the Trash Can folder. Emptying it permanently deletes items and requires explicit confirmation with failure reporting.
- **Duplicate matching:** strict `name + size + hash` matching **supplements** the existing content-based duplicate logic. The review view highlights each condition as a fuzzy indicator so the user can flag the appropriate action.
- **Filename matching:** filename comparison for strict matching is **case-sensitive**. When the size and stored hash match, case-different names remain visible as fuzzy duplicate candidates with a name-mismatch indicator so the user can decide.
- **Selected location:** shown in the menu as Drive/Folder; default is the Finder install folder; persisted per Finder area in `<finder-home>/menu-state.json`.
- **Find files:** searches the selected Drive/Folder by default; if it is not inside an indexed root, warn and ask before searching all indexed roots. Mask syntax uses `*`, `?`, `;` for OR alternatives, Enter = `*`, no path separators.
- **Add:** automatically selects the newly added Drive/Folder. **Labels:** show drive letter/volume + full path + mapped target (e.g. `Z: → \\server\share`) when available.
- **Restore conflicts:** never silently overwrite. Prompt **Keep both** (suffix name), **Replace**, or **Skip**; report every failure.

---

## UX target

```text
=== Finder ===
Selected Drive/Folder: C:  |  C:\Users\dirt\AppData\Local\Programs\Finder

  1) Open Finder web page            (open)
  2) Check for changes / rescan      (scan)
  3) Find files by mask in Drive/Folder (find)
  4) Show latest changes             (changes)
  5) Find duplicates (strict + fuzzy) (duplicates)
  6) Show status                     (status)
  7) Add a drive/folder              (add)
  8) Remove a drive/folder           (remove)
  9) Change selected drive/folder    (select location)
 10) Run doctor                      (doctor)
  h) Show history                    (history)
  ?) Show all Finder commands        (--help)
 Esc) Exit
```

When the selected location is the Trash Can, replace the normal location line with `Selected: Trash Can`, show `Restore item(s)` and show the `Empty Trash Can` option/icon **only** in that context.

---

## Implementation steps

### Step 1 — Add shared engine support in `finder.py` (prerequisite)

`finder.py` is currently a smoke-test scaffold. Before menu features can operate on real data, add the minimal core commands needed by the menu (following `PLAN.md` formats):

- `drives --json` / `menu-drives`: read-only drive/volume enumeration shared by all launchers.
- `add <path>` / `remove <path-or-id>`: update `finder/config.json`, scan/index, and remove roots without touching files.
- `find --mask <pattern> [--scope <path>] [--json]`: query the current index.
- `duplicates [--json]`: read the current database baseline and produce strict/fuzzy duplicate groups.
- `trash list|restore|empty`: Trash Can operations (Step 6).

Define stable JSON schemas for these outputs so `finder.ps1` and `finder.sh` render the same behavior.

### Step 2 — Selected Drive/Folder state and menu labels

Files: `finder.ps1`, `finder.sh`, `finder.py` (helper), README/menu help.

1. Add a menu-state path resolver:
   - `<finder-home>/menu-state.json`, where `finder-home` comes from `FINDER_HOME`/area resolution or the platform default.
   - If missing/corrupt, default to the folder containing `finder.py`/launcher and the matching drive/volume label.
2. Store:
   ```json
   {
     "schema": 1,
     "selected_drive": "C:",
     "selected_folder": "C:\\Users\\dirt\\AppData\\Local\\Programs\\Finder",
     "updated_at": "2027-01-01T00:00:00Z"
   }
   ```
   For the virtual Trash Can location, store `"selected_location": "trash"` (or equivalent explicit marker) so it is never mistaken for a real filesystem folder.
3. Update menu header and labels:
   - Header shows `Selected Drive/Folder: <label> | <path>`.
   - Replace user-facing Folder with **Drive/Folder** in prompts, actions, status/error strings, and help.
   - Add `9) Change selected drive/folder`; persist on valid selection; reject files/missing/invalid paths with a clear retry.
4. Do not add menu state to `finder.fossil` config hash or indexed data.

### Step 3 — Drive enumeration and drive-aware Add/Remove

Files: `finder.py`, `finder.ps1`, `finder.sh`.

1. `drives --json` returns for each drive/volume:
   - Windows: drive letter (`C:`, mapped `Z:`), optional label, mapped UNC target (e.g. `\\server\share`), ready/unavailable state. Enumerate already-mapped network drives only; never prompt for or store credentials. Allow typed UNC paths as an explicit path option.
   - Linux/BSD: mounted filesystems/mount points from system mount info/`df`, source device/share when available.
   - macOS: `/` plus mounted `/Volumes/*`.
   - Bounded per-drive probing so an offline network mount cannot hang the menu.
2. **Add flow:**
   - Show numbered list: `Select drive/volume [number/letter or path, Enter = selected]:`.
   - Then `Drive/Folder path to add [default: <selected or drive root>]:`.
   - Expand `~`, relative paths against selected drive, quoted paths, and UNC paths.
   - Validate directory exists/readable; call `finder.py add <absolute path>`.
   - On success, update `menu-state.json` to the new Drive/Folder.
3. **Remove flow:**
   - List configured roots with `Drive/Folder`, path, and `(unavailable)` state.
   - Permit selection by number/path/root id; confirm; call `finder.py remove`.
   - Work even when the mapped drive is offline; never modify files.

### Step 4 — Find files by mask

Files: `finder.py`, `finder.ps1`, `finder.sh`.

1. Prompt:
   ```text
   Find files in Drive/Folder: C:\Users\dirt\Documents
   File mask [e.g. *.pdf, report*.docx, *.jpg;*.png — Enter = *]:
   ```
2. Parse masks:
   - Trim whitespace; split on `;`; drop empty alternatives; Enter/blank = `*`.
   - Allow `*` and `?`; reject `/` or `\` in masks with a short retry message.
   - Matching is case-insensitive against base file name (existing search behavior); multiple masks are OR.
3. Scope check:
   - Default results must have `source_path` under the selected Drive/Folder using platform path normalization.
   - If the selected Drive/Folder is not inside any indexed root, print a warning and ask `Selected Drive/Folder is not indexed. Search all indexed roots instead? [Y/n]`.
   - If the selected location is Trash Can, do not search indexed files; show Trash Can items instead (Step 6).
4. Implement `finder.py find --mask ... --scope ...`:
   - Read current published index shards, no file reads/rescans.
   - Output grouped by Drive/Folder with name, full `source_path`, size, modified time; highlight matching mask text.
   - JSON output includes drive/folder, name, rel_path, source_path, size_bytes, mtime_ns, kind, hash, change, archive.
   - Show stale-index warning if current config hash differs.

### Step 5 — Duplicate scan: content grouping + strict/fuzzy conditions

Files: `finder.py`, `finder.ps1`, `finder.sh`, duplicate report schema/docs.

1. Read only the current database baseline records (regular files with non-null size/hash); empty-folder records excluded.
2. Build **content groups** by `(size_bytes, hash)` — preserving the existing content-hash duplicate logic. Missing `hash` records are counted under `skipped.hash_missing` and never grouped; if any exist, show a hint to run scan with hashing enabled.
3. For each content group with ≥2 files, compute indicators per record and group:
   - `hash`: matched (all group records share hash).
   - `size`: matched (all group records share size).
   - `name_exact`: base name matches case-sensitively; `name_case_diff`: same letters ignoring case; `name_diff`: different name.
   - `strict`: true when name is an exact case-sensitive match, size matches, and hash matches.
4. Produce review groups:
   - **Strict group:** same exact name + size + hash, ≥2 copies. Prompt keeper selection.
   - **Fuzzy group:** size + hash match but names differ (case-only or different). Highlight indicators (e.g. `Name: case-diff`, `Size: match`, `Hash: match`) and let the user flag action (`treat as duplicate`, `skip`, `quit`). No automatic action.
   - Do not hide content duplicates merely because names differ; mark them as fuzzy candidates.
5. Group input validation before any action:
   - Re-check each file on disk (exists, regular file, not symlink/reparse escape, size/mtime and hash unchanged from DB record).
   - Skip and report files changed/missing/unreadable since scan; never move them based on stale metadata.

### Step 6 — Trash Can subsystem

Files: `finder.py`, `finder.ps1`, `finder.sh`, README/PLAN docs.

#### Storage layout (Option A)
```text
<finder-home>/
  trash/
    index.json                 # summary/index of trashed items
    items/
      <trash-id>/
        payload/
          <original-name>      # the moved file (name preserved)
        origin.json            # original location and verification data
```

`origin.json` records:
```json
{
  "schema": 1,
  "trash_id": "t-20270101-120000-ab12",
  "original_drive": "Z:",
  "original_folder": "Z:\\Archive\\2025",
  "original_path": "Z:\\Archive\\2025\\report.pdf",
  "original_root": "Z:",
  "name": "report.pdf",
  "size_bytes": 2411724,
  "hash": "3f9a2...",
  "moved_at": "2027-01-01T12:00:00Z",
  "source_operation": "duplicate-keeper",
  "source_group": "g-0001"
}
```

- File moves:
  - Same volume: atomic rename into trash payload where possible.
  - Cross-volume (e.g. mapped `Z:` to local `<finder-home>`): copy to a temp name inside the item folder, verify size/hash, then remove source; on failure leave source intact and clean up temp/trash item.
- Trash Can is a **virtual location** shown in the Drive/Folder picker (e.g. `Trash Can`). It is excluded from indexing, search, and duplicate scans; `<finder-home>` is already skipped by the indexer.
- Trash Can items are displayed with a dedicated `Trash` highlight/label (distinct accessible token, not reusing Deleted/Archive/Empty/Duplicate colors). The menu and future page show original path, trash date, size, and contents.
- Trash Can operations:
  - `trash list --json`: items with origin metadata.
  - `trash move <source> --operation duplicate-keeper --group <id>`: re-verify, create item metadata, move, atomically update index, log result.
  - `trash restore <trash-id> [--as keep-both|replace|skip]`: resolve original path; if original drive/folder missing or offline, leave item in Trash and report failure; if target exists prompt **Keep both / Replace / Skip** (never silent overwrite); restore via temp/copy-verify for cross-volume; on success remove item from Trash and index.
  - `trash empty`: **only callable when the selected location is Trash Can**; requires explicit confirmation (`Type EMPTY to permanently delete N item(s)` or two-step confirmation); deletes each item individually, logs success/failure, keeps failed items in Trash with error details, reports counts; never partially reports success for failed items.
- Duplicate keeper flow:
  1. Show group copies with strict/fuzzy indicator flags.
  2. Prompt `Keep which copy? [1-N, s=skip, q=quit]` (explicit number required; Enter/skips; Esc/q quits).
  3. Re-verify all involved files.
  4. Show summary: `Keep <path>. Move N other copy/copies to Trash Can? [y/N]`; require yes; default No.
  5. Move non-kept copies to Trash Can via `trash move`; never modify keeper; record audit log.
  6. For fuzzy groups (name mismatch), require user to explicitly flag `treat as duplicate` before any move prompt.
  7. After moves, mark affected roots stale and offer/run rescan. On any failure, report exactly what moved, what stayed, and why.

### Step 7 — Menu integration and Trash context

Files: `finder.ps1`, `finder.sh` (both must stay in parity), README.

- Render selected Drive/Folder at top of every menu screen.
- Drive/Folder select action uses `drives --json` and persists state.
- When selected location is Trash Can:
  - header shows `Selected: Trash Can`;
  - show `Restore Trash item(s)` action;
  - show `Empty Trash Can` option/icon **only** here;
  - hide/disable normal Find/Duplicate index actions or clearly state they do not search Trash.
- When selected location is a real drive/folder, the Empty Trash Can option/icon is absent.
- Keep CLI/non-interactive direct modes working without menu state.

### Step 8 — Tests and QA

1. **Unit tests (`finder.py` / launcher helpers):**
   - Mask parser: `*`, `?`, `;` OR, blank=`*`, whitespace, invalid separators, case-insensitivity.
   - Duplicate classifier: same exact name+size+hash = strict; case-different name with same size/hash = fuzzy name_case_diff; different name same size/hash = fuzzy name_diff; different size/hash excluded; null hash skipped; empty folders excluded.
   - Menu state: default install folder, persisted selection, corrupt state fallback, Trash virtual location round-trip.
   - Drive enumeration mocks: Windows local/mapped/offline UNC targets; Linux/GhostBSD mounts; macOS `/Volumes`.
   - Trash manifest: origin fields, ID generation, collision-safe payload names, cross-volume copy-verify failure leaves source intact.
   - Restore conflict prompt choices: Keep both (suffix), Replace, Skip; offline/missing original path failure keeps item.
   - Empty Trash: confirmation required, only Trash Can context, per-item failure reporting/remaining items.
2. **Launcher tests (PowerShell + dash/sh/bash):**
   - Non-TTY scripted menu input for header, selection, Add/Remove drive prompts, mask prompt, duplicate group prompt, keeper/skip/quit, Trash restore/empty gating, Esc exit.
   - Verify `finder.ps1` and `finder.sh` label parity (`Drive/Folder`, mapped target, Trash Can).
3. **Integration tests with index fixtures:**
   - Add/remove roots, find mask/scope, duplicate strict + fuzzy report, keeper moves to Trash, index rescan, restore, Keep both/Replace/Skip, Empty Trash.
4. **VM tests:**
   - Extend `finder-test` SelfTest / payload with fake index/trash fixtures; add real VM checks for menu display, mask search, duplicate/trash move + restore + empty confirmation on Win11/Linux/GhostBSD (with real files in test folders).
5. **Acceptance criteria:** add concrete checks for each locked decision above (default location, drive-aware prompts, mask behavior, fuzzy indicators, keeper flow, trash highlight/restore/empty-only-in-trash, failure reporting).

### Step 9 — Documentation and review checkpoints

- Update `finder-test.README.md`, `installer-test.README.md` if menu bootstrap changes, and main `README.md`.
- Update `PLAN.md` feature sections to incorporate Trash Can and fuzzy/strict duplicate behavior.
- Present diff and test results for review before commit/push.

---

## Suggested build order

1. `finder.py` drives/state/store helpers + menu state/labels.
2. Drive-aware Add/Remove + selected-location persistence.
3. Find files mask/scope engine + menu flow.
4. Duplicate content grouping + strict/fuzzy classifier/report.
5. Trash storage/move/restore/empty + duplicate keeper action.
6. Menu Trash context + Empty Trash gating/icon.
7. Tests, VM tests, docs, plan updates.
