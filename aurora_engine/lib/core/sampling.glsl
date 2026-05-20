// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Low-discrepancy sampling helpers (Hammersley / concentric disk).

#ifndef CORE_SAMPLING_GLSL_
#define CORE_SAMPLING_GLSL_

#include "math.glsl"
#include "constants.glsl"

float core_radical_inverse_vdc(uint bits) {
    bits = (bits << 16u) | (bits >> 16u);
    bits = ((bits & 0x55555555u) << 1u) | ((bits & 0xAAAAAAAAu) >> 1u);
    bits = ((bits & 0x33333333u) << 2u) | ((bits & 0xCCCCCCCCu) >> 2u);
    bits = ((bits & 0x0F0F0F0Fu) << 4u) | ((bits & 0xF0F0F0F0u) >> 4u);
    bits = ((bits & 0x00FF00FFu) << 8u) | ((bits & 0xFF00FF00u) >> 8u);
    return float(bits) * 2.3283064365386963e-10;
}
vec2 core_hammersley(uint i, uint n) {
    return vec2(float(i) / float(max(n, 1u)), core_radical_inverse_vdc(i));
}
vec2 core_concentric_disk(vec2 u) {
    vec2 o = 2.0 * u - 1.0;
    if (o.x == 0.0 && o.y == 0.0) return vec2(0.0);
    float r, phi;
    if (abs(o.x) > abs(o.y)) { r = o.x; phi = CORE_PI * 0.25 * (o.y / o.x); }
    else                     { r = o.y; phi = CORE_HALF_PI - CORE_PI * 0.25 * (o.x / o.y); }
    return r * vec2(cos(phi), sin(phi));
}
vec3 core_cosine_hemisphere(vec2 u) {
    vec2 d = core_concentric_disk(u);
    return vec3(d, sqrt(max(0.0, 1.0 - dot(d, d))));
}

#endif // CORE_SAMPLING_GLSL_
