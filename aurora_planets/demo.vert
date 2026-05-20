#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// aurora_planets — single vertex stage shared by all 4 planet fragment shaders.
// Pure pass-through of a fullscreen quad; per-planet shaping happens in frag.

layout(location = 0) in vec2 inPosition;
layout(location = 1) in vec3 inColor;

layout(location = 0) out vec2 fragUV;
layout(location = 1) out vec3 fragColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    gl_Position = vec4(inPosition, 0.0, 1.0);
    fragUV      = inPosition * 0.5 + 0.5;
    fragColor   = inColor;
}
