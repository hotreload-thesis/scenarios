// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Procedural starfield (twinkling by hashed cells).

#ifndef ATMOSPHERE_STARS_GLSL_
#define ATMOSPHERE_STARS_GLSL_

#include "../noise/hash.glsl"
#include "../color/blackbody.glsl"

vec3 atm_starfield(vec3 rayDir, float t) {
    vec3  cell = floor(rayDir * 200.0);
    float h    = nz_hash31(cell);
    if (h < 0.995) return vec3(0.0);
    float twk  = 0.6 + 0.4 * sin(t * 3.0 + h * 100.0);
    float temp = mix(3000.0, 9000.0, nz_hash11(h));
    return col_blackbody(temp) * twk * 1.5 * smoothstep(0.0, 0.1, rayDir.y);
}

#endif // ATMOSPHERE_STARS_GLSL_
