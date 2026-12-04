# Changelog

## [Unreleased]

## [2.2.13] - 2026-12-04

### Changed

- Updated the bundled screen mirroring tool, scrcpy, from 3.2 to 4.0 on macOS and Windows. This includes an upstream fix for color conversion in the mirroring window.

## [2.2.12] - 2026-11-13

### Fixed

- Refresh force-install package suggestions from the selected Android device when switching devices.
- Keep the APK's detected package as the default uninstall target until a package name is entered or selected.

## [2.2.11] - 2026-09-15

### Added

- Added a persistent Operation Log workspace for troubleshooting ADB and device operations.
- Added searchable operation details, bounded local JSONL history, export, and clear actions.

### Changed

- Added sanitized operation records for ADB commands, discovery, pairing, connection, Logcat, recording, and network capture, including status, duration, bounded output, and errors.
- Added automatic masking for pairing codes, typed input, clipboard content, and common credential fields.

## [2.2.10] - 2026-09-14

### Changed

- Expanded App Network Inspector support for common OkHttp logger tag forms.
- Preserved complete large JSON request and response bodies when logger chunk boundaries and byte counts prove safe reconstruction.

### Fixed

- Fixed compatible app requests being omitted when they used the fully qualified OkHttp logger tag.
- Fixed valid large JSON bodies being hidden after logcat chunking inserted a separator.

## [2.2.9] - 2026-09-14

### Changed

- Kept Device Console and Agent Tasks fixed at the top of the sidebar while the remaining tools scroll independently, including in the compact icon rail.

### Fixed

- Fixed navigation highlights that could retain the previous selection after switching workspaces.

## [2.2.8] - 2026-09-11

### Added

- Added Network Inspector for selecting an app, following its live OkHttp requests, inspecting parameters and responses, and exporting the retained capture as JSON.
- Added visible request completeness states, credential masking, bounded capture retention, and independent request matching across concurrent threads.

### Changed

- App selection in Network Inspector consistently displays package names.
- Stopping capture or losing the device connection preserves collected requests and their original device for inspection and export; a successful new capture replaces them.

## [2.2.7] - 2026-08-24

### Added

- Added a selected-device file manager for browsing ADB-accessible paths, including hidden entries, bounded pagination, breadcrumbs, quick locations, direct device-path navigation, and explicit access states.
- Added guarded host-to-device push and device-to-host export for files and folders, with per-item progress, cancellation, conflict review, and whole-item replacement confirmation.
- Added device-clock Logcat history ranges across the main, system, and crash buffers, including all-buffer package-log capture with UID-scoped history and collection metadata.

### Changed

- Changed the file manager to keep the current path in the device-directory subtitle and keep quick locations plus direct path input visible without a collapsible section.
- Changed device-to-host export to use an explicit host directory; removed the unreliable device-to-Finder/Explorer clipboard action.
- Changed package-log collection to keep path and Logcat-range confirmation in the collection flow instead of silently starting from an inferred path.

### Fixed

- Fixed the file manager layout so the directory workspace remains usable in compact windows and distinguishes permission, empty, loading, and transport states.
- Fixed Logcat filtering so an empty filter explicitly requests Verbose entries instead of inheriting a host filter that can hide device diagnostics.

## [2.2.6] - 2026-08-13

### Changed

- Changed ADB restart recovery to verify the responding daemon identity and protocol health before continuing wireless reconnect attempts.
- Changed wireless recovery to retry the current manual endpoint, preserve endpoint errors, and require a real online ADB transport instead of treating mDNS visibility as success.
- Added macOS Local Network privacy guidance, stable Bonjour declarations, and localized permission text for wireless ADB discovery and connection.

### Fixed

- Fixed app-launched ADB connections that could report success after only opening port 5037 or discovering an mDNS service.
- Fixed startup repair so failed reconnects are not recorded as completed repairs.

## [2.2.5] - 2026-07-29

### Changed

- Changed Device Console tool groups to use one action per row with equal-height three-column cards, leaving the final slot empty when a group has fewer actions.
- Removed the redundant Device Console Status section while keeping on-demand Diagnostics available.
- Separated wireless pairing recovery into a pairing-preserving ADB daemon restart/retry action and an explicitly disclosed pairing-cache refresh action.

### Fixed

- Fixed failed manual wireless pairing recovery so it restarts the local ADB daemon, retries the exact submitted IP, port, and pairing code, and reports the actual retry result without silently clearing host pairing records.

## [2.2.4] - 2026-07-29

### Changed

- Changed the Display Color raw Color Temperature Value card to read-only display, leaving Color Temperature Coordinates as the only edit and apply path while preserving the derived firmware value.

## [2.2.3] - 2026-07-28

### Added

- Added precise X/Y editing to the Display Color coordinate control while keeping values constrained to the device Settings color wheel.

### Changed

- Combined the Display Color wheel and precise X/Y fields into one shared Color Temperature Coordinates card with one set of current, target, readback, status, and apply controls.
- Started a new signed updater chain after rotating the lost updater private key; builds signed with the previous key require a manually distributed installer before normal automatic updates resume.

