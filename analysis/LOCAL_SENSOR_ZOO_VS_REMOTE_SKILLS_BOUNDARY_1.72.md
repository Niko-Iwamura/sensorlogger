# Sensor Logger Android 1.72 — local Sensor Zoo vs remote Skills/MCP boundary

**Target:** Sensor Logger Android 1.72 only  
**Branch:** `inspect-original-apks`  
**Evidence:** raw Hermes v99 HBC disassembly and reconstructed pseudo-source  
**Runtime validation:** not required for this static UI/configuration boundary; no device fixture claimed  
**Rebuild scope:** local Sensor Zoo processing is in scope; remote MCP/agent plugin setup is deferred/out of scope

## 1. Result

The APK exposes two different concepts which must not be conflated:

1. **Sensor Zoo** is the app's local, bundled sensor-fusion/filter system. The application stores its configuration and provides built-in filter/algorithm categories.
2. **Skills / MCP** is a separate integration screen which publishes an MCP endpoint and instructions to install an external agent/plugin package and skills. It is not the mechanism used to load local Sensor Zoo filters.

For the local-only Kotlin rebuild, preserve the bundled Sensor Zoo processing and its settings/sidecars. Do not implement the remote MCP server, agent marketplace, or shell/skill installation instructions as a prerequisite for local processing.

## 2. Direct HBC proof for the remote integration screen

The screen's data factory is module **3116**, HBC Function **#3123** at `0x005039c5` (598 bytes). The pseudo-source navigation window is `analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz`, around lines 1521900–1522810.

The function stores the following literals in its environment:

| Function-relative offset | Literal / value | Meaning |
|---:|---|---|
| `0x01e1` | `https://mcp.sensorlogger.app/mcp` | Remote MCP endpoint. |
| `0x01e9` | `/plugin marketplace add tszheichoi/awesome-sensor-logger` and `/plugin install sensor-logger@awesome-sensor-logger` | External agent/plugin installation commands. |
| `0x01f7` | `git clone https://github.com/tszheichoi/awesome-sensor-logger && mkdir -p ~/.agents/skills && cp -r awesome-sensor-logger/skills/* ~/.agents/skills/` | Copies the downloaded repository's skills into the agent's local skills directory. |
| `0x01ff` | Five example prompts using orientation, magnetometer, accelerometer, barometer and microphone | Examples of controlling/analysing phone sensor data through the agent integration. |

The same function creates two navigation entries titled by translation keys `skills.mcpTitle` and `skills.skillsTitle`, with route keys `mcp` and `skills` (relative offsets `0x0214–0x022c` and the following array construction).

These values are direct constants in a Skills/MCP screen module. They are not references to local filter classes, a runtime JAR/DEX loader, or a plugin-discovery registry for Sensor Zoo.

## 3. Distinct local Sensor Zoo model

The local Sensor Zoo UI is separate. Its section screen exposes four built-in categories with fixed keys:

- `orientation` → `sensorZoo_orientation`
- `stepCounter` → `sensorZoo_stepCounter`
- `compass` → `sensorZoo_compass`
- `location` → `sensorZoo_location`

The UI navigation uses those fixed category keys. The underlying filter catalogue and constructors are documented in [the Sensor Zoo catalogue report](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md), and the StepWindow-specific constructor/ring-buffer implementation is documented in [the 1.72 StepWindow report](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md).

Local processing state is configuration data. The recording path also has an optional `SensorZoo.json` sidecar, and the settings UI exposes backup behavior. Those are separate from downloading or loading agent skills.

This trace does not claim that every hypothetical user-supplied JavaScript extension mechanism has been exhaustively disproven. It establishes that the visible Skills/MCP marketplace path is external integration and that the recovered local Sensor Zoo surface is a fixed bundled category/filter system with persisted configuration.

## 4. Local rebuild decision

| Feature | Rebuild decision | Reason |
|---|---|---|
| Bundled Sensor Zoo categories and algorithms | **IN SCOPE** | Local transformations affect captured data and exports. Preserve the existing algorithm/configuration contracts. |
| User-configured filter parameters and requirements | **IN SCOPE** | Persist and apply locally; see the Sensor Zoo catalogue/configuration report. |
| `SensorZoo.json` recording sidecar and local backup | **IN SCOPE** | Part of local recording persistence. |
| `https://mcp.sensorlogger.app/mcp` service | **DEFERRED / OUT OF SCOPE** | Remote MCP service, not needed for local acquisition or processing. |
| `awesome-sensor-logger` agent/plugin marketplace commands | **DEFERRED / OUT OF SCOPE** | Installs third-party agent plugins/skills; it does not install a local sensor filter. |
| Shell command cloning skills into `~/.agents/skills` | **DEFERRED / OUT OF SCOPE** | External agent runtime setup, unrelated to the Android app's local filter registry. |

## 5. Evidence anchors

- 1.72 raw HBC: `analysis/original-apk-1.72/original-app-1.72.hasm.gz`, Function #3123 at `0x005039c5); endpoint and install instructions at relative offsets `0x01e1–0x01ff).
- 1.72 pseudo-source: module 3116, approximately lines 1521900–1522810; constants at 1522790–1522797 and navigation entries at 1522800–1522809.
- Local category list: module 3127 (SensorZooSectionsScreen), fixed category values `orientation`, `stepCounter`, `compass`, `location`; pseudo-source around lines 1534932–1535164.
- Local filter algorithms/configuration: [Sensor Zoo filter catalogue and configuration](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md).
- StepWindow algorithms: [StepWindow capacity and filter ring buffer](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md).

**Conclusion:** the remote Skills/MCP screen must not be mistaken for a local processor/plugin loader. Local Sensor Zoo remains a first-class part of the rebuild; the remote marketplace path stays deferred until the local-only parity target is complete.
