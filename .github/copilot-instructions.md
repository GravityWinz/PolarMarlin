## Quick orientation for an AI coding agent

This repository is a local fork/variant of Marlin firmware tailored for a "Polargraph" build. Below are concise, actionable facts and examples that make you productive immediately.

### Big-picture architecture
- Marlin core lives under `Marlin/` (C++ firmware). Key areas:
  - `Marlin/src/` — main firmware sources and HAL implementations.
  - `Marlin/src/HAL` — hardware abstraction (board-specific and shared HAL code).
  - `Marlin/src/pins` — board pin mappings.
  - `Marlin/Configuration.h` and `Marlin/Configuration_adv.h` — primary configuration via preprocessor macros.
- Build orchestration and helper tools live in `buildroot/` (scripts, test runner, and helpers such as `buildroot/bin/mftest`).
- PlatformIO is used for building: see `platformio.ini` (notably `default_envs = simulator_linux_debug` and many included `ini/*` files).

### Developer workflows (commands you can run / suggest)
- Build the configured board via the repo Makefile:
  - `make marlin`  # runs `buildroot/bin/mftest -a`
- Run tests locally (examples from `Makefile`):
  - Single test: `make tests-single-local TEST_TARGET=<test-name>`
  - All local tests: `make tests-all-local`
  - Dockerized: `make tests-single-local-docker` / `make tests-all-local-docker` (requires docker image built by `make setup-local-docker`).
- PlatformIO direct builds (useful for env-level work):
  - `platformio run -e <env>` (envs defined in `platformio.ini`)
  - Unit tests via PIO: `platformio run -t test-marlin`

### Project-specific conventions and patterns
- Configuration is static via C preprocessor macros. Typical change flow:
  - Edit `Marlin/Configuration.h` or `Marlin/Configuration_adv.h` (not runtime code).
  - Many build-time options come from `Marlin/config.ini` and files in `ini/` and are applied by the PlatformIO preprocessing scripts in `buildroot/share/PlatformIO/scripts`.
- Source selection is controlled by `platformio.ini`'s `default_src_filter`. To enable/disable a feature, prefer changing `config.ini`/`ini/*.ini` entries or the filter, not random file deletions.
- Pin files formatting is centralized: `Makefile` exposes `make format-pins` which runs the `buildroot/share/scripts/pinsformat.js` on `Marlin/src/pins/*`.

### Integration points & external dependencies
- PlatformIO: `platformio.ini` config drives build flags, extra scripts, and included config files.
- Docker: `Makefile` uses docker for repeatable CI-like test runs (`docker/Dockerfile` + `make setup-local-docker`).
- Test runner: `buildroot/bin/mftest` and `buildroot/tests/` contain tests; add tests there to have CI pick them up. The README documents `make tests-config-all-local` variants.

### Where to look for common edits and examples
- Change hardware/build config: `Marlin/Configuration.h` and `Marlin/Configuration_adv.h` (author string and `MOTHERBOARD`, `EXTRUDERS`, etc.). Example: top of `Configuration.h` shows `#define MOTHERBOARD BOARD_BTT_SKR_V1_4`.
- PlatformIO fine-tuning: `platformio.ini` (see `extra_scripts` and `default_src_filter`). Example: enabling/disabling LCD code is done via the src_filter in `platformio.ini`.
- Adding tests: `buildroot/tests/` (use `make tests-single-local TEST_TARGET=...`).
- Pin definitions: `Marlin/src/pins/` and formatted via `make format-pins`.
- `buildroot/share/PlatformIO/scripts/` — preprocessing scripts used in builds.

### Guidance for code changes (what to do / avoid)
- Prefer edits that are minimal and configuration-driven. Many features are enabled/disabled at compile-time — changing runtime behavior often isn't applicable.
- When changing hardware mappings, edit pin headers in `Marlin/src/pins/`. Use `make format-pins` to keep formatting consistent.
- When adding features, ensure the `default_src_filter` or `ini/*.ini` includes the new sources so builds remain consistent with CI.
- For refactors, keep HAL boundaries intact (look under `Marlin/src/HAL/*`). Changes that cross HAL boundaries require careful testing on the target board or simulator.

### Examples (copy-paste friendly)
- Build locally (Makefile):
  - `make marlin`
- Run a single local test:
  - `make tests-single-local TEST_TARGET=<test-name>`
- Build using PlatformIO environment named `simulator_linux_debug`:
  - `platformio run -e simulator_linux_debug`

### Useful files to reference
- `platformio.ini` — envs, extra_scripts, `default_src_filter`
- `Makefile` — high-level tasks (`marlin`, tests, docker setup)
- `buildroot/bin/mftest` and `buildroot/tests/` — test runner and tests
- `Marlin/Configuration.h`, `Marlin/Configuration_adv.h` — primary configuration
- `Marlin/src/pins/` — board pin definitions
- `buildroot/share/PlatformIO/scripts/` — preprocessing scripts used in builds

If anything above is unclear or you want me to expand any section (e.g., automated tests, adding a new board, or simulator usage), tell me which area and I'll iterate.