### Fixed

- Fixed Display Color cards so long parameter names, firmware values, sliders, and apply actions remain visible in compact desktop windows.
- Fixed Settings section navigation so the active item follows the section that is fully visible instead of switching while the previous section still dominates the viewport.

## [2.2.2] - 2026-07-20

### Changed

- Changed the APK installation page so the full page can scroll while the installation queue stays usable, keeping progress and action controls visible in compact windows.
- Changed performance sampling and Agent diagnostics to report memory metrics from trustworthy device data instead of synthetic or misleading values.
- Changed packaged ADB resolution to prefer the bundled runtime for consistent behavior across host machines, with system and SDK fallbacks for development or incomplete bundles.

### Fixed

- Fixed the APK installation layout by removing the duplicated target-device panel and preventing the install action bar from covering installation progress or queue rows.

## [2.2.1] - 2026-07-20

### Fixed

- Fixed failed wireless pairing from restarting the shared ADB server and dropping unrelated online devices.
- Fixed manual mDNS scans from refreshing the device list after a scan failure, preventing transient scan results from clearing online devices.

## [2.2.0] - 2026-07-16

### Added

- Added a fully automatic Scout workflow for Feature Walkthrough and Bug Repro that launches the selected app, recovers from blocked foreground states such as the screensaver, uses UI evidence to drive actions, and closes with a report when the task is complete.
- Added walkthrough context in the conversation, including the task goal, selected package, reference link, and project directory, with clear empty states for optional inputs.
- Added local Agent CLI model and effort controls for Codex CLI and Claude Code, plus bounded attachment, reference, and UI-automation support.
- Added delete and export actions for Scout conversation history and stable record layouts for completed tasks.

### Changed

- Changed Scout automation to keep routine navigation, gestures, Back actions, and confirmations automatic while making protected operations explicit in the task interaction instead of requiring the user to infer what is blocked.
- Changed Scout verification to prioritize functional availability and UI/implementation differences over device resource snapshots, while retaining compact evidence for diagnosis.
- Changed the Agent APK accessibility and UI-action path to refresh snapshots, verify enabled clickable nodes, and fall back to safe ADB input when an accessibility target is stale or unavailable.
- Changed APK installation, package management, device pairing, and related desktop surfaces to use more resilient layouts and clearer state handling.

### Fixed

- Fixed Agent CLI task runs that could stall while waiting for a piped process result.
- Fixed Scout runs that could report completion without a verified action or visible page change.
- Fixed UI action failures caused by stale snapshots, non-clickable container nodes, screensaver foreground state, and clipped or over-expanded task content.

## [2.1.5] - 2026-07-09

### Changed

- Changed ADB Workbench into a clearer command execution flow: the page now relies on the global current-device bar, keeps command preview next to editing controls, and separates command output from recent history with tabs.
- Changed ADB Workbench so large command libraries scroll inside the picker area instead of pushing command output too far down the page.

### Fixed

- Fixed the Settings update reminder dot so it sits inside the navigation pill at the right-center instead of floating outside the hover boundary.

## [2.1.4] - 2026-07-08

### Fixed

- Fixed wireless ADB discovery so duplicate mDNS connect records for the same physical device collapse to one row, preferring the currently connected endpoint before recent or same-IP ports.

## [2.1.3] - 2026-07-08

### Added

- Added automation-friendly tab deep links such as `#agent` and `VITE_ADB_MANAGER_INITIAL_TAB=agent` for repeatable Agent Tasks UI smoke checks.
- Added Google `design.md` lint coverage for the project design system.

### Changed

- Changed Scout task choices from numbered cards into icon-led accessible tabs, with keyboard navigation and clearer Chat, Feature Walkthrough, and Bug Repro separation.
- Changed Scout history so recent chats appear only in Chat, while Feature Walkthrough and Bug Repro show task-specific record lists with fully expanded record contents and no nested artifact scrolling.
- Changed Scout Feature Walkthrough and Bug Repro footers into a compact primary action area with the goal input, shorter Start labels, an Auto-execute checkbox beside Start, responsive wrapping to avoid clipped buttons, and separate Capture and Wrap up sections while a task is active.
- Changed Scout Auto-execute so low- and medium-risk Agent workbench command requests can run automatically during an active task, while high-risk commands still require explicit approval.
- Changed Scout task start to probe the selected Agent CLI before creating a task; missing local CLI commands now open the runtime health panel instead of producing a failed evidence record.

### Fixed

- Fixed Scout record card safe spacing so titles, text, paths, attachments, and preview placeholders no longer sit too close to rounded borders.
- Fixed Scout task layouts so idle and running status sit beside the record title instead of occupying separate duplicate summary blocks.
- Fixed Scout and image-cast previews so image thumbnails open a larger preview, and trimmed duplicate mode/type badges from Scout record rows.
- Fixed Scout screenshot previews so they render as compact thumbnails instead of stretching task records vertically.
- Fixed Scout task start behavior so Start creates the evidence record and immediately starts the Agent walkthrough or repro run instead of requiring a second hidden Agent-start action.
- Fixed first-time wireless ADB services so unpaired devices show pairing fields instead of a direct connect action, while paired services can still reconnect directly.

