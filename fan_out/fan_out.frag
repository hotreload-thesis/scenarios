#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "h0.glsl"
#include "h1.glsl"
#include "h2.glsl"
#include "h3.glsl"
#include "h4.glsl"
#include "h5.glsl"
#include "h6.glsl"
#include "h7.glsl"
#include "h8.glsl"
#include "h9.glsl"
#include "h10.glsl"
#include "h11.glsl"
#include "h12.glsl"
#include "h13.glsl"
#include "h14.glsl"
#include "h15.glsl"
#include "h16.glsl"
#include "h17.glsl"
#include "h18.glsl"
#include "h19.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    float v = 0.0;
    v += fan_h0(fragUV, pc.time);
    v += fan_h1(fragUV, pc.time);
    v += fan_h2(fragUV, pc.time);
    v += fan_h3(fragUV, pc.time);
    v += fan_h4(fragUV, pc.time);
    v += fan_h5(fragUV, pc.time);
    v += fan_h6(fragUV, pc.time);
    v += fan_h7(fragUV, pc.time);
    v += fan_h8(fragUV, pc.time);
    v += fan_h9(fragUV, pc.time);
    v += fan_h10(fragUV, pc.time);
    v += fan_h11(fragUV, pc.time);
    v += fan_h12(fragUV, pc.time);
    v += fan_h13(fragUV, pc.time);
    v += fan_h14(fragUV, pc.time);
    v += fan_h15(fragUV, pc.time);
    v += fan_h16(fragUV, pc.time);
    v += fan_h17(fragUV, pc.time);
    v += fan_h18(fragUV, pc.time);
    v += fan_h19(fragUV, pc.time);
    outColor = vec4(vec3(0.5 + v), 1.0);
}
