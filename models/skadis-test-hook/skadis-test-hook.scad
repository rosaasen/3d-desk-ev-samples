// SPDX-License-Identifier: MIT
// Copyright (c) 2026 ROSÅSEN AS
//
// SKÅDIS test hook
// A simple double drop-in hook for IKEA SKÅDIS pegboards.
// Two rear clips, 40 mm apart vertically, lock into two slots in one column.
// The front hook is rounded and has a raised lip.
//
// Print orientation: the model is already laid on its side, flat on Z = 0.
// Every feature is a straight extrusion of the side profile, so no supports
// are needed.
//
// Mounting: push both rear clips through the slots, then slide the hook down
// until the necks rest on the bottom edge of each slot.
//
// Independent design made to fit IKEA SKÅDIS. Not affiliated with IKEA.

// ---------- Board and slot dimensions (IKEA SKÅDIS) ----------
slot_w      = 5.0;    // slot width
slot_h      = 15.0;   // slot height
board_t     = 5.0;    // board thickness
pitch       = 40.0;   // centre distance between slots in one column

// ---------- Fit ----------
tab_w       = 4.6;    // clip thickness, 0.4 mm clearance in the 5.0 mm slot
board_gap   = 5.3;    // space behind the board for the locking plate, 0.3 mm clearance
plate_t     = 2.6;    // thickness of the rear locking plate

// ---------- Clip geometry (locked position, slot bottom = 0) ----------
drop        = 6.0;    // downward travel after insertion
plate_h     = 11.4;   // height of rear locking plate; must pass through the 15 mm slot
neck_top    = 5.6;    // top of the neck = top of the locking plate when locked
                      // neck_top + drop = 11.6 < 15.0, so the clip clears the slot top when lifted

// ---------- Front body ----------
spine_t     = 4.0;    // thickness of the front spine
spine_top   = 19.0;   // top of spine, above the upper slot
spine_bot   = -49.0;  // bottom of spine, below the lower locking plate
corner_r    = 1.5;    // rounding of spine corners

// ---------- Front hook ----------
hook_depth  = 25.0;   // projection from the front of the spine to the outer tip
arm_t       = 5.0;    // thickness of the hook arm
lip_h       = 8.0;    // lip height above the top of the arm
lip_t       = 4.0;    // lip thickness
hook_r      = 1.6;    // rounding of the hook outline

$fn = 48;

// Upper slot occupies y = 0 .. 15, lower slot y = -40 .. -25.
upper_slot_bot = 0;
lower_slot_bot = -pitch;

module spine() {
    translate([0, spine_bot])
        offset(r = corner_r) offset(delta = -corner_r)
            square([spine_t, spine_top - spine_bot]);
}

// Neck passes through the board and the slot.
module neck(slot_bot) {
    translate([-board_gap - 0.01, slot_bot])
        square([board_gap + 0.21, neck_top]);
}

// Rear locking plate sits behind the board and extends below the slot bottom.
module locking_plate(slot_bot) {
    translate([-board_gap - plate_t, slot_bot - drop])
        square([plate_t + 0.01, plate_h]);
}

module clip(slot_bot) {
    neck(slot_bot);
    locking_plate(slot_bot);
}

// Rounded hook: arm forward, lip turned up at the tip.
module front_hook() {
    // Starts inside the spine so the rounded corners of both parts overlap
    // and the bottom edge stays flat.
    x0  = spine_t - 2.0;
    tip = spine_t + hook_depth;
    yb  = spine_bot;
    offset(r = hook_r) offset(delta = -hook_r)
        polygon([
            [x0,            yb],
            [tip - 3.0,     yb],
            [tip,           yb + 3.0],
            [tip,           yb + arm_t + lip_h - 2.0],
            [tip - 2.0,     yb + arm_t + lip_h],
            [tip - lip_t,   yb + arm_t + lip_h],
            [tip - lip_t - 0.6, yb + arm_t + 1.2],
            [x0,            yb + arm_t]
        ]);
}

module profile() {
    spine();
    clip(upper_slot_bot);
    clip(lower_slot_bot);
    front_hook();
}

// Side profile lies in XY. Extrude along Z by the clip thickness,
// so the flat side face is on the build plate.
linear_extrude(height = tab_w)
    profile();
