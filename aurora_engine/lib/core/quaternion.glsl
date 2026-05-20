// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Unit-quaternion rotations.

#ifndef CORE_QUATERNION_GLSL_
#define CORE_QUATERNION_GLSL_

#include "math.glsl"

vec4 core_quat_axis_angle(vec3 axis, float angle) {
    float h = 0.5 * angle;
    return vec4(core_safe_normalize(axis) * sin(h), cos(h));
}
vec4 core_quat_mul(vec4 a, vec4 b) {
    return vec4(a.w * b.xyz + b.w * a.xyz + cross(a.xyz, b.xyz),
                a.w * b.w - dot(a.xyz, b.xyz));
}
vec3 core_quat_rotate(vec4 q, vec3 v) {
    return v + 2.0 * cross(q.xyz, cross(q.xyz, v) + q.w * v);
}

#endif // CORE_QUATERNION_GLSL_
