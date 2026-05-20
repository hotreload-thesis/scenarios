#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// aurora_planets — slot 0 (top-left tile): rocky red planet.
//
// Includes (per multi-pso-visual.md):
//   common/*       — shared by all 4 frags → editing any of these rebuilds 4 PSOs
//   pair_a/style   — shared with planet_1  → editing rebuilds 2 PSOs (slots 0,1)
//   planets/p0/*   — private to this frag  → editing rebuilds 1 PSO  (slot 0)

#include "common/noise.glsl"
#include "common/camera.glsl"
#include "common/lighting.glsl"
#include "common/sky.glsl"
#include "common/post.glsl"

#include "pair_a/style.glsl"

#include "planets/p0/sdf.glsl"
#include "planets/p0/material.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants { float time; } pc;

float planet_sdf(vec3 p) { return p0_sdf(p, pc.time); }

#include "common/raymarch.glsl"

void main() {
    vec2 ndc = fragUV * 2.0 - 1.0;
    vec3 ro, rd;
    cam_orbit(ndc, pc.time * 0.3, ro, rd);

    float dist; vec3 pHit, nHit;
    bool  hit = rm_trace(ro, rd, dist, pHit, nHit);

    vec3 col;
    if (hit) {
        Surface s = p0_material(pHit, nHit);
        col = light_shade(s, nHit, -rd, pair_a_lightDir(pc.time), pair_a_lightColor(pc.time));
    } else {
        col = sky_color(rd, pc.time);
    }
    col = pair_a_tint(col, pc.time);
    col = post_process(col, fragUV);

    outColor = vec4(mix(col, fragColor, 0.02), 1.0);
}
