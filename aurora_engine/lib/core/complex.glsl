// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Complex-number arithmetic (used by the fractal SDFs).

#ifndef CORE_COMPLEX_GLSL_
#define CORE_COMPLEX_GLSL_

#include "constants.glsl"

vec2 core_cmul(vec2 a, vec2 b) { return vec2(a.x * b.x - a.y * b.y, a.x * b.y + a.y * b.x); }
vec2 core_cdiv(vec2 a, vec2 b) {
    float d = max(dot(b, b), CORE_EPS);
    return vec2(dot(a, b), a.y * b.x - a.x * b.y) / d;
}
vec2 core_cexp(vec2 z) { return exp(z.x) * vec2(cos(z.y), sin(z.y)); }
vec2 core_clog(vec2 z) { return vec2(log(max(length(z), CORE_EPS)), atan(z.y, z.x)); }
vec2 core_cpow(vec2 z, float n) {
    float r = pow(max(length(z), CORE_EPS), n);
    float a = atan(z.y, z.x) * n;
    return r * vec2(cos(a), sin(a));
}

#endif // CORE_COMPLEX_GLSL_
