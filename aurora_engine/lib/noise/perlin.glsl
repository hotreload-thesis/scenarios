// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Gradient (Perlin) noise on the hashed gradient grid. Output ~[-1,1].

#ifndef NOISE_PERLIN_GLSL_
#define NOISE_PERLIN_GLSL_

#include "gradient.glsl"
#include "../core/math.glsl"

float nz_perlin2(vec2 p) {
    vec2 i = floor(p), f = fract(p);
    vec2 u = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);
    float a = dot(nz_grad2(i + vec2(0, 0)), f - vec2(0, 0));
    float b = dot(nz_grad2(i + vec2(1, 0)), f - vec2(1, 0));
    float c = dot(nz_grad2(i + vec2(0, 1)), f - vec2(0, 1));
    float d = dot(nz_grad2(i + vec2(1, 1)), f - vec2(1, 1));
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y) * CORE_SQRT2;
}
float nz_perlin3(vec3 p) {
    vec3 i = floor(p), f = fract(p);
    vec3 u = f * f * f * (f * (f * 6.0 - 15.0) + 10.0);
    float n = mix(
        mix(mix(dot(nz_grad3(i + vec3(0,0,0)), f - vec3(0,0,0)),
                dot(nz_grad3(i + vec3(1,0,0)), f - vec3(1,0,0)), u.x),
            mix(dot(nz_grad3(i + vec3(0,1,0)), f - vec3(0,1,0)),
                dot(nz_grad3(i + vec3(1,1,0)), f - vec3(1,1,0)), u.x), u.y),
        mix(mix(dot(nz_grad3(i + vec3(0,0,1)), f - vec3(0,0,1)),
                dot(nz_grad3(i + vec3(1,0,1)), f - vec3(1,0,1)), u.x),
            mix(dot(nz_grad3(i + vec3(0,1,1)), f - vec3(0,1,1)),
                dot(nz_grad3(i + vec3(1,1,1)), f - vec3(1,1,1)), u.x), u.y), u.z);
    return n * 1.1547;
}

#endif // NOISE_PERLIN_GLSL_
