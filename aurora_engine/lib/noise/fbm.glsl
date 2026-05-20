// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Fractal sums: fbm, ridged, turbulence, cellular.

#ifndef NOISE_FBM_GLSL_
#define NOISE_FBM_GLSL_

#include "perlin.glsl"
#include "simplex.glsl"
#include "worley.glsl"

float nz_fbm2(vec2 p, int oct) {
    float a = 0.5, s = 0.0;
    mat2 m = mat2(1.6, 1.2, -1.2, 1.6);
    for (int i = 0; i < oct; ++i) { s += a * nz_perlin2(p); p = m * p; a *= 0.5; }
    return s;
}
float nz_fbm3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { s += a * nz_perlin3(p); p *= 2.02; a *= 0.5; }
    return s;
}
float nz_ridged3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { float n = 1.0 - abs(nz_simplex3(p)); s += a * n * n; p *= 2.07; a *= 0.5; }
    return s;
}
float nz_turbulence3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { s += a * abs(nz_simplex3(p)); p *= 2.03; a *= 0.5; }
    return s;
}
float nz_cellular_fbm3(vec3 p, int oct) {
    float a = 0.5, s = 0.0;
    for (int i = 0; i < oct; ++i) { s += a * nz_worley3(p); p *= 2.0; a *= 0.5; }
    return s;
}

#endif // NOISE_FBM_GLSL_
