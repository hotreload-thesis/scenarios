// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Aurora streamers advected by curl noise.

#ifndef ATMOSPHERE_AURORA_GLSL_
#define ATMOSPHERE_AURORA_GLSL_

#include "../noise/curl.glsl"
#include "../noise/fbm.glsl"
#include "../color/blackbody.glsl"

vec3 atm_aurora(vec3 rayDir, float t) {
    if (rayDir.y < 0.05) return vec3(0.0);
    vec3  p  = rayDir * 4.0 + vec3(0.0, 0.0, t * 0.2);
    vec3  fl = nz_curl3(p);
    float band = nz_fbm3(p * 1.5 + fl, 4);
    float curtain = smoothstep(0.1, 0.6, abs(band)) * smoothstep(0.05, 0.4, rayDir.y);
    vec3  green = vec3(0.1, 1.0, 0.4);
    vec3  pink  = col_blackbody(2200.0);
    return curtain * mix(green, pink, core_saturate(band * 0.5 + 0.5)) * 0.6;
}

#endif // ATMOSPHERE_AURORA_GLSL_
