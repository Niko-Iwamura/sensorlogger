# Sensor Logger Android 1.72 — NTP synchronization and recording timestamp correction

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** Hermes v99 pseudo-source from the original 1.72 bundle.  
**Evidence class:** static source reconstruction. No live NTP server, network outage or device-clock fixture was run.

## 1. Result

NTP is a real local recording timestamp feature, not just a clock-settings label. When enabled, the Logger pipeline periodically obtains a network-time offset and applies that offset to incoming sensor event timestamps and selected wall-clock timestamps such as Camera media naming.

The default is disabled. The NTP server defaults to `time.google.com`. It requires Internet access and the UI gates enabling it behind a paid subscription; the setting is also blocked while in a study.

For the local rebuild, keep NTP correction as an optional timestamp clock provider. It does not require MQTT, cloud synchronization or a Sensor Logger account transport, although the original subscription gate is a separate product decision.

## 2. Persisted state and UI

The StateProvider selector `getNtp` returns the stored `ntp` object, or when absent/null returns:

~~~javascript
{ enabled: false, server: "time.google.com" }
~~~

Setter `setNtp` writes the supplied NTP object through the normal state patch/persistence path.

**HBC anchors:** `getNtp` **571023–571042**; `setNtp` **571007–571022**.

### NtpTime settings component

**Component:** `NtpTime`, HBC **1179319–1179675**. It is the `ntp` subsection under the Timestamps group.

Visible controls:
- A two-option selector: **Device Clock** and **Network Time Protocol**.
- A localized explanation that NTP synchronizes measurement timestamps to align devices.
- An NTP server URL editor. Its UI fallback is `time.google.com`; an empty submitted value is normalized back to that host.
- A **Fetch NTP** test row, initially showing **Not Fetched**, which performs an NTP measurement and displays the result/offset.
- Help link to the NTP protocol documentation.
- Copy stating that an Internet connection is required, NTP refreshes automatically every three hours when enabled, and the application pings eight times and uses the median offset to reduce network jitter.

**Subscription/study gates:**
- Selecting Device Clock writes `enabled: false`.
- Selecting Network Time Protocol while in a study invokes the study guard.
- Otherwise the component first requests `enabled: true`, then routes through the subscription prompt. The supplied cancellation/rollback callback writes `enabled: false`.
- The URL editor and test action use the saved NTP state. The test fetch is separate from changing the persisted enabled setting.

**HBC anchors:** screen controls and selector **1179319–1179518**; fetch-test handler **1179519–1179657**; automatic refresh/help text **1179658–1179675**.

### Getter/UI property-name inconsistency

The fallback object returned by `getNtp` uses property `server`, while the NtpTime component and recording updater read `url`. Those consumers each have their own fallback to `time.google.com`, so a clean install still selects the same host. After the URL editor writes a server, the saved object uses `url`. Preserve the observed fallback behavior rather than assuming `server` and `url` are interchangeable in every persisted state.

## 3. Native-protocol implementation in JavaScript

The shared helper is exported as `getNetworkTime` from the NTP utility module (HBC **1316854–1317211**). It uses a UDP4 socket:

1. Create a UDP4 socket with `dgram.createSocket({type:"udp4"})`.
2. Allocate a 48-byte NTP packet and set the first byte to `0x1b` (decimal 27).
3. Capture local send time (T1) using `Date.now()`.
4. Bind the socket's one-shot `error` and `message` handlers and start a 3,000 ms timeout.
5. On the listening event, send the 48-byte packet to the NTP server on UDP port **123**.
6. On response, clear the timeout and close the socket. Responses shorter than 48 bytes are rejected as invalid.
7. Parse the NTP server receive timestamp (T2) from response bytes 32–39 and transmit timestamp (T3) from bytes 40–47. Convert the NTP epoch to Unix time by subtracting 2,208,988,800 seconds and convert the fractional seconds to milliseconds.
8. Capture local receive time (T4) with `Date.now()`.

The client calculates:

[
\text{offset}_{ms}=\frac{(T2-T1)+(T3-T4)}{2}
]

[
\text{delay}_{ms}=(T4-T1)-(T3-T2)
]

It returns an object containing the estimated network time, offset and round-trip delay. A timeout rejects with `NTP request timed out`; socket errors reject; malformed short responses reject with `Invalid NTP response`.

**HBC anchors:** UDP4 socket, 48-byte packet, request byte, port 123 and 3-second timeout **1316854–1317211**; NTP epoch/fraction parsing and offset/delay computation are in the same function's message handler.

## 4. Eight-sample median

`getNetworkTimeMedian(server)` (HBC **1317212–1317503**) calls `getNetworkTime` up to **eight times**, collecting successful offsets. Individual failures are logged with the request number and do not immediately abort the remaining attempts.

- Successful offsets are sorted in descending numeric order.
- With an odd number of successful offsets, it selects the middle value.
- With an even number, it averages the two middle values.
- If every request fails, it throws `All NTP requests failed`.

