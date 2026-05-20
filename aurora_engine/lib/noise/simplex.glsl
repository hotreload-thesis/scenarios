// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Compact 2D simplex noise (IQ). 3D variant blends three planes.

#ifndef NOISE_SIMPLEX_GLSL_
#define NOISE_SIMPLEX_GLSL_

#include "gradient.glsl"

float nz_simplex2(vec2 p) {
    const float K1 = 0.366025404; // (sqrt(3)-1)/2
    const float K2 = 0.211324865; // (3-sqrt(3))/6
    vec2 i = floor(p + (p.x + p.y) * K1);
    vec2 a = p - i + (i.x + i.y) * K2;
    float m = step(a.y, a.x);
    vec2 o = vec2(m, 1.0 - m);
    vec2 b = a - o + K2;
    vec2 c = a - 1.0 + 2.0 * K2;
    vec3 h = max(0.5 - vec3(dot(a, a), dot(b, b), dot(c, c)), 0.0);
    vec3 n = h * h * h * h * vec3(dot(a, nz_grad2(i)),
                                  dot(b, nz_grad2(i + o)),
                                  dot(c, nz_grad2(i + 1.0)));
    return dot(n, vec3(70.0));
}
float nz_simplex3(vec3 p) {
    return (nz_simplex2(p.xy) + nz_simplex2(p.yz) + nz_simplex2(p.zx)) * (1.0 / 3.0);
}

#endif // NOISE_SIMPLEX_GLSL_
