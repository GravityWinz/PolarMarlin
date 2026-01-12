#!/bin/bash
# Run script for Marlin simulator in Docker

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

SIMULATOR_BIN=".pio/build/simulator_linux_debug/MarlinSimulator"

# Check if simulator binary exists
if [ ! -f "$SIMULATOR_BIN" ]; then
    echo "Error: Simulator binary not found at $SIMULATOR_BIN"
    echo "Please build first using: ./docker-build.sh"
    exit 1
fi

# Check for headless mode
if [ "$1" == "--headless" ]; then
    echo "Running simulator in headless mode..."
    MSYS_NO_PATHCONV=1 docker run --rm \
        -v "/${PWD}:/code" \
        -v platformio-cache:/root/.platformio \
        -e SDL_VIDEODRIVER=dummy \
        marlin-dev \
        bash -c "cd /code && $SIMULATOR_BIN"
else
    echo "Running simulator with GUI..."
    echo "Note: On Windows, ensure VcXsrv or Xming is running and allows connections."
    echo ""
    MSYS_NO_PATHCONV=1 docker run --rm -it \
        -e DISPLAY=${DISPLAY:-host.docker.internal:0} \
        -v "/${PWD}:/code" \
        -v platformio-cache:/root/.platformio \
        marlin-dev \
        bash -c "cd /code && $SIMULATOR_BIN"
fi