## [2.1.2] - 2026-07-03

### Changed

- Changed the app shell, navigation rail, device panel, status bar, Settings, Logcat, and supporting layout styles to the Cirrus design system with calmer spacing, softer surface treatment, and size constraints for the desktop window.

### Fixed

- Fixed the left navigation footer and bottom status area so compact-height windows keep controls inside the rounded shell instead of clipping past the lower-left boundary.
- Fixed command and utility card text wrapping so long labels and descriptions can wrap within their containers without overlapping adjacent controls.

## [2.1.1] - 2026-07-03

### Fixed

- Fixed the default-window Device Console tool buttons so they shrink within each tool group instead of overlapping adjacent buttons or cards.

## [2.1.0] - 2026-07-03

### Changed

- Changed Display Color temperature and color-wheel readouts to show user-friendly `#RRGGBB` color plus `x,y` coordinates while keeping the signed Settings integer available as a secondary firmware raw value.
- Changed the ADB Manager color-wheel field to display the same `#RRGGBB · x,y` format that operators see in the current, target, and readback chips.

## [2.0.3] - 2026-07-03

### Added

- Added a Display Color tool for userdebug display tuning, including direct controls for Color Enhance, Bright, Contrast, Saturation, AW color temperature, and SRGB color coordinates, with current/readback values and exportable firmware handoff data.
- Added visual color-coordinate picking for the color ring workflow so testers can adjust the target color from ADB Manager instead of typing raw coordinate values.
- Added Android helper support for display-output commands used by the Display Color tool.

### Changed

- Changed the device console, Scout task cards, Logcat, and tool navigation layouts to remove explanatory subtitles, keep buttons stable while refreshing, and avoid clipped labels in compact panes.
- Changed the display-color workflow so advanced candidate/debug sections are hidden from the default tester view while the primary device controls stay visible.

### Fixed

- Blocked local scrcpy mirroring while the selected device's ADB shell is rooted, preventing the GC7N userdebug reboot path seen after `adb root`.
- Fixed Display Color refresh and apply affordances so the main action buttons keep a stable position while values are loading.

## [2.0.2] - 2026-07-02

### Added

- Added shared tool metadata so the tool rail, feature headers, Copilot drawer, and contextual Agent surfaces use one icon and label contract.

### Changed

- Changed the app shell and feature surfaces to the Marque design system, with denser page spacing, updated navigation treatment, refreshed command output styling, and unified tool headers.
- Changed Android Device Copilot chat mode to keep prompt suggestions focused on new conversations, keep active QA Scribe context visible, and improve the conversation composer layout.
- Changed Agent runtime health messaging so missing local CLI commands are reported with a direct installation/path hint instead of a generic probe failure.

### Fixed

- Fixed several compact layout edges across setup, pairing, package list, image cast, performance, settings, status bar, and device target surfaces so labels and controls stay readable in the refreshed shell.

## [2.0.1] - 2026-07-01

### Added

- Added QA Scribe modes for normal chat, feature walkthrough, and bug reproduction, with Agent-guided start/stop controls, scribe intensity, evidence timelines, and final report generation.
- Added evidence package export so QA reports and referenced assets such as screenshots are bundled together in a zip archive.
- Added provider configuration in Settings for local CLI profiles and model API providers, plus an explicit Copilot health check action from the provider selector.

### Changed

- Changed Copilot evidence sessions to collect compact device context, Agent APK status, performance samples, notes, screenshots, recordings, Remote actions, and Logcat summaries for Agent prompts.
- Changed the workspace UI to use the Cirrus design system stylesheet, with compact radii, tighter spacing, restrained shadows, corrected navigation icons, and system-aligned Settings, Logcat, projection, install, and wireless recovery layouts.
- Changed walkthrough and bug reproduction flows so they live at the same level as chat instead of taking over the whole Copilot surface.

### Fixed

- Fixed the install queue layout so multiple APK rows remain scrollable and their install buttons stay reachable.
- Fixed QA Scribe evidence previews and record panes so recent records stretch with the window and preserve recorded notes and screenshot paths.

## [2.0.0] - 2026-06-30

### Added

- Added the experimental Android Device Copilot tab with session history, prompt messages, skill-run evidence messages, and selected-device targeting.
- Added embedded Android-agent skill catalog entries for Device Report, Performance Triage, Black Screen Triage, Calendar Sync Triage, install failures, wireless ADB, input/touch, package state, network, crash/ANR, and storage pressure triage.
- Added Agent CLI settings with Codex CLI and Claude Code presets, editable custom CLI fields, global default selection, and per-device overrides.
- Added contract coverage for the Copilot tab, embedded skill docs, Agent CLI settings, bundled Agent APK workflow, and Agent CLI evidence analysis.
- Added Agent Lab attachment support so conversation messages can include bounded file metadata and text previews.
- Added randomized Android Device Copilot prompt suggestions above the composer, with one-click auto-send for practical device diagnosis scenarios.

### Changed

