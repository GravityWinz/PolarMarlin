#!/bin/bash
# Build script for Marlin simulator in Docker

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Building Marlin simulator in Docker..."
echo ""

# Build the Docker image if it doesn't exist
if ! docker image inspect marlin-dev >/dev/null 2>&1; then
    echo "Building Docker image..."
    docker build -t marlin-dev -f docker/Dockerfile .
    echo ""
fi

# Build the simulator
# On Windows/Git Bash, ensure we use the container's bash, not the host's
echo "Compiling simulator..."
MSYS_NO_PATHCONV=1 docker run --rm \
    -v "/${PWD}:/code" \
    -v platformio-cache:/root/.platformio \
    marlin-dev \
    bash -c "platformio run -e simulator_linux_debug"

echo ""
echo "Build complete! Binary location: .pio/build/simulator_linux_debug/MarlinSimulator"
echo ""
echo "To run the simulator:"
echo "  ./docker-run.sh"
echo "Or headless:"
echo "  ./docker-run.sh --headless"

