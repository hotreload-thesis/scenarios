#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "shared.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    float v = noop_shared_wave(fragUV, pc.time + 3.0);
    outColor = vec4(noop_shared_tint(v) * 1.30, 1.0);
}
