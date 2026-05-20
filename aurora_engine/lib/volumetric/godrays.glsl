// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Screen-space-ish light shafts through the procedural shadow field.

#ifndef VOLUMETRIC_GODRAYS_GLSL_
#define VOLUMETRIC_GODRAYS_GLSL_

#include "../lighting/shadow.glsl"
#include "fog.glsl"

float vol_godrays(vec3 ro, vec3 rd, vec3 sunDir, float dist) {
    float acc = 0.0;
    float dt  = dist / 12.0;
    for (int i = 0; i < 12; ++i) {
        vec3 p = ro + rd * (float(i) + 0.5) * dt;
        acc += lit_shadow_sample(p) * vol_noise_fog(p, 0.0);
    }
    float ph = max(dot(rd, sunDir), 0.0);
    return acc / 12.0 * ph * ph;
}

#endif // VOLUMETRIC_GODRAYS_GLSL_
