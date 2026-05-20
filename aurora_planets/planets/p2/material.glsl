// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET2_MATERIAL_GLSL_
#define PLANET2_MATERIAL_GLSL_

// Private to planet_2 only. Editing this rebuilds 1/4 PSOs.
// Emerald-jade body with faint self-glow.

#include "../../common/noise.glsl"
#include "../../common/lighting.glsl"

Surface p2_material(vec3 pHit, vec3 nHit) {
    Surface s;
    float v = n_value3(pHit * 5.0);
    s.albedo    = mix(vec3(0.08, 0.45, 0.30), vec3(0.20, 0.65, 0.48), v);
    s.roughness = 0.25;
    s.metallic  = 0.10;
    s.emissive  = vec3(0.02, 0.10, 0.06) * v;
    return s;
}

#endif
