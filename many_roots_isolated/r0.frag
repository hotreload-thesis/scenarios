#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "priv0.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    float v = priv_r0(fragUV.x);
    outColor = vec4(fragUV, 0.5 + 0.5 * sin(pc.time + v), 1.0);
}