- Changed the app version to 2.0.0 for the Agent Copilot release line.
- Updated the functional model to include Copilot sessions, Agent CLI state, skill persistence, and ordinary-APK capability boundaries.
- Changed Performance sampling bounded metrics to show their upper limit and current utilization percentage where a max/total value is available.
- Changed Performance sampling percentage metrics to remain plain percentages instead of showing a synthetic `100%` limit.
- Changed Performance Agent enablement to detect stale bundled APK installs and update with `adb install -r`, preserving Agent app data when Android allows same-signature upgrades.
- Changed Android Device Copilot to choose skills automatically from the prompt and attachments instead of requiring manual skill selection.
- Changed Android Device Copilot prompts to automatically start evidence collection on send, with inline progress and final conversation results.
- Changed Android Device Copilot final replies to run the configured Agent CLI for evidence-grounded analysis, with a stdout/stderr fallback analyzer instead of step-completion checklists.
- Fixed Android Device Copilot diagnostic document links so repo-relative paths open through the desktop app.
- Moved current-device Agent CLI overrides from Settings into the Agent Lab CLI panel, while Settings keeps only global/default CLI fields.
- Simplified the Agent Lab current-device CLI control into one inline row without the extra panel title or global settings button.
- Added paste handling and a folder picker for the custom Agent CLI working directory.

## [1.1.33] - 2026-06-30

### Changed

- Changed Performance sampling overview metrics to a two-column desktop layout so app, rendering, live device, and device detail cards stay readable on wide screens.
- Changed the Performance GPU diagnostics card to stay collapsed by default, with raw probe output hidden behind a second disclosure.

### Tests

- Added Performance sampling UI guard tests for the two-column overview layout and collapsed GPU diagnostics behavior.

## [1.1.32] - 2026-06-30

### Added

- Added a GPU diagnostics card to Performance sampling so testers can see whether GPU usage counters, frequency counters, GPU memory, and frame stats are available, permission-limited, or missing.

### Changed

- Changed Performance sampling to use a persistent hidden ADB shell stream for live metrics, with the UI polling cached samples instead of repeatedly spawning host ADB processes.
- Changed Performance GPU diagnostics to use a two-row layout with wrapping text so source and permission details remain visible.

### Fixed

- Fixed Performance sampling slow probes so battery, thermal, storage, display, rendering, CPU frequency, and GPU memory cache refreshes do not block fast live CPU, process, memory, network, and GPU-counter frames.

## [1.1.31] - 2026-06-30

### Changed

- Changed Performance sampling copy from game-specific wording to app-target wording across Chinese and English UI.
- Changed Performance metric cards to keep last-known valid values for slow or permission-limited metrics, while preserving raw per-sample values in Timeline and exports.

### Fixed

- Fixed Performance sampling cards briefly clearing slow metrics such as PSS, battery, storage, frame stats, and GPU memory between fast samples.
- Added GPU permission diagnostics and a `dumpsys gpu` memory fallback for devices that expose GPU nodes but deny sysfs counter reads.
- Increased the Performance sampling frontend watchdog headroom for slow wireless ADB probes.

## [1.1.30] - 2026-06-26

### Added

- Added a Performance sampling tab for game/device testing, with foreground package tracking, optional fixed target package, fast/slow ADB-only metrics, frame-stat probing, warnings, and JSON/CSV export.

### Changed

- Added live trend charts to Performance sampling and renamed the target-package lock language to fixed-target app wording.

### Fixed

- Made Performance sampling visibly auto-refresh by starting with a fast sample, scheduling the next poll after each completed sample, and showing sampling/last-sample/next-refresh status.
- Made Performance foreground-app detection more robust on Cozyla devices by reading both window focus and resumed-activity sources, and cleared stale paused status when sampling restarts.
- Made Performance sampling tolerate slow foreground detection, show first-sample loading values, and stop with a visible timeout instead of staying blank.
- Increased the Install APK queue height so force-install package-name inputs remain visible for multiple queued APKs.

## [1.1.29] - 2026-06-25

### Fixed

- Routed all app-launched child processes through a shared Windows hidden-window command helper so ADB repairs, device discovery, remote streaming, scrcpy, logcat, recording, and OS open/reveal helpers do not flash console windows.

## [1.1.28] - 2026-06-22

### Changed

- Changed wireless pairing `protocol fault` recovery to restart ADB while preserving this computer's wireless debugging identity instead of escalating directly to host identity reset.
- Changed successful wireless pairing to discover the device's current wireless debugging connect port, connect to it automatically when available, and remember the refreshed endpoint for future reconnects.

### Fixed

- Added a macOS mDNS fallback for devices that appear in system Bonjour discovery even when `adb mdns services` returns no wireless debugging entries.
- Improved wireless pairing and reconnect diagnostics so stale pairing ports and current connect ports are surfaced more clearly.

## [1.1.27] - 2026-06-18

### Added

- Added an explicit target-device guard across device actions, including Workbench execution, APK install, screenshots, recordings, scrcpy actions, image casting, clipboard input, Logcat refresh, and package export.
- Added Remote Control safety summaries for service state, network exposure, online roles, control ownership, stream settings, and trusted-device expiry.

