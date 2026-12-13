# Deep Dive Session 8 — Filter Implementations Fully Recovered (2026-12-12)

**Scope.** Complete algorithm-level recovery of every Sensor Zoo filter and
the export aggregation option set, closing the gap left by
`FILTERS_ORIGINAL.md` §6 ("Zoo filter low-level math beyond what is quoted").
Method: Hermes HBC99 pseudo-source (`pseudo.js`, ~1.55 M lines) cross-validated
against the full Hermes disassembly (`original-app.hasm`). The disassembly is
authoritative where they disagree, because the pseudo-decompiler drops class
constructor bodies (`CreateBaseClass`) and mis-tracks some registers.
Anchor format `pseudo.js:NNNNNN` / `hasm #NNNNN` (Hermes function id).

## 1. Corrections to session 6 / `FILTERS_ORIGINAL.md`

1. **Numeric downsampling has four options, not three**: `['avg', 'median',
   'min', 'max']` (pseudo.js:1054730). The in-app help explicitly recommends
   median "if [average] can be skewed by outliers" (1054729). Default remains
   `avg`. [H]
2. **Non-numeric downsampling has three options**: `['mode', 'first', 'last']`
   (1054732) — `first`/`last` were undocumented; help: "First and Last are
   useful if you are interested in the first or last value in the group, even
   if they are nulls." Default remains `mode`. [H]
3. **Resampling option set**: `['0.01s', '0.1s', '1s', '10s', '1min',
   '10min']` (1054721); default `1s`. [H]
4. **Complementary filter is a multiplicative blend**, not the additive form
   sketched in session 6: the accelerometer correction is applied as a
   *rotation quaternion* whose angle is scaled by `1 − alpha` (see §4). [H]
5. **AdaptiveStepCounter threshold is the window mid-range, not mean/2**:
   `threshold = (min + max) / 2` over the ring buffer, gated by a minimum
   swing `minAmplitude`, with a warm-up of `capacity / 2` samples (see §9). [H]
6. **Mahony has a third gain `kPMag`** (separate proportional gain for the
   magnetic/yaw error) that defaults to `kP` when not configured (hasm #15226,
   byte-exact). [H]
7. Zoo › Compass default option is labelled **"Basic Bearing"** in the
   registry (`{key:'system', label:'Basic Bearing', description:'Computes
   heading from the raw magnetometer XY plane, assuming a flat device.'}`,
   pseudo.js:671118). [H]

## 2. Shared AHRS math layer (all five orientation filters)

Module pseudo.js:662165–663048; used by Complementary/Madgwick/Mahony/EKF/VQF.

| Helper | Anchor | Behaviour [H] |
|---|---|---|
| `quaternionNormalize` | 662165 | q / ‖q‖ (0-norm guarded by callers) |
| `quaternionMultiply` | 662525 | Hamilton product a⊗b |
| `quaternionRotateVector` | 662374 | v′ = q ⊗ (0,v) ⊗ q* |
| `quaternionFromGyro` | 662681 | axis–angle from ω·dt: `[cos(‖ω‖dt/2), ω̂·sin(‖ω‖dt/2)]`; skipped (identity) when ‖ω‖ < 1e-12 |
| `quaternionToEuler` | 662256 | ZYX Euler: roll = atan2(2(qwqx+qyqz), 1−2(qx²+qy²)); pitch = asin(2(qwqy−qzqx)) clamped to ±π/2 when \|sinp\| ≥ 1; yaw = atan2(2(qwqz+qxqy), 1−2(qy²+qz²)) |
| `calculateGravityAppleConvention` | 662859 | gravity in device frame = R(q*)·[0,0,g], scale **g = 9.807 m/s²** (argument, defaults 9.807) |
| `initQuaternionFromGravity` | 662889 | q aligns +z to measured gravity; **plausibility gate: \|‖g‖ − 9.8\| < 2 m/s²** else identity; degenerate horizontal < 1e-6 → gz>0 ? identity : [0,1,0,0] (180° flip); normal case: axis = (−ŷ, x̂, 0)/\|h\|, angle = acos(clamp(ẑ, −1, 1)) |
| `ahrsNaNGuard` | 662976 | on any NaN input: freeze at last-good q, gravity from that q, **userAccel = (0,0,0)**, q/euler from last-good q |

