// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Worley / cellular noise (nearest feature-point distance).

#ifndef NOISE_WORLEY_GLSL_
#define NOISE_WORLEY_GLSL_

#include "hash.glsl"
#include "../core/math.glsl"

float nz_worley2(vec2 p) {
    vec2 n = floor(p), f = fract(p);
    float d = 1.0;
    for (int j = -1; j <= 1; ++j)
    for (int i = -1; i <= 1; ++i) {
        vec2 g = vec2(float(i), float(j));
        vec2 r = g + nz_hash22(n + g) - f;
        d = min(d, dot(r, r));
    }
    return sqrt(d);
}
float nz_worley3(vec3 p) {
    vec3 n = floor(p), f = fract(p);
    float d = 1.0;
    for (int k = -1; k <= 1; ++k)
    for (int j = -1; j <= 1; ++j)
    for (int i = -1; i <= 1; ++i) {
        vec3 g = vec3(float(i), float(j), float(k));
        vec3 r = g + nz_hash33(n + g) - f;
        d = min(d, dot(r, r));
    }
    return sqrt(d);
}

#endif // NOISE_WORLEY_GLSL_