### Changed

- Changed wireless recovery into a staged ladder from network and mDNS checks through recent endpoint probing, safe pairing repair, and confirmed host identity reset.
- Changed device action results and exports to include target-device identity, and updated Chinese and English copy to clarify that ADB Manager does not fall back to ADB's default device.

### Fixed

- Updated the Vite development dependency to a patched version before release packaging.

## [1.1.25] - 2026-06-11

### Fixed

- Hid Windows console windows for app-launched ADB commands, including logcat and screen recording child processes.

## [1.1.24] - 2026-05-29

### Changed

- Grouped Remote Control app drawer entries by the namespace after `com.` in the package name, with `com.elclcd.*` grouped under Cozyla.

### Fixed

- Fixed app drawer icon extraction for APKs that use adaptive icon XML, obfuscated resource paths, large string pools, or manifest attributes that require binary XML resource-map parsing.

## [1.1.23] - 2026-05-29

### Added

- Added a Remote Control app drawer that lists launchable apps for the selected device and starts apps directly through ADB.
- Added APK icon and label parsing for drawer apps, including a local icon cache for fast repeat loading.

### Changed

- Changed drawer app loading to show the app list first, then load icons progressively in the background.
- Changed app icon refresh to reuse cached icons immediately, revalidate stale entries after 24 hours, and rebuild entries when APK paths change or caches age out.
- Removed recent-app launch reordering so the drawer keeps a stable app-name order.

## [1.1.22] - 2026-05-28

### Added

- Added a standalone wireless pairing repair command that refreshes ADB wireless pairing state without resetting this computer's ADB host identity.
- Added CI test coverage before release packaging, including frontend logic tests, Rust formatting, and Rust tests.
- Added functional model documentation for product behavior, command mapping, release operations, and known risks.

### Changed

- Changed explicit ADB restart repair to back up and remove only `adb_known_hosts.pb` before restarting ADB, while preserving `adbkey` and `adbkey.pub`.
- Changed image preview loading to use a Rust validation command and data URL instead of broad home-directory asset protocol access.
- Simplified selected-device refresh tracking so device selection changes do not rebuild the device refresh callback.

### Fixed

- Fixed Windows clipboard APK path reading so non-macOS builds no longer try to run macOS `pbpaste`.
- Fixed screen recording state locking so a poisoned mutex returns a localized error instead of panicking.
- Removed broad `$HOME/**` asset protocol scope from the Tauri security config.

## [1.1.21] - 2026-05-27

### Changed

- Removed the continuous device-list polling that could keep refreshing the device console status and diagnostics.
- Limited device diagnostics refreshes to selected online serial changes instead of every device-list object refresh.

## [1.1.20] - 2026-05-27

### Changed

- Changed manual wireless connect, recent reconnect, and mDNS one-click connect to avoid implicit ADB server restarts during normal connection attempts.
- Kept ADB server restart limited to explicit repair actions such as "Restart ADB and rescan".

### Fixed

- Fixed startup ADB repair after app updates dropping an already-online wireless device offline a few seconds after launch.
- Normalized macOS ADB command environment so GUI-launched ADB Manager starts the ADB server with Homebrew and standard shell paths available.

## [1.1.19] - 2026-05-27

### Changed

- Prefer a host-installed ADB on macOS, including Homebrew and Android SDK locations, before falling back to the bundled ADB binary.

### Fixed

- Fixed in-app ADB restart starting a bundled ADB server that could keep wireless `adb connect` stuck on `No route to host` even when the same endpoint was reachable from the command line.
- Wait for the restarted ADB server port to actually come back before reporting restart success.

## [1.1.18] - 2026-05-27

### Fixed

- Replaced raw updater transport failures such as `error sending request for url` with a clear network/proxy message when GitHub cannot be reached.
- Kept malformed release-feed errors quiet while still surfacing real updater network failures with actionable copy.

## [1.1.17] - 2026-05-27

### Changed

- Changed recent wireless recovery so the first reconnect attempt keeps ADB restart and connect in a single backend operation before any mDNS scan or background refresh can intervene.
- Simplified recent wireless device actions to prefer "Restart ADB and reconnect" over a plain reconnect that is unreliable when the ADB server is already stale.

### Fixed

- Retried stale wireless transport failures one more time after a non-destructive ADB server restart, covering the case where the first in-app restart still leaves `adb connect` returning `No route to host`.

## [1.1.16] - 2026-05-27

### Fixed

- Retried recent wireless reconnects automatically after ADB reports retryable transport errors such as `No route to host`, instead of requiring a separate "Restart ADB and reconnect" click.
- Restarted the ADB server, rather than only starting it, when mDNS auto-connect hits a stale transport error on an already-running ADB server.

## [1.1.15] - 2026-05-27

### Fixed

- Serialized ADB device refresh, mDNS discovery, pairing, connection, and restart commands so startup repair after an update cannot race with background device polling.
- Fixed update-after-restart recovery leaving only an attempted startup repair state when the bundled ADB server start path failed during concurrent polling.

