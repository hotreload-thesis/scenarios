#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "common.glsl"
#include "r1.glsl"
#include "r2.glsl"
#include "r3.glsl"
#include "r4.glsl"
#include "r5.glsl"
#include "r6.glsl"
#include "r7.glsl"
#include "r8.glsl"
#include "r9.glsl"
#include "r10.glsl"
#include "r11.glsl"
#include "r12.glsl"
#include "r13.glsl"
#include "r14.glsl"
#include "r15.glsl"
#include "r16.glsl"
#include "r17.glsl"
#include "r18.glsl"
#include "r19.glsl"
#include "r20.glsl"
#include "r21.glsl"
#include "r22.glsl"
#include "r23.glsl"
#include "r24.glsl"
#include "r25.glsl"
#include "r26.glsl"
#include "r27.glsl"
#include "r28.glsl"
#include "r29.glsl"
#include "r30.glsl"
#include "r31.glsl"
#include "r32.glsl"
#include "r33.glsl"
#include "r34.glsl"
#include "r35.glsl"
#include "r36.glsl"
#include "r37.glsl"
#include "r38.glsl"
#include "r39.glsl"
#include "r40.glsl"
#include "r41.glsl"
#include "r42.glsl"
#include "r43.glsl"
#include "r44.glsl"
#include "r45.glsl"
#include "r46.glsl"
#include "r47.glsl"
#include "r48.glsl"
#include "r49.glsl"

layout(location = 0) in vec2 fragUV;
layout(location = 1) in vec3 fragColor;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

void main() {
    vec3 sum = vec3(0.0);
    sum += effect_r1(fragUV, pc.time);
    sum += effect_r2(fragUV, pc.time);
    sum += effect_r3(fragUV, pc.time);
    sum += effect_r4(fragUV, pc.time);
    sum += effect_r5(fragUV, pc.time);
    sum += effect_r6(fragUV, pc.time);
    sum += effect_r7(fragUV, pc.time);
    sum += effect_r8(fragUV, pc.time);
    sum += effect_r9(fragUV, pc.time);
    sum += effect_r10(fragUV, pc.time);
    sum += effect_r11(fragUV, pc.time);
    sum += effect_r12(fragUV, pc.time);
    sum += effect_r13(fragUV, pc.time);
    sum += effect_r14(fragUV, pc.time);
    sum += effect_r15(fragUV, pc.time);
    sum += effect_r16(fragUV, pc.time);
    sum += effect_r17(fragUV, pc.time);
    sum += effect_r18(fragUV, pc.time);
    sum += effect_r19(fragUV, pc.time);
    sum += effect_r20(fragUV, pc.time);
    sum += effect_r21(fragUV, pc.time);
    sum += effect_r22(fragUV, pc.time);
    sum += effect_r23(fragUV, pc.time);
    sum += effect_r24(fragUV, pc.time);
    sum += effect_r25(fragUV, pc.time);
    sum += effect_r26(fragUV, pc.time);
    sum += effect_r27(fragUV, pc.time);
    sum += effect_r28(fragUV, pc.time);
    sum += effect_r29(fragUV, pc.time);
    sum += effect_r30(fragUV, pc.time);
    sum += effect_r31(fragUV, pc.time);
    sum += effect_r32(fragUV, pc.time);
    sum += effect_r33(fragUV, pc.time);
    sum += effect_r34(fragUV, pc.time);
    sum += effect_r35(fragUV, pc.time);
    sum += effect_r36(fragUV, pc.time);
    sum += effect_r37(fragUV, pc.time);
    sum += effect_r38(fragUV, pc.time);
    sum += effect_r39(fragUV, pc.time);
    sum += effect_r40(fragUV, pc.time);
    sum += effect_r41(fragUV, pc.time);
    sum += effect_r42(fragUV, pc.time);
    sum += effect_r43(fragUV, pc.time);
    sum += effect_r44(fragUV, pc.time);
    sum += effect_r45(fragUV, pc.time);
    sum += effect_r46(fragUV, pc.time);
    sum += effect_r47(fragUV, pc.time);
    sum += effect_r48(fragUV, pc.time);
    sum += effect_r49(fragUV, pc.time);
    sum *= 1.0 / 6.0;
    sum = mix(fragColor * 0.05, sum, 0.95);
    outColor = vec4(sum * diamond_common(0.5), 1.0);
}
