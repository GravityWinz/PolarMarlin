# Configuration Comparison: makelangelo_config vs Active Config

## Summary
- **Total differences in Configuration.h**: ~806 lines
- **Total differences in Configuration_adv.h**: ~787 lines
- **Makelangelo config defines**: 493
- **Active config defines**: 488

## Key Differences

### Version Information
| Setting | makelangelo_config | Active Config |
|---------|-------------------|---------------|
| `CONFIGURATION_H_VERSION` | 02010300 | 02010205 |
| `CONFIGURATION_ADV_H_VERSION` | 02010300 | 02010205 |
| `STRING_CONFIG_H_AUTHOR` | "(Marginally Clever, Makelangelo 5)" | "(none, default config)" |

### Machine Configuration
| Setting | makelangelo_config | Active Config |
|---------|-------------------|---------------|
| `CUSTOM_MACHINE_NAME` | "Polargraph" | "3D Printer" (commented) |
| `SHOW_BOOTSCREEN` | Not defined | **Enabled** |

### Extruder Configuration
| Setting | makelangelo_config | Active Config |
|---------|-------------------|---------------|
| `EXTRUDERS` | **0** | **1** |
| `E0_DRIVER_TYPE` | Commented out | **A4988** |
| `TEMP_SENSOR_0` | **998** (Dummy sensor) | **1** (Real thermistor) |

### Temperature Sensors
- **makelangelo_config**: Uses dummy sensor (998) for hotend, no SoC sensor
- **Active config**: Uses real thermistor (1) for hotend
- **makelangelo_config**: Has `TEMP_SENSOR_SOC` defined (set to 0)
- **Active config**: No SoC sensor support

### Kinematics - Polargraph Specific
The makelangelo_config has Polargraph-specific settings that are removed/commented in active config:

**makelangelo_config has:**
```c
// POLARGRAPH kinematics
#define HYPOTENEUSE_LENGTH_AT_HOME_POSITION 882
#define DEFAULT_SEGMENTS_PER_SECOND 5
#define PEN_UP_DOWN_MENU
```

**Active config has:**
```c
#define POLARGRAPH_MAX_BELT_LEN 882
#define DEFAULT_SEGMENTS_PER_SECOND 5
// PEN_UP_DOWN_MENU removed
```

### Endstop Configuration
**makelangelo_config:**
- Custom endstop hit states defined for all axes
- Uses direct pin assignments

**Active config:**
- Uses plug-based endstop configuration (`USE_XMIN_PLUG`, etc.)
- Endstop hit states use default values
- Dual endstops use `X2_USE_ENDSTOP _XMAX_` style instead of `X2_STOP_PIN`

### Advanced Features Removed from Active Config
1. **SoC Temperature Sensor Support** - Removed entirely
2. **FT_MOTION (Fixed Time Motion)** - Entire section removed (~50+ lines)
3. **Mechanical Switching Extruder/Nozzle** - Removed
4. **PSU External Device Monitoring (EDM)** - Removed (`PS_ON_EDM_PIN`, `PS_EDM_RESPONSE`)
5. **Thermal Protection Variance Monitor** - Simplified (removed detailed configuration)
6. **QUICK_HOME** - Disabled in active config
7. **AUTO_POWER_SPINDLE_LASER** - Removed

### Driver Configuration
**makelangelo_config:**
- Commented out `E0_DRIVER_TYPE`

**Active config:**
- `E0_DRIVER_TYPE A4988` enabled
- Added TMC26X driver options to comments

### Power Supply Configuration
**makelangelo_config:**
- Has `PS_EDM_RESPONSE` defined
- Has `PSU_OFF_REDUNDANT` options commented
- Has `PS_ON_EDM_PIN` and `PS_ON1_EDM_PIN` options

**Active config:**
- Removed EDM (External Device Monitoring) features
- Simplified power supply configuration

### Stepper Configuration
**makelangelo_config:**
- Uses `STEP_STATE_X`, `STEP_STATE_Y`, etc. (HIGH/LOW)
- `AXIS_RELATIVE_MODES { false, false, false }` (3 axes)

