// SPDX-License-Identifier: MIT
// Copyright (c) 2026 ROSÅSEN AS
//
// Gridfinity 1x1 test bin
// A simple 1x1 bin with the standard Gridfinity base profile.
// Total height 3U = 21 mm, without a stacking lip.
// Walls 1.2 mm, with a rounded scoop where the floor meets the front wall.
//
// Print orientation: base on the build plate, Z = 0. No supports needed.
//
// Independent design made to fit the Gridfinity system.
// Gridfinity is a design by Zack Freedman. Not affiliated with Gridfinity.

// ---------- Grid ----------
grid_pitch   = 42.0;   // Gridfinity grid pitch
clearance    = 0.5;    // total clearance, 0.25 mm per side
foot         = grid_pitch - clearance; // 41.5 mm footprint
corner_r     = 3.75;   // outer corner radius at the top of the base (4.0 - 0.25)

// ---------- Base profile, bottom to top ----------
// 0.80 mm chamfer at 45 deg, 1.80 mm straight, 2.15 mm chamfer at 45 deg
base_chamfer_low  = 0.80;
base_straight     = 1.80;
base_chamfer_high = 2.15;
base_h = base_chamfer_low + base_straight + base_chamfer_high; // 4.75

// Sizes follow from the 45 degree chamfers
size_top = foot;                                   // 41.5
size_mid = size_top - 2 * base_chamfer_high;       // 37.2
size_bot = size_mid - 2 * base_chamfer_low;        // 35.6
r_top    = corner_r;                               // 3.75
r_mid    = corner_r - base_chamfer_high;           // 1.60
r_bot    = r_mid - base_chamfer_low;               // 0.80

// ---------- Bin ----------
units      = 3;
unit_h     = 7.0;
total_h    = units * unit_h;  // 21 mm overall, base included
wall       = 1.2;             // 3 perimeters at 0.4 mm
floor_t    = 1.2;             // floor above the base
scoop_r    = 7.0;             // radius of the inside scoop at the front wall

$fn = 64;
arc_n = 16; // segments per corner arc

floor_z = base_h + floor_t;

// Points of a rounded square centred on the origin, counter-clockwise.
function arc_pts(cx, cy, r, a0, a1, n) =
    [for (i = [0 : n - 1])
        let (a = a0 + (a1 - a0) * i / n)
        [cx + r * cos(a), cy + r * sin(a)]];

function rsquare_pts(size, r, n) =
    let (h = size / 2 - r)
    concat(
        arc_pts( h,  h, r,   0,  90, n),
        arc_pts(-h,  h, r,  90, 180, n),
        arc_pts(-h, -h, r, 180, 270, n),
        arc_pts( h, -h, r, 270, 360, n)
    );

// layers: list of [z, size, radius]
function layer_vertices(layers, n) =
    [for (L = layers) each [for (p = rsquare_pts(L[1], L[2], n)) [p[0], p[1], L[0]]]];

function side_faces(layer_count, n) =
    let (m = 4 * n)
    [for (k = [0 : layer_count - 2])
        each [for (i = [0 : m - 1])
            let (
                a = k * m + i,
                b = k * m + (i + 1) % m,
                c = (k + 1) * m + (i + 1) % m,
                d = (k + 1) * m + i
            )
            [a, b, c, d]
        ]
    ];

module stacked_rounded(layers) {
    n = arc_n;
    m = 4 * n;
    lc = len(layers);
    verts = layer_vertices(layers, n);
    bottom = [for (i = [m - 1 : -1 : 0]) i];
    top    = [for (i = [0 : m - 1]) (lc - 1) * m + i];
    polyhedron(points = verts, faces = concat([bottom], side_faces(lc, n), [top]), convexity = 4);
}

module outer_solid() {
    stacked_rounded([
        [0,                                   size_bot, r_bot],
        [base_chamfer_low,                    size_mid, r_mid],
        [base_chamfer_low + base_straight,    size_mid, r_mid],
        [base_h,                              size_top, r_top],
        [total_h,                             size_top, r_top]
    ]);
}

// Inside cavity, open at the top.
module cavity() {
    inner = foot - 2 * wall;          // 39.1
    inner_r = max(corner_r - wall, 0.6); // 2.55
    translate([0, 0, floor_z])
        linear_extrude(total_h - floor_z + 1)
            offset(r = inner_r)
                square([inner - 2 * inner_r, inner - 2 * inner_r], center = true);
}

// Scoop: quarter-round of material along the inside front wall (-Y).
// It stops before the rounded inside corners, and overlaps the front wall
// and the floor by 0.2 mm so the union is clean.
module scoop() {
    inner = foot - 2 * wall;
    inner_r = max(corner_r - wall, 0.6);
    half_straight = inner / 2 - inner_r - 1.0; // clear of the corner arcs
    y_front = -inner / 2 - 0.2;
    z0 = floor_z - 0.2;
    depth = scoop_r + 0.2;
    // Corner block minus the cylinder leaves the quarter-round at the wall.
    difference() {
        translate([-half_straight, y_front, z0])
            cube([2 * half_straight, depth, depth]);
        translate([-half_straight - 1, y_front + depth, z0 + depth])
            rotate([0, 90, 0])
                cylinder(r = scoop_r, h = 2 * half_straight + 2);
    }
}

union() {
    difference() {
        outer_solid();
        cavity();
    }
    scoop();
}
