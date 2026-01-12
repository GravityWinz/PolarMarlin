# Docker Build Instructions

## Windows Users - Use PowerShell Scripts

On Windows, **use the PowerShell scripts** to avoid path issues:

```powershell
# Build the simulator
.\docker-build.ps1

# Run with GUI
.\docker-run.ps1

# Run headless (no GUI)
.\docker-run.ps1 -Headless
```

## Linux/Mac/Git Bash Users

If you encounter path issues on Windows with Git Bash, try:

1. **Use PowerShell scripts instead** (recommended)
2. Or set `MSYS_NO_PATHCONV=1` before running (already included in updated scripts)

```bash
# Build the simulator
./docker-build.sh

# Run with GUI
./docker-run.sh

# Run headless
./docker-run.sh --headless
```

## Troubleshooting Windows Path Issues

If you see errors like:
```
exec: "C:/Program Files/Git/usr/bin/bash": stat C:/Program Files/Git/usr/bin/bash: no such file or directory
```

**Solution:** Use the PowerShell scripts (`docker-build.ps1` and `docker-run.ps1`) instead of the bash scripts.

## Alternative: Direct Docker Commands

You can also run Docker commands directly:

```powershell
# Build
docker build -t marlin-dev -f docker/Dockerfile .
docker run --rm -v "${PWD}:/code" -v platformio-cache:/root/.platformio marlin-dev bash -c "platformio run -e simulator_linux_debug"

# Run
docker run --rm -it -e DISPLAY=host.docker.internal:0 -v "${PWD}:/code" -v platformio-cache:/root/.platformio marlin-dev bash -c "cd /code && ./.pio/build/simulator_linux_debug/MarlinSimulator"
```

