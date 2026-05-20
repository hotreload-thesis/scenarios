// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Coordinate-system conversions (equirect / spherical).

#ifndef CORE_COORDINATE_GLSL_
#define CORE_COORDINATE_GLSL_

#include "math.glsl"
#include "constants.glsl"

vec2 core_dir_to_equirect(vec3 d) {
    return vec2(atan(d.z, d.x) * CORE_INV_PI * 0.5 + 0.5,
                acos(clamp(d.y, -1.0, 1.0)) * CORE_INV_PI);
}
vec3 core_equirect_to_dir(vec2 uv) {
    float phi   = (uv.x * 2.0 - 1.0) * CORE_PI;
    float theta = uv.y * CORE_PI;
    float st = sin(theta);
    return vec3(st * cos(phi), cos(theta), st * sin(phi));
}
vec3 core_to_spherical(vec3 p) {
    float r = length(p);
    return vec3(r, acos(clamp(p.y / max(r, CORE_EPS), -1.0, 1.0)), atan(p.z, p.x));
}

#endif // CORE_COORDINATE_GLSL_
