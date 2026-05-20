// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Bloom threshold + cheap separable-ish blur combine.

#ifndef POST_BLOOM_GLSL_
#define POST_BLOOM_GLSL_

#include "../color/spaces.glsl"

vec3 post_bloom_threshold(vec3 c, float knee) {
    float l  = core_luminance(c);
    float t  = max(l - knee, 0.0) / max(l, CORE_EPS);
    return c * t;
}
vec3 post_bloom_combine(vec3 scene, vec3 bloom, float intensity) { return scene + bloom * intensity; }

#endif // POST_BLOOM_GLSL_