**Active config:**
- Uses `INVERT_X_STEP_PIN false`, `INVERT_Y_STEP_PIN false`, etc.
- `AXIS_RELATIVE_MODES { false, false, false, false }` (4 axes)

### Autotemp Configuration
**makelangelo_config:**
- Has explicit `AUTOTEMP_MIN 210`, `AUTOTEMP_MAX 250`, `AUTOTEMP_FACTOR 0.1f`

**Active config:**
- Removed these explicit values (uses defaults)

### Preheat Time Configuration
**makelangelo_config:**
```c
//#define PREHEAT_TIME_HOTEND_MS 0
//#define PREHEAT_TIME_BED_MS 0
```

**Active config:**
```c
//#define MILLISECONDS_PREHEAT_TIME 0
```

### Fan Configuration
**makelangelo_config:**
- `REDUNDANT_PART_COOLING_FAN` with `NUM_REDUNDANT_FANS` option
- `CONTROLLER_FAN_MIN_SOC_TEMP` option
- `ADAPTIVE_FAN_SLOWING` with `REPORT_ADAPTIVE_FAN_SLOWING` and `TEMP_TUNING_MAINTAIN_FAN`

**Active config:**
- Simplified `REDUNDANT_PART_COOLING_FAN` (no `NUM_REDUNDANT_FANS`)
- Removed SoC fan temp trigger
- Simplified adaptive fan slowing options

### Dual Endstop Configuration
**makelangelo_config:**
- Uses pin-based configuration: `X2_STOP_PIN X_MAX_PIN`
- Uses `HAS_Y2_STEPPER` macro

**Active config:**
- Uses plug-based configuration: `X2_USE_ENDSTOP _XMAX_`
- Uses `HAS_DUAL_Y_STEPPERS` macro

### Kinematics - Other Types
**makelangelo_config:**
- Has `PRINTABLE_RADIUS` for Delta
- Has `FEEDRATE_SCALING` for SCARA
- Has `POLAR` kinematics section

**Active config:**
- Uses `DELTA_PRINTABLE_RADIUS` for Delta
- Uses `SCARA_FEEDRATE_SCALING` for SCARA
- Added `THETA_HOMING_OFFSET` and `PSI_HOMING_OFFSET` for SCARA
- Removed `POLAR` kinematics section

### Thermal Protection
**makelangelo_config:**
- Has detailed `THERMAL_PROTECTION_VARIANCE_MONITOR` with period override
- Has `THERMAL_PROTECTION_SOC` section

**Active config:**
- Simplified variance monitor (single line)
- Removed SoC thermal protection

### Conditional Macros
**makelangelo_config:**
- Uses `ANY()` macro: `#if ANY(PARKING_EXTRUDER, MAGNETIC_PARKING_EXTRUDER)`
- Uses `ANY()` macro: `#if ANY(AUTO_POWER_CONTROL, POWER_OFF_WAIT_FOR_COOLDOWN)`
- Uses `ANY()` macro: `#if ANY(RGB_LED, RGBW_LED)`

**Active config:**
- Uses `EITHER()` macro instead: `#if EITHER(PARKING_EXTRUDER, MAGNETIC_PARKING_EXTRUDER)`
- Uses `BOTH()` macro: `#if BOTH(ADAPTIVE_FAN_SLOWING, PIDTEMP)`
- Uses `EITHER()` macro: `#if EITHER(RGB_LED, RGBW_LED)`

## Conclusion

The **makelangelo_config** appears to be a specialized configuration for a Makelangelo 5 Polargraph plotter with:
- No extruder (0 extruders)
- Dummy temperature sensor
- Polargraph-specific kinematics
- Advanced features like FT_MOTION, SoC sensors, and EDM power monitoring
- More recent version (02010300 vs 02010205)

The **active config** is a more standard 3D printer configuration with:
- 1 extruder enabled
- Real thermistor
- Standard 3D printer kinematics
- Simplified feature set (removed experimental/advanced features)
- Older but more stable version