## [1.1.14] - 2026-05-27

### Added

- Added startup ADB server repair after app updates and later launches, with recent wireless endpoint reconnect and cooldown protection.

### Changed

- Changed ADB restart recovery back to a non-destructive server restart that preserves wireless pairing cache and local ADB identity.
- Updated wireless recovery copy to say "Restart ADB" instead of implying pairing cache cleanup.

### Fixed

- Retried wireless pairing automatically after protocol-fault and PairingClient transport errors by restarting the ADB server once.
- Hardened ADB server restart to wait for port 5037 to close and force-stop stuck ADB server processes when needed.

## [1.1.13] - 2026-05-26

### Added

- Added a separate local ADB identity reset action for wireless pairing failures that still persist after repair.

### Changed

- Changed ADB restart recovery to repair wireless pairing state first by clearing saved wireless pairing hosts while preserving the local ADB host key.
- Updated wireless reconnect recovery copy so the destructive identity reset is only presented after repair and reconnect attempts still fail.

## [1.1.12] - 2026-05-26

### Added

- Added a one-click parser in custom Workbench commands that rewrites multi-line `adb shell` batches for the currently selected device.

### Changed

- Kept Workbench risk detection active for rewritten quoted shell batches, including destructive `pm clear` commands and settings writes.

## [1.1.11] - 2026-05-26

### Changed

- Made the device list refresh every few seconds and refresh immediately when the app regains focus, so externally connected ADB devices appear quickly.
- Updated recent wireless reconnects to learn the current online ADB port from connected devices and prefer the latest port for the same IP address.

### Fixed

- Added an mDNS auto-connect fallback to single endpoint reconnects when Android changes the wireless debugging port.

## [1.1.10] - 2026-05-25

### Fixed

- Made ADB restart repair reconnect recent wireless endpoints automatically, including current mDNS ports when the Android wireless debugging port changes.
- Hardened manual wireless ADB connection retry by fully restarting the ADB server before retrying a failed connect attempt.
- Kept the selected device stable when the same physical device appears through both IP and mDNS ADB transports.

## [1.1.9] - 2026-05-25

### Fixed

- Treated invalid remote updater metadata as no available update so manual checks show the latest-version state instead of a raw release JSON error.

## [1.1.8] - 2026-05-25

### Added

- Added signed and notarized macOS PKG installers to the release workflow.

## [1.1.7] - 2026-05-22

### Added

- Added recent wireless ADB endpoint probing and reconnect fallback when LAN scanning finds no devices.

## [1.1.6] - 2026-05-22

### Added

- Added a first-pass Device Console with selected-device overview and shortcut navigation.
- Added editable device notes and live device status summaries to the Device Console.
- Added full tab labels in the left tool rail.
- Added device signing, verified boot, and build diagnostics to the Device Console.
- Added Device Console icons for status, diagnostics, and inferred device form factor.
- Added icons to the main functional area headers and Device Console section headers.

### Changed

- Merged Device Console status and diagnostics into collapsible sections inside the main device information card.
- Simplified the workspace header to show only the current device.

### Fixed

- Made long Device Console values reveal their full content faster on hover.
- Aligned functional area title spacing across workspace tabs.
- Kept visited tool tabs mounted so selected files and form inputs survive tab switches until the app closes.
- Raised the update prompt above Settings when opening update details from Settings.
- Preserved full local paths when pasting file or folder values into path-capable Workbench controls.

## [1.1.5] - 2026-05-22

### Changed

- Simplified the Settings update controls by removing explanatory subtitles and shortening the English manual update button label.

## [1.1.4] - 2026-05-21

### Added

- Added plain bilingual release note files as the source for in-app updater notes.
- Added release note extraction tests for updater metadata generation.
- Added app-language selection for updater notes in the update prompt.
- Added a GitHub repository icon at the bottom of the side tool rail.

### Changed

- Updater metadata now embeds `release-notes/vX.Y.Z.txt` content instead of a generic version string.
- The update prompt now labels the release notes section explicitly.
- Removed the GitHub repository link from the Settings dialog.

## [1.1.3] - 2026-05-21

### Added

- Added a red update indicator on the Settings button when a new version is available.
- Added an automatic update check setting, enabled by default, with silent startup checks and six-hour background checks while the app is open.

### Changed

- Automatic update checks now stay silent and surface available updates through the Settings indicator instead of opening the update dialog immediately.

## [1.1.2] - 2026-05-21

### Added

- Added Tauri updater configuration, signing key workflow, startup update prompts, Settings-based manual update checks, and GitHub Release `latest.json` generation.
- Added a muted app version label at the bottom of Settings.

### Changed

- Release packaging now prepares updater artifacts and requires a Tauri updater signing key in addition to existing Apple notarization credentials.

## [1.1.1] - 2026-05-21

### Added

- Added a global screen recording shortcut, Control + Shift + -, to start or stop recording while ADB Manager is running.
- Added a connected ADB device row for wireless LAN devices that are already connected but not present in the current mDNS results.

### Changed

