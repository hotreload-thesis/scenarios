#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// aurora_engine — hero shader, vertex stage.
// Uses the geometry/ helpers (procedural spin + displacement + waves), which
// transitively pull in core/ and noise/. The fullscreen quad is just passed
// through to the fragment stage; the displacement maths runs so the geometry
// library is genuinely exercised.

#include "lib/geometry/transforms.glsl"
#include "lib/geometry/displacement.glsl"
#include "lib/geometry/wave.glsl"

layout(location = 0) in vec2 inPosition;
layout(location = 1) in vec3 inColor;

layout(location = 0) out vec2 fragUV;
layout(location = 1) out vec3 fragColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    vec3 p  = vec3(inPosition, 0.0);
    vec3 n  = geo_object_normal(vec3(inPosition, 1.0));
    p       = geo_spin(p, pc.time * 0.0);                    // identity at amp 0, keeps the call alive
    p       = geo_displace(p, n, 0.0, 3.0, pc.time);
    p       = geo_gerstner(p, vec2(1.0, 0.3), 0.0, 1.2, 1.0, pc.time);

    gl_Position = vec4(p.xy, 0.0, 1.0);
    fragUV      = inPosition * 0.5 + 0.5;
    fragColor   = inColor;
}
