#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// aurora_engine — hero shader, fragment stage.
//
// This is the "real big beautiful shader": it includes lib/_engine.glsl (the
// whole engine library — PBR BRDF lobes, analytic IBL/GI, atmospheric
// scattering, clouds, aurora, starfield, SDF raymarching, volumetrics, and a
// full post pipeline) and renders a procedurally-lit body via scene_render().
//
// Every module under lib/ is compiled in through _engine.glsl, so launching
// this scenario from the app exercises the entire dependency graph.

#include "lib/_engine.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    vec3 col = scene_render(fragUV, pc.time);
    col = mix(col, fragColor, 0.02);          // faint tint from the vertex colour
    outColor = vec4(col, 1.0);
}
