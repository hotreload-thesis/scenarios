#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// aurora_planets — slot 3 (bottom-right tile): lavender crystal cluster.

#include "common/noise.glsl"
#include "common/camera.glsl"
#include "common/lighting.glsl"
#include "common/sky.glsl"
#include "common/post.glsl"

#include "pair_b/style.glsl"

#include "planets/p3/sdf.glsl"
#include "planets/p3/material.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants { float time; } pc;

float planet_sdf(vec3 p) { return p3_sdf(p, pc.time); }

#include "common/raymarch.glsl"

void main() {
    vec2 ndc = fragUV * 2.0 - 1.0;
    vec3 ro, rd;
    cam_orbit(ndc, pc.time * 0.4, ro, rd);

    float dist; vec3 pHit, nHit;
    bool  hit = rm_trace(ro, rd, dist, pHit, nHit);

    vec3 col;
    if (hit) {
        Surface s = p3_material(pHit, nHit);
        col = light_shade(s, nHit, -rd, pair_b_lightDir(pc.time), pair_b_lightColor(pc.time));
    } else {
        col = sky_color(rd, pc.time);
    }
    col = pair_b_tint(col, pc.time);
    col = post_process(col, fragUV);

    outColor = vec4(mix(col, fragColor, 0.02), 1.0);
}
