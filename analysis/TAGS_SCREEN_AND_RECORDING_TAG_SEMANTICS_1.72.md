# Sensor Logger Android 1.72 — Tags screen and recording tag semantics

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** Hermes v99 pseudo-source from the original 1.72 bundle.  
**Evidence class:** static component/store reconstruction. No device tap-through was performed.

## 1. Result

The Tags route edits tags on one recording or a selected group of recordings. It derives its visible tag vocabulary from the entire recordings catalogue, not just the current selection. The UI distinguishes none / partial / full application in bulk mode and can apply or remove a tag across the selected recordings in one operation.

The screen also protects reserved system tags and confirms the removal of the final remaining occurrence of a tag. Changes are written into the recordings catalogue through `updateRecording`; this is not a separate tags database.

## 2. Route inputs and selection scope

**Component:** `TagsScreen`, HBC pseudo-source **1160720–1161446**.

The route accepts:
- `path`: one recording path.
- `paths`: an optional array of selected recording paths.

The screen chooses bulk mode only when `paths.length > 1`. If no `paths` array is supplied, it wraps `path` into a one-element array. A one-element `paths` array is therefore still single-recording mode.

It resolves the selected recording records through the app store's `getRecording(owner, path)` selector and retains their current tag arrays.

## 3. Global vocabulary and bulk tri-state

The screen counts tag occurrences by iterating every recording in the store's `recordings` collection and every non-null `recording.tags` array. The set of visible tags is the sorted list of keys in that count map.

For each global tag, bulk mode computes how many of the selected recordings contain it:

- **none**: zero selected recordings contain it.
- **partial**: at least one, but not every, selected recording contains it.
- **full**: every selected recording contains it.

The Tag component renders these three states differently:
- Full uses a solid/checkmark appearance.
- Partial uses a dashed/partial appearance.
- None uses the add-circle appearance.

Reserved tags are filtered out of the visible TagView list even though they may occur in recording data.

**Anchors:** global tag count aggregation **1160802–1160842**; per-tag bulk tri-state **1160843–1160923**; TagView reserved-tag filter and state styles **1161447–1161590**.

## 4. Add-tag behavior

The add handler (nested in TagsScreen, HBC **1161040–1161169**) runs these checks:

1. Trim leading/trailing whitespace.
2. If the trimmed string is empty, do nothing.
3. Compare its length against the imported `MAX_TAG_LENGTH` constant. If larger, show `tagsScreen.tagTooLong` / `tagsScreen.tagTooLongMessage`.
4. Call `checkReserved(tag)`. If reserved, show `tagsScreen.invalidTag` / `tagsScreen.invalidTagMessage`.
5. For each selected recording, add the tag only when its current tag list does not already contain it, then call `updateRecording` with the copied recording and updated `tags` array.
6. Clear the input field after the add operation.

The code trims the input first, then reads JavaScript string length and compares it with the imported MAX_TAG_LENGTH. The rejection branch runs only when input.length > MAX_TAG_LENGTH, so the code-level boundary is inclusive: a string whose length equals the constant is accepted. JavaScript string length counts UTF-16 code units, not user-perceived grapheme clusters. The exact numeric value of MAX_TAG_LENGTH is still opaque in the decompiler-visible closure: the shared utility exports a getter for a captured environment slot, but no assignment/value for that slot was recovered in the inspected pseudo-source. Do not hardcode 19 or 20 from UI copy alone. The English localization says “less than 20 characters”, while the Japanese localization says the equivalent of “20 characters or less”; this wording discrepancy does not override the actual greater-than comparison.

Adding a tag in bulk mode adds it to every selected recording that lacks it. In single mode it adds it to the one selected recording. Repeating an add does not create duplicates.

**Anchors:** input/add handler **1161040–1161169**; per-recording existence check, array append and `updateRecording` **1161080–1161131**.

## 5. Reserved tags

The shared helper `checkReserved` (HBC **685198–685233**) returns true for:

- Any tag whose name starts with `studyName:`.
- Exact tag `To Upload`.
- Exact tag `Uploaded`.
- Exact tag `Story`.
- Exact tag `Stream`.
- Exact tag `Result`.

These names are application-managed metadata/status tags and are hidden from the normal TagView list. They must not be offered as ordinary user-created tags.

The imported MAX_TAG_LENGTH is exposed through a getter on the shared utility module (HBC export getter **685188–685197**). TagsScreen reads it at **1161064–1161067** and compares input.length > MAX_TAG_LENGTH. The constant's captured value remains unresolved in the current pseudo-source; the localized boundary wording differs by language, so no exact integer is asserted.

## 6. Toggle behavior and last-occurrence confirmation

**Handler:** `onToggleTag`, HBC **1161198–1161443**.

### Single-recording mode

- The handler copies the selected recording's tags into a working array.
- If the tag is absent, it appends the tag.
- If the tag is present and the global catalogue count for the tag is greater than one, it removes it from this recording and updates the record immediately.
- If the tag is present and its global occurrence count is exactly one, it opens a confirmation alert:
  - Title: `tagsScreen.deleteTag`
  - Message: `tagsScreen.deleteTagMessage`
  - Cancel: `tagsScreen.keepTag`
  - Destructive action: `tagsScreen.deleteTagButton`
- Confirm filters the tag out of that recording's `tags` array and calls `updateRecording`; cancel leaves the recording unchanged.

This is a **last-occurrence confirmation**, not a generic confirmation every time a tag is removed.

### Bulk mode

- If the tri-state is **full**, toggling the tag removes it from each selected recording that currently has it.
- If the tri-state is **none** or **partial**, toggling adds the tag to every selected recording missing it.
- The operation updates each affected recording; a partial tag tap therefore normalizes the selection to full rather than simply inverting each row independently.
- The bulk path does not use the single-recording last-occurrence alert branch.

**Anchors:** single-recording add/remove and last-occurrence check **1161198–1161321**; bulk full-vs-not-full toggle and per-recording update **1161322–1161443**.

## 7. Local rebuild implications

1. Store tags as part of the recording catalogue record, preserving path-keyed update semantics unless the rebuild deliberately replaces the catalogue model.
2. Derive the tag picker vocabulary across the entire catalogue; derive bulk state only across the current selection.
3. Preserve the visible none/partial/full states. A partial bulk tap should add to the entire selection; a full tap should remove from the entire selection.
4. Keep reserved tags separate from user tags. At minimum reserve the `studyName:` prefix and the five exact names listed above.
5. Trim user input before validating. Reject empty, over-limit and reserved tag names; do not silently truncate them.
6. Preserve duplicate suppression when adding a tag to a record.
7. Consider the last-occurrence confirmation a UI behavior, not a persistence invariant: it prevents accidental loss of the final visible tag token but does not guard the bulk path.
8. Keep study/cloud/story-specific semantics outside the local baseline where they require remote functionality, while ensuring system tags already present in imported recordings are not accidentally deleted or presented as user tags.

## 8. Validation still open

- [ ] Single-recording add, toggle remove and last-occurrence confirmation/cancel.
- [ ] Bulk selected paths length 0/1/2+, all three tri-state values, and add/remove normalization.
- [ ] The same tag present on unselected recordings: verify it avoids the last-occurrence prompt.
- [ ] Reserved exact names and `studyName:` prefix (including case sensitivity).
- [ ] Whitespace-only, leading/trailing whitespace, Unicode and boundary-length strings.
- [ ] Record missing/null tags, duplicate pre-existing tags and catalogue update failure.
- [ ] Verify list ordering and that global tag vocabulary updates after add/remove.
- [ ] Verify Tags navigation from Details and bulk Recordings selection passes the expected `path`/`paths` route parameters.

**Static conclusion:** TagsScreen route inputs, global tag vocabulary, bulk tri-state, reserved-tag rules, add validation, updateRecording persistence and last-occurrence confirmation are traced. Actual rendered prompts, selection interactions and store-update failure behavior remain runtime/UI validation.