- Changed Logcat level filtering from a single level selector to a multi-select level menu.
- Updated Remote Control mouse shortcut guidance and moved the Workbench custom command example into a localized placeholder.

## [1.1.0] - 2026-05-20

### Added

- Added Image Cast for pushing local PNG, JPG, JPEG, or WebP reference images to Android devices and opening them with the system image viewer.
- Added device-side media scan and open-last-image retry support for pushed reference images.

### Changed

- Renamed Screen Mirror to Remote Control in Chinese and English UI labels.
- Enabled local image previews through Tauri's asset protocol for selected Image Cast files.

## [1.0.3] - 2026-05-20

### Added

- Added a Mantine-based double-sidebar desktop shell with tool rail, searchable device panel, page header, workspace, and status bar.
- Added shared UI components for result alerts, command output, and path selection.

### Changed

- Refreshed Settings, Pair & Connect, Screenshot, and Screen Record screens with Mantine components.
- Updated tool rail icons so Screen Record uses the video icon and Screen Mirror uses a phone-and-computer device icon.

## [1.0.2] - 2026-05-20

### Added

- Added saved-template removal in ADB Workbench.
- Added a Workbench action for listing device directories before saving screenshots or recordings.

### Changed

- Stabilized the APK install layout with fixed drag area height, internal scrolling, and fixed-width queue controls.
- Replaced Workbench system-property examples with neutral placeholder values.

### Fixed

- Fixed Finder-copied APK or folder paste handling in the APK installer, including Cmd/Ctrl+V paste inside the tab.

## [1.0.1] - 2026-05-19

### Added

- Added ADB Workbench with a categorized ADB capability library, reusable templates, custom command execution, command history, and output export.
- Added Workbench actions for APK install, install-existing, screenshots, screen recording, file pull/push, permission listing, disk usage, and storage diagnostics.
- Added package-name search and selection for ADB Workbench package commands.
- Added APK folder drag-and-drop and clipboard paste detection for APK files or folders copied from Finder.
- Added a Settings language preference for following the system language, English, or Chinese.

### Changed

- Reworked ADB Workbench into an IDE-style layout with shell preview and output below the command builder.
- Sorted Workbench actions by risk from low to high and added category filtering.
- Separated saved templates into a dedicated My Templates area with an empty state and save confirmation.

### Fixed

- Reduced package-name search stalls and high memory use by avoiding hidden lookups and limiting search result processing.
- Reduced the initial height of the custom command input.

## [1.0.0] - 2026-05-19

### Added

- Added a repeatable macOS Developer ID release flow for version updates, signing, notarization, stapling, and verification.
- Added a modern blue ADB-themed app icon asset set.

### Changed

- Changed the macOS bundle identifier to `com.burpeepoo.adb-manager`.
- Release packaging now signs bundled macOS `scrcpy` binaries before app notarization.
- macOS DMGs now contain only `ADB Manager.app` and the `/Applications` shortcut.

## [0.1.11] - 2026-05-15

### Added

- Added multi-APK selection and drag-and-drop support in the APK installer.
- Added a sequential install queue with per-APK status, progress, and completion summary.

### Changed

- APK installation now continues to the next selected APK after an individual install failure.
- Force install now supports multi-APK queues with a package name field for each APK.

## [0.1.10] - 2026-05-15

### Added

- Added APK export from the Package tab, including support for packages installed as split APKs.
- Added separate macOS DMG builds for Apple Silicon and Intel Macs.

### Changed

- Release packaging now uses architecture-specific DMG commands while keeping `install.command` bundled in every macOS installer.
- GitHub Actions now uploads separate `aarch64` and `x64` macOS DMG artifacts for release publishing.

## [0.1.9] - 2026-05-13

### Added

- Added a restart ADB recovery action after repeated pair or connect failures.
- Added a single-command DMG build path that produces one macOS DMG containing both the app and `install.command`.

### Changed

- macOS package builds now upload only the custom DMG artifact instead of both the app bundle and a default Tauri DMG.

### Fixed

- APK package-name parsing failures no longer show an immediate red error after selecting a file; the warning is only shown when force install is enabled.

## [0.1.8] - 2026-05-08

### Added

- Added a restart ADB action directly on pairing failures, so users can recover stale pairing sessions without leaving the Pair & Connect tab.
- Added a screen mirroring audio capture toggle. Audio capture is off by default and can be enabled manually when the device supports scrcpy audio forwarding.

### Changed

- Screen mirroring now starts with scrcpy audio disabled by default to avoid immediate exits on Android devices that cannot create an `AudioRecord`.
- LAN wireless debugging scan results are filtered to the Mac's current local IPv4 subnet, preventing stale mDNS results from a previous Wi-Fi network from appearing as connectable devices.
- Pair & Connect now refreshes local IPv4 addresses periodically so switching Wi-Fi updates the visible scan results automatically.

### Fixed

- Fixed scrcpy startup failures caused by device-side audio capture errors such as `Cannot create AudioRecord`.
- Fixed stale wireless debugging scan entries remaining visible after switching Wi-Fi networks.

## [0.1.7] - 2026-05-08

### Added

