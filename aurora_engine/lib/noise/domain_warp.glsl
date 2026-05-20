// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Domain warping for organic-looking noise fields.

#ifndef NOISE_DOMAIN_WARP_GLSL_
#define NOISE_DOMAIN_WARP_GLSL_

#include "fbm.glsl"
#include "perlin.glsl"

vec2 nz_warp2(vec2 p, float amt) {
    vec2 q = vec2(nz_fbm2(p, 4), nz_fbm2(p + vec2(5.2, 1.3), 4));
    return p + amt * q;
}
vec3 nz_warp3(vec3 p, float amt) {
    vec3 q = vec3(nz_fbm3(p,                       4),
                  nz_fbm3(p + vec3(7.7, 2.1, 9.3), 4),
                  nz_fbm3(p + vec3(1.1, 8.2, 3.4), 4));
    return p + amt * q;
}
float nz_warped_fbm3(vec3 p, int oct, float amt) { return nz_fbm3(nz_warp3(p, amt), oct); }

#endif // NOISE_DOMAIN_WARP_GLSL_
