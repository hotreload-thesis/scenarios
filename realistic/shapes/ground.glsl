// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// shapes/ground.glsl — ground plane

float mapGround(vec3 p) {
    return p.y + 1.8 + 0.2 * sin(p.x * 0.8) * cos(p.z * 0.8);
}

vec3 groundAlbedo(vec3 p, float t) {
    vec2 v = voronoi2(p.xz * 2.0);
    float checker = mod(floor(p.x) + floor(p.z), 2.0);
    return mix(vec3(0.15, 0.12, 0.1), vec3(0.3, 0.25, 0.2), checker)
           * (0.7 + 0.3 * v.x);
}