Note the gravity constant inconsistency carried through the whole app: EKF
measurement model uses **9.81** (§7), the output gravity vector uses **9.807**
(above), and standardisation elsewhere uses **9.80665**. A byte-identical
rebuild must reproduce all three. [H]

All five filters share the same update signature
`update(ax, ay, az, wx, wy, wz, dt, mx, my, mz)` (mag nullable), the same NaN
guard (any of the first 7 args NaN → `ahrsNaNGuard`), the same lazy init from
the first finite accel sample, and the same 13-field output
`{gravityX/Y/Z, userAccelX/Y/Z, qw,qx,qy,qz, roll,pitch,yaw}` with
`userAccel = a − gravity`. dt is clamped to [0.01, 1] s by the Zoo runtime
(session 3). [H]

## 3. Magnetometer plausibility gate (Madgwick, Mahony, EKF)

Mag is fused only when all three components are non-null, `isFinite`, and

```
10 μT ≤ ‖m‖ ≤ 200 μT
```

(pseudo.js:663323/663325 for Madgwick, analogous closures for Mahony/EKF;
earth field is ~25–65 μT). Outside the gate the filter degrades to 6-DoF
(gyro + accel) for that sample. [H]

## 4. Complementary filter — full recovery

Constructor (hasm #15218): `{alpha, q=[1,0,0,0], initialized=false}`.
`init(g)` → `q = initQuaternionFromGravity(g)` (663059). Update (663075):

```js
update(a, w, dt, m /*ignored*/) {
  if (any NaN(a, w, dt)) return ahrsNaNGuard(q)
  if (!initialized) init(a)
  qGyro = quaternionFromGyro(w, dt)
  q = normalize(q ⊗ qGyro)                       // gyro propagation
  am = ‖a‖
  if (am > 0) {
    ĝ = a / am                                   // measured gravity direction
    v  = quaternionRotateVector(conj(q), [0,0,1]) // predicted gravity direction
    axis = v × ĝ                                  // rotation axis, device frame
    n = ‖axis‖
    if (n > 1e-8) {
      angle = atan2(n, dot(v, ĝ))                 // tilt error angle
      k = (1 − alpha) * angle / 2                 // damped half-angle
      qc = [cos(k), axis/n · sin(k)]
      q = normalize(q ⊗ qc)                       // multiplicative correction
    }
  }
  q = normalize(q)
  gravity = calculateGravityAppleConvention(q)    // scale 9.807
  euler   = quaternionToEuler(q)
  return {...gravity, userAccel = a − gravity, ...q, ...euler}
}
```

The blend weight is `(1 − alpha)` on the *correction* (alpha = 0.997 default →
correction is 0.3 % of the measured tilt error per sample, gyro carries the
rest). No magnetometer input is used. [H]

## 5. Madgwick filter — full recovery

Constructor (hasm #15222): `{beta, betaMag, q=[1,0,0,0], initialized}`.
Update (663345):

1. **Accel objective** (only if ‖a‖ > 0), with â = a/‖a‖:
   `f = [2(q1q3−q0q2)−âx, 2(q0q1+q2q3)−ây, 2(0.5−q1²−q2²)−âz]`
   and the classic 3×4 Jacobian J (663345-663640, term-by-term verified).
2. **Mag objective** (only when the §3 gate passes **and** `betaMag > 0`):
   tilt-compensate — `w = R(q)·m̂`; project to horizontal `(w0, 0, w2)`;
   re-normalize; rotate back `b = R(q*)·(normalized horizontal)`; objective
   terms `m̂ − b` are added to the gradient **scaled by `betaMag`** (663640-663780).
   So `betaMag` is an in-objective weighting of the mag error relative to the
   accel error, while `beta` remains the overall convergence gain; `betaMag=0`
   disables mag fusion entirely. [H]
3. **Gradient step**: `∇ = Jᵀ f` (accel part + betaMag·mag part), normalized
   by ‖∇‖ with a `1e-12` guard (663640 area, 1565-1651).
4. **Integration**:
   `q̇ = 0.5·q ⊗ (0, ω)` (the 0.5 factor constant, 663345-663915),
   `q ← normalize(q + (q̇ − β·∇̂)·dt)`.
5. Output identical to §2's 13-field contract.

[Algorithm H, constants H; structure matches Madgwick 2010 §7.1 with the
mag-weighting extension being the app's own.]

## 6. Mahony filter — full recovery

Constructor (hasm #15226), byte-exact:

```js
constructor(kP, kI, kPMag) {
  this.kP  = kP;
  this.kI  = kI;
  this.kPMag = (kPMag == null) ? kP : kPMag;   // ← defaults to kP
  this.q = [1,0,0,0];
  this.initialized = false;
  this.integralError = [0,0,0];
}
```

Registry `createFilter` passes only `(kP, kI)` (671063-671080), so
**kPMag = kP in practice**. Update (663952):

1. Tilt error (device frame): `v = R(q*)·[0,0,1]`; `eAcc = â × v` (664050).
2. **Yaw-only mag error**: with `w = R(q)·m̂`, horizontal `h = (‖w_xy‖, 0, w2)`
   (not re-normalized), `b = R(q*)·h`; `eMag = (dot(m̂ × b, v)) · v` — the
   magnetic error projected onto the gravity axis, i.e. a pure heading error
   vector (664050-664150). Set to 0 when the §3 gate fails.
3. Integral: `integralError += kI·eAcc·dt` (664150-664175).
4. Corrected rates: `ω' = ω + kP·eAcc + kPMag·eMag + integralError` (664175-664215).
5. `q̇ = 0.5·q ⊗ (0, ω')`; `q ← normalize(q + q̇·dt)` (664215-664330).

[Algorithm H]

## 7. Extended Kalman Filter — full recovery

### State (hasm #15237, constructor)

```
q                    attitude quaternion [1,0,0,0]
bias[3]              gyro bias [0,0,0]
P  Float64Array(36)  6×6 covariance (attitude error 3 + gyro bias 3)
processNoise, accelNoise, magNoise      // params (0.01 / 0.3 / 1 defaults)
_F(36) _Q(36) _H(18) _R(9) _Hm(18) _Rm(9) _IKH(36) _KR(18) _dx(6)
```

`_initCovariance` (hasm #15238): P filled from a fixed diagonal (recovered
from bytecode; attitude and bias blocks non-zero). [M on exact diagonal
values, H on structure]

### Propagation (664804, update part 1)

```
ω' = ω − bias
q  = normalize(q ⊗ quaternionFromGyro(ω', dt))
F = I₆ + [ [ −[ω'×]·dt | −dt·I₃ ],
           [    0      |   I₃   ] ]        // attitude error ← bias drift
Q = diag(processNoise²·dt ×3, 1e-10·dt ×3)   // bias random walk constant 1e-10
P = F·P·Fᵀ + Q
```

F entries: F[0][1]=ωz·dt, F[0][2]=−ωy·dt, F[1][0]=−ωz·dt, F[1][2]=ωx·dt,
F[2][0]=ωy·dt, F[2][1]=−ωx·dt (pseudo.js:664900-664940, 664339-664724 matrix
helpers `mat6x6Multiply`, `mat6x6MultiplyTranspose`, `transpose3x6`,
`mat6x6Times6x3`, `mat3x6Times6x3`, `mat6x3Times3x3`, `mat3x3Inverse`).
[H]

### Accel measurement update (664950-665110)

```
v = R(q*)·[0,0,1]                    // predicted gravity unit vector
z = â − v                           // innovation (â = a/‖a‖, only if ‖a‖>0)
H = [[v]× ; 0₃ₓ₃]                   // 6×3 skew of v, zero bias rows
R = accelNoise² · adaptive:          // hasm #15240 @0x493
  dev = | ‖a‖/9.81 − 1 |             // gravity-norm deviation (motion)
  if (dev > 0.1)      R *= 1 + 10·dev²      // strong linear accel → trust less
  if (no valid mag)   R *= 1 + 0.0001·‖ω'‖² // rotation also degrades accel tilt info
```

Constants 0.1 / 0.0001 / 10 verified in bytecode (hasm:626702/626706 and the
r12=10 trace at hasm:629xxx — the pseudo-decompiler renders the 10 as 3, a
known artifact; bytecode is definitive). The **adaptive R** is the "adaptive
gains" the registry description advertises. [H]

### Mag measurement update (665120-665310)

```
w = R(q)·m̂                          // m̂ = m/‖m‖ (gate §3)
h = (‖w_xy‖, 0, w_z)                 // horizontal reference in earth frame
b = R(q*)·h                          // back in device frame
z = m̂ − b
Hm = [[b]× ; 0₃ₓ₃],  Rm = magNoise²·I₃
```

### `_kalmanUpdate(H, R, z, v?)` (665313)

```
S = H·P·Hᵀ + R                      // 3×3
if mat3x3Inverse(S) fails (guard 1e-20, hasm:626514) → skip update
K = P·Hᵀ·S⁻¹                        // 6×3
if v (accel call only): K rows {0,3} adjusted with the gravity vector v
   (tangent-space coupling, 665313 case 265-507)                    [M]
dx = K·z
q   = normalize(q ⊗ [1, dx₀/2, dx₁/2, dx₂/2])   // small-angle error injection
bias += dx[3..5]
P = (I−K·H)·P·(I−K·H)ᵀ + K·R·Kᵀ      // Joseph form (IKH, KR scratch buffers)
```

[H except the K-mask line, M; anchors 665313-655628]

## 8. VQF — structure recovery

Constructor (hasm #15244): `VQFFilter(tauAcc, tauMag, opts)` — `opts` merged
into `this.params` via `copyDataProperties`, then `tauAcc`/`tauMag` overwrite
`params.tauAcc/tauMag` when non-null; `coeffs = null; _dtSamples = 0;
_resetState()`.

`_resetState` (hasm #15245) initializes the complete state, whose field names
match the **reference VQF implementation (Laidig & Seel 2023, v1.1 JS)**
one-for-one:

```
gyrQuat, accQuat, delta, restDetected, magDistDetected,
lastAccLp, accLpState, lastAccCorrAngularRate, kMagInit,
lastMagDisAngle, lastMagCorrAngularRate, bias, biasP,
motionBiasEstRLpState, motionBiasEstBiasLpState,
restLastSquaredDeviations, restT, restLastGyrLp, restGyrLpState,
restLastAccLp, restAccLpState,
magRefNorm, magRefDip, magUndisturbedT, magRejectT,
magCandidateNorm (init 4294967295), magCandidateDip, magCandidateT,
magNormDip, magNormDipLpState
```

Pipeline: `update()` (667716) → `_updateGyr` (666266) → `_updateAcc` (666398)
→ `_updateMag` (667297); `getQuat6D`/`getQuat9D` (667657/667671). `_setup`
(665910) computes the low-pass coefficients from tauAcc/tauMag with an
`exp`-based design (17 `Math.exp` calls in 665910-667990, no Butterworth
polynomial constants), consistent with the reference `setupDLPF`. Internal
clamp/saturation constants 0.001, 0.1, 0.2, 0.5 appear in both the VQF module
and `update` (hasm:0xc7-0x1c7). Recommendation for the rebuild: vendor the
reference `vqf` JS/C library unchanged and verify outputs bit-comparably
against original recordings; a from-scratch reimplementation is high-risk.
[Structure H, exact numeric parity not yet verified → validate against
original exports]

## 9. Step counters — corrected full recovery

Registry params (671050-671066, 671102-671118) — all [H]:

| Filter | Param | Range / step | Default |
|---|---|---|---|
| Adaptive | `windowSize` (s) | 1–5 / 0.5 | **2** |
| Adaptive | `cooldown` (s) | 0.15–1 / 0.05 | **0.35** |
| Adaptive | `minAmplitude` (m/s²) | 0.2–3 / 0.1 | **2** |
| Windowed Peak | `windowSize` (s) | 1–5 / 0.5 | **2** |
| Windowed Peak | `cooldown` (s) | 0.15–1 / 0.05 | **0.3** |
| Windowed Peak | `minProminence` (m/s²) | 0.5–5 / 0.1 | **1.5** |

### AdaptiveStepCounter (668006, corrected)

Constructors from hasm #15256: `AdaptiveStepCounter(windowSize, cooldown,
minAmplitude)`; `capacity = max(50, round(windowSize × samplingRateHz))` —
the ring buffer holds `windowSize` seconds of samples (minimum 50). The
sampling rate comes from the Zoo runtime environment.

```js
update(ax, ay, az, dt) {
  mag = ‖a‖
  smoothedMag = (elapsed === 0) ? mag              // ← first sample, not 0.8·mag
                                : 0.8·smoothedMag + 0.2·mag   // EMA α = 0.2
  elapsed += dt; timeSinceLastStep += dt
  if (ringBuffer.length < capacity) ringBuffer.push(smoothedMag)
  else ringBuffer[ringIndex % capacity] = smoothedMag
  ringIndex++
  if (ringBuffer.length < capacity/2) return {steps}     // warm-up
  lo = min(ringBuffer); hi = max(ringBuffer)
  threshold = (lo + hi) / 2                              // mid-range, NOT mean/2
  if (hi − lo < minAmplitude) {                          // swing gate
    prevAboveThreshold = smoothedMag > threshold
    return {steps}
  }
  above = smoothedMag > threshold
  if (above && !prevAboveThreshold && timeSinceLastStep >= cooldown) {
    steps++; timeSinceLastStep = 0
  }
  prevAboveThreshold = above
  return {steps}
}
```

### WindowedPeakStepCounter (668201)

Constructor (hasm #15260): same signature with `minProminence`;
`capacity = max(10, round(windowSize × samplingRateHz))`; module constants
EMA α = 0.2 (668180), window cap 100. Same EMA pre-filter and ring buffer;
instead of a threshold crossing it detects the **centre-of-window local
maximum** of `smoothedMag` and requires peak-minus-trough ≥ `minProminence`
before counting, with the same cooldown gate (668222-668600). [H structure,
M on the exact neighbour comparison order]

Both replace the system Pedometer stream with a cumulative `steps` field
(output mapping `{steps: 'steps'}`).

## 10. RoutePositionFilter — full recovery

### Construction (hasm #15274 + 668966)

```
RoutePositionFilter(maxOffset, maxSpeed, route) {
  geometry   = route.line.points → [{latitude, longitude}]   // decoded route
  cumulative = [0, seg₁, seg₁+seg₂, …]                       // along-track m
  segmentLength[i] = metric length of geometry[i]→[i+1]     // via M_PER_DEG series
  markers    = [{value, distance}]  sorted by distance       // labelled points
  categorical = markers.some(m => !isNumeric(m.value))      // any non-numeric label
  distance = null                                           // current along-track
}
```

Metric conversion (668922 / 668945, standard geodetic series):

```
M_PER_DEG_LAT(φ) = 111132.92 − 559.82·cos(2φ) + 1.175·cos(4φ)
M_PER_DEG_LON(φ) = 111412.84·cos(φ) − 93.5·cos(3φ)
```

### Route input model

`parseGeoJSON` (668695) accepts FeatureCollection / Feature / bare geometry;
**LineString** coordinates extend the polyline; **Point** features with a
`properties.value` label become markers (validated by `isLabelValue`:
bigint, boolean, non-empty trimmed string, or finite number). Coordinate
validation `position()` (668580) throws the exact errors
`route: <name> has no usable coordinates` and
`route: <name> has latitude <lat>, outside -90..90, GeoJSON positions are
[longitude, latitude], check the order`. A compressed representation
`{p: bool, v: [...]}` is decoded by `decodeRoutePoints` and encoded by
`encodePolyline` (Google-polyline-style varints, 669424-669700) — this is
the route sharing/serialization format. [H]

### `#project(lat, lon, segLo, segHi)` (669365)

```js
φ   = lat·π/180
mLat = M_PER_DEG_LAT(φ); mLon = M_PER_DEG_LON(φ)   // local metric frame
best = null; bestOffset = +∞
for (i = segLo; i < segHi; i++) {
  if (segmentLength[i] === 0) continue
  p1 = geometry[i]; p2 = geometry[i+1]
  dx = (p2.lon − p1.lon)·mLon;  dy = (p2.lat − p1.lat)·mLat
  fx = (lon   − p1.lon)·mLon;  fy = (lat   − p1.lat)·mLat
  t  = clamp((fx·dx + fy·dy) / (dx² + dy²), 0, 1)   // nearest point on segment
  offset = ‖(fx − t·dx, fy − t·dy)‖
  if (offset < bestOffset) {
    distance = cumulative[i] + t·segmentLength[i]
    best = {distance, offset}
  }
}
return best                                        // null if no candidate
```

### `update(lat, lon, dt)` (668995)

```js
if (!geometry.length || lat/lon null or non-finite) return {distance:null, marker:null, offset:null}
window = maxOffset + maxSpeed · max(dt, 1)         // how far we may have advanced
lo = binsearch(cumulative, prevDistance − window)  // prevDistance null → 0
hi = binsearch(cumulative, prevDistance + window)  //             … → last segment
best = #project(lat, lon, lo, hi)
if (best == null || best.offset > maxOffset) {     // off-route
  this.distance = null                            // → next fix re-searches globally
  return {distance:null, marker:null, offset:null}
}
this.distance = best.distance
marker = interpolateLabel(best.distance)           // below
return {distance, marker, offset: best.offset}
```

### Marker interpolation (669120-669235)

Binary-search `markers` by distance around the fix. Then:

```
categorical mode (any non-numeric label):
    marker = value of the nearer marker (ties → lower marker)
numeric mode:
    needs ≥ 2 markers, else marker = null
    span = hi.distance − lo.distance
    marker = (span === 0) ? lo.value
           : lo.value + (distance − lo.distance)/span · (hi.value − lo.value)
```

The processor wrapper (671289-671390) sanitizes label strings
(`/[,\r\n]/g → ' '`) for CSV safety and clamps inter-fix dt to (0, 3600] s.
[H]

## 11. Confidence summary

| Item | Confidence |
|---|---|
| Aggregation option lists & help texts (§1) | [H] pseudo.js:1054721-1054740 |
| Shared math layer formulas (§2) | [H] |
| Mag gate [10, 200] μT (§3) | [H] bytecode closures |
| Complementary algorithm (§4) | [H] full bytecode walk |
| Madgwick algorithm + betaMag semantics (§5) | [H] |
| Mahony algorithm + kPMag=kP (§6) | [H] bytecode-exact |
| EKF structure, F/Q/H/R, adaptive R constants (§7) | [H]; Joseph form & K-mask [M] |
| VQF = reference implementation (§8) | [H] state/structure; numeric parity unvalidated |
| Step counter algorithms + all params/defaults (§9) | [H] |
| RoutePositionFilter full math (§10) | [H] |
| Remaining unknowns | VQF numeric parity, EKF initCovariance diagonal, WindowedPeak neighbour order |
