# Sensor Logger Android 1.72 — local entitlement gate decision

**Scope:** only the original Android 1.72 bundle. This is a local-feature parity audit, not a reconstruction of RevenueCat, purchases, restores, account identity or server-side entitlement enforcement.

## Decision

Do not carry RevenueCat, the subscription lifecycle or payment UI into the local-only Kotlin rewrite. Keep the recording pipeline, sensor acquisition, persistence and export engines independent of subscription state.

The 1.72 app does contain some local UI limits and upgrade prompts. They are documented below so they are not mistaken for requirements of the recording/saving architecture. Reproduce a particular limit only if exact UI-behaviour parity is explicitly required; do not make a local capture operation depend on a fake paid-tier model.

## Confirmed local gate or limit logic

| Area | 1.72 source evidence | Static conclusion | Rebuild relevance |
|---|---|---|---|
| Recording button helper | `allowToRecord`, inside the `CounterButton` module, pseudo-source 1,453,239–1,453,282 | Reads `subscription`, recording count and active Study type. If `subscription == null` and the active Study tier is neither `pro` nor `ultimate` (defaults to `free` when no Study exists), returns false once `recordings.length >= 10`; otherwise returns true. | This is the one direct recording-count condition found. It is conditional on a **null** subscription value, not simply on the generic `isPaidSubscriber` predicate being false. No universal “free users get 10 recordings” claim is safe until the no-entitlement state is normalized. |
| Annotation presets | `getAnnotationPresets` default at 572,990–573,008; add path at 1,182,352–1,182,429 | Default preset list contains two names. The add path reads `freeTierLimits.annotationPresets`; on a null subscription at/over that limit it opens an upgrade prompt rather than adding. A separate upper guard is 100. | A real local UI cap, with its configured free limit supplied through shared state. Exact configured number is not recovered here. |
| Rule Engine | `RulesEditorScreen`, 1,526,781–1,526,850 | On the add/update path, a null subscription plus rule count beyond `freeTierLimits.rules` triggers the subscriber prompt and truncates the saved list to that limit. | A real local state cap. The numeric value is provided by shared state and is not inferred here. |
| Bluetooth sensor selection | `setSensorEnabled`, 1,450,969–1,451,245 | Counts currently enabled Bluetooth sensors. When enabling another after more than four are already enabled, it opens “Maximum Bluetooth Sensors Reached”; its callback disables the attempted sensor. The all-Bluetooth-sensors option also prompts and its callback disables that selection. | A local UI selection limit (five enabled Bluetooth sensors before the extra-sensor prompt) and an all-sensors upgrade prompt. This does not imply a limit in the native Bluetooth acquisition engine itself. |

## Subscription prompts attached to other controls

The 1.72 bundle also calls `subscriptionNag` from these local settings/control paths:

- Microphone quality; camera flash, image quality, mode, frame rate and depth capture.
- Bluetooth RSSI threshold.
- Checkpoint interval and mode.
- Audio start/stop and interval tones.
- Human-readable timestamps and workflow mode.
- Start Recording on Boot.
- Meshtastic enablement.
- Custom export filenames and advanced export formats.

These are confirmed **prompt call sites** in the UI. The presence of `subscriptionNag` or a `pro`/`proOnly` prop does not, by itself, prove that the underlying setter, native recorder, writer or exporter rejects the operation. The audit therefore does not describe these as backend or engine-level enforcement. Custom filename and advanced-format paths specifically call the prompt helper from their selection handlers.

## Study and account features — not core local capture

The same bundle has Pro/Ultimate prompts for Study storage-region selection, Study logos, Study identifiers and custom reminders. The Study storage screen states that the selected region is where Study data is stored. These are not requirements for local recording-folder selection or the local persistence pipeline. Study participant/Bluetooth sharing and MQTT/cloud settings are outside this local-only audit.

## Predicate semantics and important uncertainty

- `getSubscription(state)` reads the shared `subscription` value.
- `isPaidSubscriber(state)` is true only when the value is non-null and not exactly `free`.
- The shared `subscriptionNag` helper has a generic subscriber mode and a stricter Ultimate-only mode.
- Several local caps above compare the shared value to **null**, rather than calling `isPaidSubscriber`. A literal `free` value is therefore not interchangeable with null in these branches.
- The fresh/no-entitlement normalization (missing, undefined, null or literal `free`) is deliberately left unresolved. That would require broader startup/RevenueCat state reconstruction, which is not needed to implement local recording and saving.
- `runRecordingStart` also contains the `logger.maxRecordingsReached` and `logger.maxRecordingsMessage` resources; the count behaviour is represented by the separate `allowToRecord` helper above. The exact UI wiring/runtime result should not be inferred beyond the static function path.
- All line positions cited here are reconstructed Hermes pseudo-source positions, not raw HBC byte offsets. No runtime purchase/device test or server-side check is claimed.

## Work deliberately closed / not queued

Do not spend further static-analysis time on RevenueCat customer-info refresh ordering, subscription setter census, purchase success/cancel/failure, restore paths, expiration/revocation, purchase UI or paid-tier runtime fixtures. Those belong to billing-product parity, not the current local-only rewrite.

The focused source locator is [LOCAL_FEATURE_ENTITLEMENT_GATE_AUDIT_1.72.md](LOCAL_FEATURE_ENTITLEMENT_GATE_AUDIT_1.72.md); the expanded source windows and exact helper-reference census are in [SUBSCRIPTION_ENTITLEMENT_TRACE_1.72.md](SUBSCRIPTION_ENTITLEMENT_TRACE_1.72.md).


## Explicit rebuild policy clarified by the project owner

**Do not implement app-imposed restrictions, regardless of how the original 1.72 UI presents them.** This includes subscription/Pro/Ultimate gates, feature paywalls, recording-count caps, per-feature quotas, maximum enabled-sensor counts, rule/preset-count limits, export-format restrictions, premium-setting restrictions, and account/Study plan restrictions.

The only constraints that should remain are those imposed by the real operating environment:
- Android/OS permissions, privacy/security rules, background-service and lifecycle requirements.
- Actual hardware and API capability/availability, supported sensor/source combinations, camera/microphone constraints and device limits.
- Genuine storage/filesystem constraints such as free space, file handles, unavailable destinations and I/O failures.
- Shell/process/platform constraints when the implementation is run in a shell or system service.

Consequences for the local rewrite:
- Make every supported local export format available without paid-tier checks.
- Do not cap recording count, active Bluetooth sensor selection, annotation presets or local rules merely to imitate product packaging.
- Do not add a synthetic entitlement state or paid/free policy layer.
- Keep input validation needed for correctness and data integrity, but do not reproduce arbitrary product quotas or premium gates.
- Preserve hardware/OS capability checks and surface their real errors clearly.

The 1.72 evidence above remains useful to understand original UI behavior, but these business restrictions are **documented only, intentionally not implemented**. This policy supersedes earlier wording that suggested reproducing an individual limit for exact UI parity.
