// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Lateral chromatic aberration (per-channel UV offset toward the edge).

#ifndef POST_CHROMATIC_GLSL_
#define POST_CHROMATIC_GLSL_

#include "../color/spaces.glsl"

vec3 post_chromatic_offsets(vec2 uv, float amt) {
    vec2 dir = uv - 0.5;
    float r = dot(dir, dir);
    return vec3(-amt, 0.0, amt) * r;   // red/green/blue radial shifts
}
vec3 post_chromatic_apply(vec3 sceneR, vec3 sceneG, vec3 sceneB) {
    return vec3(sceneR.r, sceneG.g, sceneB.b);
}

#endif // POST_CHROMATIC_GLSL_
