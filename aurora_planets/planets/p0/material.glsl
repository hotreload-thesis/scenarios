// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET0_MATERIAL_GLSL_
#define PLANET0_MATERIAL_GLSL_

// Private to planet_0 only. Editing this rebuilds 1/4 PSOs.
// Reddish-rocky surface, slight roughness variation from noise.

#include "../../common/noise.glsl"
#include "../../common/lighting.glsl"

Surface p0_material(vec3 pHit, vec3 nHit) {
    Surface s;
    float v = n_fbm(pHit * 4.0);
    s.albedo    = mix(vec3(0.55, 0.25, 0.18), vec3(0.78, 0.55, 0.38), v);
    s.roughness = clamp(0.55 + 0.30 * v, 0.1, 0.95);
    s.metallic  = 0.05;
    s.emissive  = vec3(0.0);
    return s;
}

#endif
