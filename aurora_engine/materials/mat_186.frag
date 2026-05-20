#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// aurora_engine — material permutation root #186 (family "malachite").
//
// One of 256 sibling root shaders. It reuses a slice of the engine library
// (lib/brdf, lib/noise, lib/color) plus this material's family base and its
// private detail chain. Editing this material's private leaf
// (materials/families/malachite/m186/detail_micro.glsl) invalidates only THIS root.

#include "families/malachite/m186/material.glsl"
#include "../lib/lighting/punctual.glsl"
#include "../lib/lighting/ibl.glsl"
#include "../lib/color/grading.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    vec3 p = vec3(fragUV * 2.0 - 1.0, 0.0);
    vec3 n = vec3(0.0, 0.0, 1.0);
    vec3 v = vec3(0.0, 0.0, 1.0);
    vec3 lightDir = normalize(vec3(sin(pc.time) * 0.5, -0.4, -0.7));

    BrdfSurface s = malachite_10_material(p, n);

    vec3 col  = lit_directional(s, n, v, lightDir, vec3(2.5));
    col      += lit_ibl_diffuse(n, s.albedo) * 0.4;
    col      += lit_ibl_specular(n, v, mix(s.f0, s.albedo, s.metallic), s.roughness);
    col       = col_grade_cinematic(col);

    outColor = vec4(mix(col, fragColor, 0.03), 1.0);
}
