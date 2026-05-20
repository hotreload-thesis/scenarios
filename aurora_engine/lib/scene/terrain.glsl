// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Trace the procedural body and resolve its surface material.

#ifndef SCENE_TERRAIN_GLSL_
#define SCENE_TERRAIN_GLSL_

#include "../sdf/raymarch.glsl"
#include "material_library.glsl"
#include "../noise/value.glsl"

bool scene_trace_planet(vec3 ro, vec3 rd, out float dist, out vec3 pHit, out vec3 nHit) {
    bool hit = sdf_raymarch(ro, rd, dist, pHit);
    nHit = hit ? sdf_normal(pHit) : -rd;
    return hit;
}
BrdfSurface scene_planet_material(vec3 pHit, vec3 nHit) {
    BrdfSurface s = scene_blend_material(pHit, nHit);
    // micro-variation from value noise so neighbouring texels differ
    s.roughness = clamp(s.roughness + 0.05 * nz_value3(pHit * 16.0), 0.03, 0.98);
    return s;
}

#endif // SCENE_TERRAIN_GLSL_
