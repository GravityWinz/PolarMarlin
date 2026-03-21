/**
 * Marlin 3D Printer Firmware
 * Copyright (c) 2020 MarlinFirmware [https://github.com/MarlinFirmware/Marlin]
 *
 * Based on Sprinter and grbl.
 * Copyright (c) 2011 Camiel Gubbels / Erik van der Zalm
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 *
 */

/**
 * M651: Pen Up (Polargraph)
 * M652: Pen Down (Polargraph)
 */

#include "../../inc/MarlinConfig.h"

#if ENABLED(POLARGRAPH) && HAS_SERVOS

#include "../gcode.h"
#include "../../module/servo.h"
#include "../../module/polargraph.h"
#include "../../module/planner.h"
#include "../../core/utility.h"

static inline void pen_move(const int angle) {
  if (!WITHIN(PEN_SERVO_INDEX, 0, NUM_SERVOS - 1)) return;
  planner.synchronize();

  const int start_angle = servo[PEN_SERVO_INDEX].read();
  if (pen_move_ms > 0 && start_angle != angle) {
    millis_t now = millis();
    const millis_t start = now, end = start + (millis_t)pen_move_ms;
    while (PENDING(now, end)) {
      safe_delay(50);
      now = _MIN(millis(), end);
      const float t = float(now - start) / float(pen_move_ms);
      servo[PEN_SERVO_INDEX].move(LROUND(start_angle + (angle - start_angle) * t));
    }
  }

  servo[PEN_SERVO_INDEX].move(angle);
}

void GcodeSuite::M651() { pen_move(pen_up_angle); }
void GcodeSuite::M652() { pen_move(pen_down_angle); }

#endif // POLARGRAPH && HAS_SERVOS
