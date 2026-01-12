# Building and Running Marlin Simulator in Docker

This guide explains how to build and run the Marlin firmware simulator in a Linux Docker container.

## Prerequisites

- Docker Desktop installed and running
- (Optional) For GUI display on Windows: VcXsrv or Xming X server

## Quick Start

### Windows Users
**Use PowerShell scripts** (recommended on Windows):
```powershell
.\docker-build.ps1
.\docker-run.ps1
.\docker-run.ps1 -Headless
```

### Linux/Mac/Git Bash Users
**Use bash scripts**:
```bash
./docker-build.sh
./docker-run.sh
./docker-run.sh --headless
```

### 1. Build the Simulator

**PowerShell (Windows):**
```powershell
.\docker-build.ps1
```

**Bash (Linux/Mac/Git Bash):**
```bash
./docker-build.sh
```

Or manually:
```bash
docker build -t marlin-dev -f docker/Dockerfile .
docker run --rm -v "${PWD}:/code" -v platformio-cache:/root/.platformio marlin-dev /bin/bash -lc "platformio run -e simulator_linux_debug"
```

### 2. Run the Simulator

**With GUI (requires X server on Windows):**

PowerShell:
```powershell
.\docker-run.ps1
```

Bash:
```bash
./docker-run.sh
```

**Headless (no GUI):**

PowerShell:
```powershell
.\docker-run.ps1 -Headless
```

Bash:
```bash
./docker-run.sh --headless
```

Or manually:
```bash
# GUI mode
docker run --rm -it \
  -e DISPLAY=host.docker.internal:0 \
  -v "${PWD}:/code" \
  -v platformio-cache:/root/.platformio \
  marlin-dev /bin/bash -lc "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"

# Headless mode
docker run --rm \
  -e SDL_VIDEODRIVER=dummy \
  -v "${PWD}:/code" \
  -v platformio-cache:/root/.platformio \
  marlin-dev /bin/bash -lc "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"
```

## Using Docker Compose

```bash
# Build the image
docker-compose build

# Run an interactive shell
docker-compose run --rm marlin-simulator

# Build the simulator from within the container
docker-compose run --rm marlin-simulator platformio run -e simulator_linux_debug

# Run the simulator
docker-compose run --rm marlin-simulator ./.pio/build/simulator_linux_debug/MarlinSimulator
```

## Configuration

The simulator build uses the `simulator_linux_debug` environment defined in `platformio.ini`. The `Configuration.h` file automatically sets `MOTHERBOARD` to `BOARD_SIMULATED` when building for the simulator (detected via `__PLAT_NATIVE_SIM__` define).

## Windows X Server Setup

If running the GUI on Windows:

1. Install **VcXsrv** or **Xming**
2. Start the X server with "Disable access control" enabled (or configure it to allow connections)
3. Set `DISPLAY=host.docker.internal:0` (default in scripts)
4. If that doesn't work, find your host IP and use `DISPLAY=<host-ip>:0`

## Troubleshooting

- **Build fails**: Ensure Docker has enough resources allocated (CPU, memory)
- **X11 errors**: Verify X server is running and allows connections from Docker
- **Permission errors**: Ensure Docker has access to the workspace directory
- **Binary not found**: Run `./docker-build.sh` first

## Build Artifacts

After building, the simulator binary will be located at:
```
.pio/build/simulator_linux_debug/MarlinSimulator
```

## Additional Commands

Using the Makefile in `docker/`:
```bash
make -C docker docker-build          # Build Docker image
make -C docker docker-build-sim      # Build simulator
make -C docker docker-run-sim        # Run simulator (GUI)
make -C docker docker-run-sim-headless  # Run simulator (headless)
make -C docker docker-test           # Run tests
make -C docker docker-shell          # Open shell in container
```

