// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Domain repetition / mirroring for SDFs.

#ifndef SDF_REPETITION_GLSL_
#define SDF_REPETITION_GLSL_

#include "ops.glsl"
#include "../core/math.glsl"

vec3 sdf_repeat(vec3 p, vec3 c)   { return mod(p + 0.5 * c, c) - 0.5 * c; }
vec3 sdf_mirror(vec3 p)           { return abs(p); }
vec2 sdf_polar_repeat(vec2 p, float n) {
    float ang = atan(p.y, p.x);
    float seg = CORE_TAU / n;
    ang = mod(ang + 0.5 * seg, seg) - 0.5 * seg;
    return length(p) * vec2(cos(ang), sin(ang));
}

#endif // SDF_REPETITION_GLSL_
