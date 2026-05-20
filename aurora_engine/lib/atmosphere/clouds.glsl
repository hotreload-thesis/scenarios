// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Volumetric-ish cloud layer (raymarched fbm density).

#ifndef ATMOSPHERE_CLOUDS_GLSL_
#define ATMOSPHERE_CLOUDS_GLSL_

#include "../noise/fbm.glsl"
#include "../noise/domain_warp.glsl"
#include "phase.glsl"

float atm_cloud_density(vec3 p) {
    float base = nz_warped_fbm3(p * 0.6, 5, 0.4);
    float coverage = 0.45;
    return core_saturate(base - coverage) / (1.0 - coverage);
}
vec4 atm_clouds(vec3 ro, vec3 rd, vec3 sunDir, float t) {
    vec3  col = vec3(0.0);
    float trans = 1.0;
    vec3  p   = ro + vec3(0.0, 0.0, 0.0);
    for (int i = 0; i < 8; ++i) {
        p += rd * 0.35;
        float dens = atm_cloud_density(p + vec3(0.0, 0.0, t * 0.05));
        if (dens > 0.0) {
            float ph = atm_hg_phase(dot(rd, sunDir), 0.4);
            vec3  c  = mix(vec3(0.4, 0.45, 0.55), vec3(1.0), 0.5 + 0.5 * ph);
            col   += trans * dens * c * 0.25;
            trans *= exp(-dens * 0.6);
        }
    }
    return vec4(col, 1.0 - trans);
}

#endif // ATMOSPHERE_CLOUDS_GLSL_
