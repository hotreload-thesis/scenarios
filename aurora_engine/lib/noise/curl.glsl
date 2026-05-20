// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Divergence-free curl noise (for the aurora streamers).

#ifndef NOISE_CURL_GLSL_
#define NOISE_CURL_GLSL_

#include "perlin.glsl"
#include "../core/math.glsl"

vec3 nz_curl3(vec3 p) {
    const float e = 0.1;
    vec3 dx = vec3(e, 0.0, 0.0), dy = vec3(0.0, e, 0.0), dz = vec3(0.0, 0.0, e);
    vec3 grad = vec3(nz_perlin3(p + dx) - nz_perlin3(p - dx),
                     nz_perlin3(p + dy) - nz_perlin3(p - dy),
                     nz_perlin3(p + dz) - nz_perlin3(p - dz)) / (2.0 * e);
    return core_safe_normalize(vec3(grad.y - grad.z, grad.z - grad.x, grad.x - grad.y));
}

#endif // NOISE_CURL_GLSL_
