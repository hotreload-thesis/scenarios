// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Small scalar / vector helpers used everywhere.

#ifndef CORE_MATH_GLSL_
#define CORE_MATH_GLSL_

#include "constants.glsl"

float core_saturate(float x) { return clamp(x, 0.0, 1.0); }
vec2  core_saturate(vec2  v) { return clamp(v, 0.0, 1.0); }
vec3  core_saturate(vec3  v) { return clamp(v, 0.0, 1.0); }
float core_remap(float x, float a, float b, float c, float d) {
    return c + (d - c) * (x - a) / (b - a);
}
float core_pow5(float x) { float x2 = x * x; return x2 * x2 * x; }
float core_max3(vec3 v)  { return max(v.x, max(v.y, v.z)); }
float core_min3(vec3 v)  { return min(v.x, min(v.y, v.z)); }
float core_luminance(vec3 c) { return dot(c, vec3(0.2126, 0.7152, 0.0722)); }
mat2  core_rot2(float a) { float s = sin(a), c = cos(a); return mat2(c, -s, s, c); }
vec3  core_safe_normalize(vec3 v) {
    float l = length(v);
    return l > CORE_EPS ? v / l : vec3(0.0, 0.0, 1.0);
}
float core_smooth_min(float a, float b, float k) {
    float h = core_saturate(0.5 + 0.5 * (b - a) / max(k, CORE_EPS));
    return mix(b, a, h) - k * h * (1.0 - h);
}

#endif // CORE_MATH_GLSL_
