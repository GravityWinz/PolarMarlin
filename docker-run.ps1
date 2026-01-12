# Run script for Marlin simulator in Docker (PowerShell)
# Usage: .\docker-run.ps1 [-Headless]

param(
    [switch]$Headless
)

$ErrorActionPreference = "Stop"

$PWD = (Get-Location).Path
$SIMULATOR_BIN = ".pio/build/simulator_linux_debug/MarlinSimulator"

# Check if simulator binary exists
if (-not (Test-Path $SIMULATOR_BIN)) {
    Write-Host "Error: Simulator binary not found at $SIMULATOR_BIN" -ForegroundColor Red
    Write-Host "Please build first using: .\docker-build.ps1" -ForegroundColor Yellow
    exit 1
}

if ($Headless) {
    Write-Host "Running simulator in headless mode..." -ForegroundColor Green
    docker run --rm `
        -v "${PWD}:/code" `
        -v platformio-cache:/root/.platformio `
        -e SDL_VIDEODRIVER=dummy `
        marlin-dev `
        /bin/bash -c "cd /code && $SIMULATOR_BIN"
} else {
    Write-Host "Running simulator with GUI..." -ForegroundColor Green
    Write-Host "Note: On Windows, ensure VcXsrv or Xming is running and allows connections." -ForegroundColor Yellow
    Write-Host ""
    
    $display = if ($env:DISPLAY) { $env:DISPLAY } else { "host.docker.internal:0" }
    
    docker run --rm -it `
        -e DISPLAY=$display `
        -v "${PWD}:/code" `
        -v platformio-cache:/root/.platformio `
        marlin-dev `
        /bin/bash -c "cd /code && $SIMULATOR_BIN"
}

