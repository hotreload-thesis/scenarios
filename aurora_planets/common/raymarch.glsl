// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef COMMON_RAYMARCH_GLSL_
#define COMMON_RAYMARCH_GLSL_

// Shared sphere tracer used by all 4 planets. Editing this rebuilds 4/4 PSOs.
//
// The per-planet SDF must be provided as a function called `planet_sdf(vec3)`,
// defined in the including fragment shader BEFORE this header is pulled in.
// We forward-declare it so the rest of the file compiles cleanly.

float planet_sdf(vec3 p);

vec3 rm_normal(vec3 p) {
    const vec2 e = vec2(1.0, -1.0) * 5.0e-3;
    return normalize(
        e.xyy * planet_sdf(p + e.xyy) + e.yyx * planet_sdf(p + e.yyx) +
        e.yxy * planet_sdf(p + e.yxy) + e.xxx * planet_sdf(p + e.xxx));
}

bool rm_trace(vec3 ro, vec3 rd, out float tHit, out vec3 pHit, out vec3 nHit) {
    float t = 0.0;
    for (int i = 0; i < 96; ++i) {
        vec3  p = ro + rd * t;
        float d = planet_sdf(p);
        if (d < 1.0e-3) {
            tHit = t;
            pHit = p;
            nHit = rm_normal(p);
            return true;
        }
        t += max(d, 1.0e-3);
        if (t > 20.0) break;
    }
    tHit = t;
    pHit = ro + rd * t;
    nHit = -rd;
    return false;
}

#endif
