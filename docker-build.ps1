# Build script for Marlin simulator in Docker (PowerShell)
# Usage: .\docker-build.ps1

$ErrorActionPreference = "Stop"

Write-Host "Building Marlin simulator in Docker..." -ForegroundColor Green
Write-Host ""

# Get the current directory
$PWD = (Get-Location).Path

# Build the Docker image if it doesn't exist
$imageExists = docker image inspect marlin-dev 2>$null
if (-not $imageExists) {
    Write-Host "Building Docker image..." -ForegroundColor Yellow
    docker build -t marlin-dev -f docker/Dockerfile .
    Write-Host ""
}

# Build the simulator
Write-Host "Compiling simulator..." -ForegroundColor Yellow
docker run --rm `
    -v "${PWD}:/code" `
    -v platformio-cache:/root/.platformio `
    marlin-dev `
    /bin/bash -c "platformio run -e simulator_linux_debug"

Write-Host ""
Write-Host "Build complete! Binary location: .pio/build/simulator_linux_debug/MarlinSimulator" -ForegroundColor Green
Write-Host ""
Write-Host "To run the simulator:" -ForegroundColor Cyan
Write-Host "  .\docker-run.ps1" -ForegroundColor Cyan
Write-Host "Or headless:" -ForegroundColor Cyan
Write-Host "  .\docker-run.ps1 -Headless" -ForegroundColor Cyan

