#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "l1_0.glsl"
#include "l1_1.glsl"
#include "l1_2.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    float v = wide_l1_0(fragUV, pc.time)
            + wide_l1_1(fragUV, pc.time)
            + wide_l1_2(fragUV, pc.time);
    outColor = vec4(vec3(0.5 + v), 1.0);
}
