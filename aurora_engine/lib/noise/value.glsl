// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Bilinear / trilinear value noise. Output ~[-1,1].

#ifndef NOISE_VALUE_GLSL_
#define NOISE_VALUE_GLSL_

#include "hash.glsl"
#include "../core/math.glsl"

float nz_value2(vec2 p) {
    vec2 i = floor(p), f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float a = nz_hash21(i),               b = nz_hash21(i + vec2(1, 0));
    float c = nz_hash21(i + vec2(0, 1)),  d = nz_hash21(i + vec2(1, 1));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y) * 2.0 - 1.0;
}
float nz_value3(vec3 p) {
    vec3 i = floor(p), f = fract(p);
    vec3 u = f * f * (3.0 - 2.0 * f);
    float n000 = nz_hash31(i),               n100 = nz_hash31(i + vec3(1, 0, 0));
    float n010 = nz_hash31(i + vec3(0, 1, 0)), n110 = nz_hash31(i + vec3(1, 1, 0));
    float n001 = nz_hash31(i + vec3(0, 0, 1)), n101 = nz_hash31(i + vec3(1, 0, 1));
    float n011 = nz_hash31(i + vec3(0, 1, 1)), n111 = nz_hash31(i + vec3(1, 1, 1));
    return mix(mix(mix(n000, n100, u.x), mix(n010, n110, u.x), u.y),
               mix(mix(n001, n101, u.x), mix(n011, n111, u.x), u.y), u.z) * 2.0 - 1.0;
}

#endif // NOISE_VALUE_GLSL_
