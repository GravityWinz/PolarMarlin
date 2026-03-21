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

//
// Polargraph Menu
//

#include "../../inc/MarlinConfigPre.h"

#if HAS_MARLINUI_MENU && ENABLED(POLARGRAPH)

#include "menu_item.h"
#include "../../gcode/queue.h"
#include "../../module/polargraph.h"
#include "../../module/servo.h"

void lcd_move_axis(const AxisEnum axis);
void _menu_move_distance(const AxisEnum axis, const screenFunc_t func, const int8_t eindex=active_extruder);

static void pen_up()   { queue.enqueue_one_now(F("M651")); }
static void pen_down() { queue.enqueue_one_now(F("M652")); }

static void preview_pen_up()   { if (WITHIN(PEN_SERVO_INDEX, 0, NUM_SERVOS - 1)) servo[PEN_SERVO_INDEX].move(pen_up_angle); }
static void preview_pen_down() { if (WITHIN(PEN_SERVO_INDEX, 0, NUM_SERVOS - 1)) servo[PEN_SERVO_INDEX].move(pen_down_angle); }
static void preview_pen_move_ms() { /* value only; no preview */ }

void menu_polargraph() {
  START_MENU();
  BACK_ITEM(MSG_MAIN_MENU);

  SUBMENU_N(X_AXIS, MSG_MOVE_N, []{
    _menu_move_distance(X_AXIS, []{ lcd_move_axis(X_AXIS); }, 0);
  });

  SUBMENU_N(Y_AXIS, MSG_MOVE_N, []{
    _menu_move_distance(Y_AXIS, []{ lcd_move_axis(Y_AXIS); }, 0);
  });

  ACTION_ITEM_F(F("Pen Up"), pen_up);
  ACTION_ITEM_F(F("Pen Down"), pen_down);

  EDIT_ITEM_FAST_F(int3, F("Set Pen Up"), &pen_up_angle, 0, 255, preview_pen_up, true);
  EDIT_ITEM_FAST_F(int3, F("Set Pen Down"), &pen_down_angle, 0, 255, preview_pen_down, true);
  EDIT_ITEM_FAST_F(int3, F("Set Pen Move MS"), &pen_move_ms, 0, 10000, preview_pen_move_ms, true);

  GCODES_ITEM_F(F("Save Config"), F("M500"));

  END_MENU();
}

#endif // HAS_MARLINUI_MENU && POLARGRAPH