- Added a screenshot-and-preview action that saves a screenshot and opens the image file for immediate review.
- Added a screenshot shortcut hint for macOS and Windows. `Control/Ctrl + Shift + 0` now takes a screenshot without opening preview.
- Added an ADB recovery action for wireless scanning: users can restart the ADB server and rescan when no LAN devices are discovered.
- Added multi-network guidance when the computer has multiple local IPv4 addresses, helping users match the Android wireless debugging subnet.

### Changed

- Manual wireless connection now retries once after starting the ADB server when the first `adb connect` attempt fails.
- One-click mDNS connection now also retries after starting the ADB server before reporting a connection failure.

### Fixed

- Fixed screenshot preview handling by opening the saved file through the desktop instead of relying on an inline asset preview.
- Improved wireless debugging recovery for cases where ADB mDNS discovery stops seeing devices after switching between USB and wireless workflows.

## [0.1.6] - 2026-05-07

### Added

- 新增中英文多语言支持，前端默认根据系统语言显示中文或英文。
- 新增后端文案本地化，ADB、安装、投屏、截图、录屏、Logcat 和包管理相关错误会跟随应用语言。
- 新增英语兜底策略：无法识别的系统语言统一显示英文。

### Changed

- README 去除 Cozyla 品牌描述，改为通用 Android device workflows 说明。
- 投屏控制提示将 “scrcpy 右键 / scrcpy 中键” 改为更易懂的 “鼠标右键 / 鼠标中键”。
- Logcat、包管理、无线连接、投屏控制等页面补齐中英文界面文案和占位提示。

## [0.1.5] - 2026-04-30

### Added

- 投屏控制页新增 scrcpy 操作提示：在 scrcpy 窗口中右键等同返回，中键等同 Home，并与 ADB Manager 内的返回/Home 按钮并列展示。
- 无线调试扫描为空时新增醒目的手动连接引导，提示用户从 Android 无线调试页面复制当前 IP 和端口。
- 手动连接支持粘贴完整地址（例如 `192.168.110.182:45723`）并自动拆分 IP 与端口。
- 扫描失败提示中显示最近一次成功连接的地址，并支持一键填入。

### Changed

- 左侧设备列表的选中态从窄竖条改为整行高亮卡片，增强当前设备的识别度。
- 自动连接未发现设备或失败时会自动展开手动连接区域，减少用户查找入口的成本。

### Fixed

- 修复在线设备转为离线后，离线列表仍显示选中框的问题。
- 修复离线设备仍可被点击选中的问题。
- 修复配对成功后旧的 mDNS pairing 广播仍导致配对码输入框继续显示的问题；同一设备已在线或已有可连接服务时不再显示配对输入框。

## [0.1.4] - 2026-04-29

### Added

- DMG helper installer script that copies ADB Manager to `/Applications`, removes the macOS quarantine attribute, and can launch the app after installation.
- Custom DMG build script that includes the installer command next to the app bundle.

### Changed

- Installer falls back to a macOS administrator prompt when `/Applications` requires elevated permissions.

## [0.1.3] - 2026-04-29

### Added

- **Screen mirroring** via scrcpy — open an interactive window to control the device with mouse and keyboard.
- One-click scrcpy installation on macOS (Homebrew) and Windows (direct download from GitHub Releases).
- Navigation key support — send Back and Home keys to the mirrored device.
- Mirroring status indicator on device list sidebar ("投屏中" badge).

### Changed

- mDNS-discovered wireless debugging devices now show connection type as "wireless" instead of "unknown".
- Improved pairing guide hint: users are now advised to ensure Wireless Debugging is enabled and to try switching Wi-Fi if the device is not found.

### Fixed

- Logcat level dropdown now has consistent height and alignment with adjacent filter inputs.

## [0.1.1] - 2026-04-28

### Changed

- Reduced click-time UI stalls by moving blocking ADB-backed Tauri commands onto async dispatch.
- Reused the app-level device list in the pair/connect screen instead of running a second periodic `adb_devices` refresh.

### Fixed

- Cached device serial number enrichment so routine device refreshes no longer run `adb shell getprop ro.serialno` for every known transport.
- Parsed serial numbers directly from mDNS ADB service names when available, avoiding unnecessary device shell calls.

## [0.1.0] - 2026-04-28

### Added

- ADB pair / connect / disconnect workflows (wireless + USB)
- mDNS auto-discovery for wireless ADB devices
- mDNS connection status indicator on device list
- Device list with online/offline sections
- Device note/name metadata (local-only, persisted in Tauri store)
- Clipboard tool for device
- Logcat viewer with readability improvements and export
- Package info viewer with optimized loading
- Step-by-step pairing guide (how to get pair code and connect address)
- GitHub Actions CI for macOS + Windows builds
- Feishu (Lark) release notification with dmg/exe delivery
- App icon assets

### Changed

- Device note input changed from always-visible input to click-to-edit pattern with Enter/Escape support
- ADB binary bundled and renamed for macOS compatibility
- mDNS availability messaging clarified

### Fixed

- ADB workflow reliability improvements
- Device selection UX improvements
