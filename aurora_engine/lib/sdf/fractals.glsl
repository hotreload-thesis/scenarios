// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Distance-estimated fractals (Mandelbulb-ish, Menger).

#ifndef SDF_FRACTALS_GLSL_
#define SDF_FRACTALS_GLSL_

#include "ops.glsl"
#include "../noise/fbm.glsl"
#include "../core/complex.glsl"

float sdf_mandelbulb(vec3 p, float power) {
    vec3 z = p;
    float dr = 1.0, r = 0.0;
    for (int i = 0; i < 6; ++i) {
        r = length(z);
        if (r > 2.0) break;
        float theta = acos(clamp(z.z / max(r, CORE_EPS), -1.0, 1.0)) * power;
        float phi   = atan(z.y, z.x) * power;
        float zr    = pow(r, power);
        dr = pow(r, power - 1.0) * power * dr + 1.0;
        z  = zr * vec3(sin(theta) * cos(phi), sin(theta) * sin(phi), cos(theta)) + p;
    }
    return 0.5 * log(max(r, CORE_EPS)) * r / max(dr, CORE_EPS);
}
float sdf_menger(vec3 p, int it) {
    float d = sdf_box(p, vec3(1.0));
    float s = 1.0;
    for (int i = 0; i < it; ++i) {
        vec3 a = mod(p * s, 2.0) - 1.0;
        s *= 3.0;
        vec3 r = abs(1.0 - 3.0 * abs(a));
        float c = (min(max(r.x, r.y), min(max(r.y, r.z), max(r.z, r.x))) - 1.0) / s;
        d = max(d, c);
    }
    return d;
}

#endif // SDF_FRACTALS_GLSL_
