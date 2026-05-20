// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Top-level frame composition: camera -> raymarch -> shade/sky -> volumetrics -> post.

#ifndef SCENE_RENDER_GLSL_
#define SCENE_RENDER_GLSL_

#include "terrain.glsl"
#include "atmosphere_pass.glsl"
#include "lighting_pass.glsl"
#include "post_pass.glsl"
#include "../camera/orbit.glsl"
#include "../core/coordinate.glsl"

vec3 scene_render(vec2 uv, float t) {
    vec2 ndc = uv * 2.0 - 1.0;

    vec3 ro, rd;
    cam_orbit(ndc, t * 0.1, ro, rd);

    float dist; vec3 pHit, nHit;
    bool hit = scene_trace_planet(ro, rd, dist, pHit, nHit);

    vec3 color;
    if (hit) {
        BrdfSurface surf = scene_planet_material(pHit, nHit);
        color = scene_shade(surf, pHit, nHit, -rd, t);
    } else {
        color = scene_sky_color(rd, t);
    }

    color = scene_apply_volumetrics(color, ro, rd, hit ? dist : 48.0, t);
    color = scene_post(color, uv, t);
    return color;
}

#endif // SCENE_RENDER_GLSL_