The UI's “eight times” wording therefore describes the attempt count, not a guarantee of eight successful samples. The reducer takes the median of the successes that remain.

## 5. Runtime offset state and refresh cadence

The LoggerScreen closure owns a per-session NTP state object:

~~~javascript
{
  offsetNs: null,
  lastUpdated: null
}
~~~

The `updateNtpOffset(ntpConfig)` helper (HBC **1434885–1435103**) behaves as follows:

- If NTP is disabled, it returns without fetching.
- If no successful update timestamp exists, it fetches immediately.
- If a prior update exists and is less than **10,800,000 ms (3 hours)** old, it returns without a new fetch.
- Otherwise, it calls `getNetworkTimeMedian(ntpConfig.url || "time.google.com")`.
- On success, it stores `offsetNs = medianOffsetMs × 1,000,000` and updates `lastUpdated`.
- On failure, it logs `Failed to fetch NTP time:` and does not replace the previous offset. When no prior offset exists, the unset offset means the device-clock timestamp path remains in effect.

A LoggerScreen effect triggers an initial update when the enabled state is active and no prior update exists, then installs a repeating **10,800,000 ms** interval. The helper also checks the last-update age, so a delayed callback does not force an unnecessary second fetch immediately after a recent success.

**HBC anchors:** `updateNtpOffset` **1434885–1435103**; LoggerScreen's NTP `useEffect` **1447866–1447915**. The effect checks the enabled preference, immediately calls the updater when `lastUpdated` is unset, and installs/cleans up the 10,800,000 ms interval. The explicit interval literal is at **1447892–1447902**.

## 6. Timestamp correction points

### Wall-clock helper

`getNtpCorrectedTimestamp()` (HBC **1435104–1435128**) computes:

[
\text{Date.now()}+\frac{\text{offsetNs}}{1,000,000}
]

When no offset is available, it returns the ordinary `Date.now()`.

### Sensor/event timestamps

The Logger event-ingestion transform applies the current `offsetNs` to a source event's `time` for the non-`system*` event path. It leaves system-prefixed events outside this NTP adjustment branch. This means NTP affects the event timestamp used downstream by recording, rule evaluation and export; it is not merely a display-time preference.

**HBC anchor:** event normalization helper #30345 around **1438060 onward** (the exact `name.startsWith("system")` guard precedes the offset addition).

### Camera media timestamp

The Camera recording-finished path uses the sensor recorder's current file directory plus a camera timestamp. When the video callback provides `firstFrameTimestampMs`, that timestamp is used. When it is absent, the path falls back to current wall time; if an NTP offset exists, it adds `offsetNs / 1,000,000` before building the `/Camera/<timestamp>.mp4` destination.

**HBC anchor:** Camera `onRecordingFinished` callback around **1448518–1448540**.

## 7. Failure and compatibility implications

- UDP port 123 reachability and a usable NTP server are required. The UI explicitly says Internet access is required.
- The 3-second per-request timeout means one slow endpoint can consume up to three seconds for each failed attempt. The median helper can continue after individual errors but rejects if none succeed.
- A successful prior offset is retained when a refresh attempt fails; the current code does not explicitly zero the stored offset on failure.
- Offset state is in-memory within the LoggerScreen closure, not part of the persisted `state.ntp` setting. The server URL/enabled preference persists; the measured offset and `lastUpdated` are session state.
- The getter's `server` vs consumer's `url` mismatch is real in the decompiler-visible property accesses, but the explicit fallback currently masks it for a clean install.
- NTP is a feature/entitlement decision in the original UI. A local rebuild can support the clock algorithm independently, but should decide separately whether it preserves the subscription gate.

## 8. Rebuild requirements and validation

1. Keep wall-clock time, elapsed-realtime sensor clocks and NTP offset units explicit. Store the offset internally in nanoseconds only if the event bridge expects that unit; otherwise convert at a clearly defined boundary.
2. Keep the NTP preference persistent but the measured offset session-scoped unless a deliberate cross-session policy is chosen.
3. Preserve the UDP4/48-byte/port-123 request semantics if exact protocol compatibility is required; implement timeout and malformed-response handling explicitly.
4. Use only successful samples for the median, and make the all-failed path explicit.
5. Retain the last good offset on a refresh failure, or document an intentional correction.
6. Test the NTP server field migration: `server` fallback vs `url` consumer.
7. Validate device-clock vs corrected event timestamp, Camera filename, Rules time/duration conditions and checkpoint boundaries while the offset changes.
8. Test no Internet, blocked UDP/123, invalid host, malformed response, partial-success samples, all-eight-fail, and refresh after three hours.

**Static conclusion:** the NTP preference/UI, subscription and study gates, raw UDP exchange, time-offset/delay formula, eight-request median, three-hour refresh policy, session offset storage and timestamp correction consumers are traced. Runtime network accuracy and failure timing remain untested.
