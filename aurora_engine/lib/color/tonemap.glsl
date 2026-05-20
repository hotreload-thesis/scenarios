// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// HDR -> LDR operators (Reinhard / ACES / Uncharted2 / AgX-ish).

#ifndef COLOR_TONEMAP_GLSL_
#define COLOR_TONEMAP_GLSL_

#include "spaces.glsl"

vec3 col_tonemap_reinhard(vec3 c) { return c / (1.0 + c); }
vec3 col_tonemap_aces(vec3 x) {
    const float a = 2.51, b = 0.03, c = 2.43, d = 0.59, e = 0.14;
    return core_saturate((x * (a * x + b)) / (x * (c * x + d) + e));
}
vec3 col_tonemap_uncharted2(vec3 x) {
    const float A = 0.15, B = 0.50, C = 0.10, D = 0.20, E = 0.02, F = 0.30, W = 11.2;
    vec3  cur = ((x * (A * x + C * B) + D * E) / (x * (A * x + B) + D * F)) - E / F;
    float wht = (((W * (A * W + C * B) + D * E) / (W * (A * W + B) + D * F)) - E / F);
    return cur / max(wht, CORE_EPS);
}
vec3 col_tonemap_agx(vec3 c) {
    c = max(c, vec3(0.0));
    return col_linear_to_srgb(c / (c + 0.155) * 1.019);
}

#endif // COLOR_TONEMAP_GLSL_
