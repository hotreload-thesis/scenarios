// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef COMMON_NOISE_GLSL_
#define COMMON_NOISE_GLSL_

// Shared by all 4 planets. Editing this rebuilds 4/4 PSOs.

float n_hash11(float x) { return fract(sin(x * 91.345) * 47453.0); }
float n_hash31(vec3 p)  { return fract(sin(dot(p, vec3(12.989, 78.233, 37.719))) * 43758.5); }

float n_value3(vec3 p) {
    vec3 i = floor(p), f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = mix(n_hash31(i + vec3(0,0,0)), n_hash31(i + vec3(1,0,0)), f.x);
    float b = mix(n_hash31(i + vec3(0,1,0)), n_hash31(i + vec3(1,1,0)), f.x);
    float c = mix(n_hash31(i + vec3(0,0,1)), n_hash31(i + vec3(1,0,1)), f.x);
    float d = mix(n_hash31(i + vec3(0,1,1)), n_hash31(i + vec3(1,1,1)), f.x);
    return mix(mix(a, b, f.y), mix(c, d, f.y), f.z);
}

float n_fbm(vec3 p) {
    float v = 0.0, a = 0.5;
    for (int i = 0; i < 5; ++i) { v += a * n_value3(p); p *= 2.03; a *= 0.5; }
    return v;
}

#endif
