# Containerized build & run — Marlin native simulator

This folder contains a Dockerfile that prepares an environment capable of building and (optionally) running the native Linux simulator (`env:simulator_linux_debug`). The container installs PlatformIO and the system dependencies required by the simulator (SDL2, SDL2_net, GLM, OpenGL, build tools).

Below are PowerShell-friendly commands and tips for common scenarios (build-only, run with GUI on Windows, headless runs).

Prerequisites
- Docker (Docker Desktop) installed on your machine.
- If you want to run the simulator GUI on Windows, install an X server such as VcXsrv or Xming and allow incoming connections.

Build the Docker image
```powershell
docker build -t marlin-dev -f docker/Dockerfile .
```

Build the simulator (inside container)
- This compiles the `simulator_linux_debug` environment and writes build artifacts into the working tree.
```powershell
docker run --rm -v "${PWD}:/code" -v platformio-cache:/root/.platformio marlin-dev /bin/bash -lc "platformio run -e simulator_linux_debug"
```

Run the built simulator inside the container (GUI)
- On Windows you need a running X server (VcXsrv) and to set the `DISPLAY` environment variable. With Docker Desktop you can generally use `host.docker.internal:0` as the display host.

```powershell
# Start VcXsrv on Windows first (with access control off or add permission for connections)

docker run --rm -it \
  -e DISPLAY=host.docker.internal:0 \
  -v "${PWD}:/code" -v platformio-cache:/root/.platformio \
  marlin-dev /bin/bash -lc "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"
```

Notes about DISPLAY and Windows
- If `host.docker.internal:0` doesn't work, find your host IP and set `DISPLAY=<host-ip>:0`. On WSL2 you can get the host IP via `grep nameserver /etc/resolv.conf`.
- Ensure your X server allows connections from the Docker container (some X servers have access control; you may need to permit connections or use `xhost +` temporarily).

Run headless (no GUI)
- If you only need to compile or run the simulator in a headless mode (no SDL window), set SDL to a dummy video driver. This is useful for CI or automated tests:
```powershell
docker run --rm -v "${PWD}:/code" -v platformio-cache:/root/.platformio \
  -e SDL_VIDEODRIVER=dummy \
  marlin-dev /bin/bash -lc "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"
```

Run tests inside container
- Use PlatformIO test targets or the make helper scripts. Example (unit tests via PlatformIO):
```powershell
docker run --rm -v "${PWD}:/code" -v platformio-cache:/root/.platformio marlin-dev /bin/bash -lc "platformio run -t test-marlin"
```

Caching and persistence
- The `platformio-cache` named volume persists downloaded platform and library packages between container runs. Use it to avoid re-downloading dependencies every time.
- The repository is bind-mounted at `/code` so build artifacts appear in your host workspace (e.g., `.pio/build/...`).

Troubleshooting
- Build fails complaining about missing SDL2/GL headers or link errors: ensure the `docker/Dockerfile` was rebuilt after changes and the container has the system dev packages installed.
- X11 errors or blank window: verify X server is running on the host and your `DISPLAY` is correct. On Windows, VcXsrv must be started and allow connections from the container.
- Permission errors writing to `.pio` build folders: ensure the host mount allows writes; the container runs as `root` so permission conflicts are uncommon but may appear when using host-mounted files with stricter ACLs.

If you'd like, I can also:
- Run a containerized build here and report the output (if you want me to execute the build now, tell me to proceed).

Makefile targets
- A `Makefile` has been added at `docker/Makefile` providing convenient shortcuts for the commands above. Examples:
  - `make -C docker docker-build` — build the Docker image (`marlin-dev`).
  - `make -C docker docker-build-sim` — run a container to compile `simulator_linux_debug`.
  - `make -C docker docker-run-sim` — run the built simulator with GUI (configure DISPLAY as needed).
  - `make -C docker docker-run-sim-headless` — run the simulator headless (`SDL_VIDEODRIVER=dummy`).
  - `make -C docker docker-test` — run PlatformIO tests in the container.
  - `make -C docker docker-shell` — open a shell inside a container with the repo mounted.

---
Last updated: 2025-12-22
