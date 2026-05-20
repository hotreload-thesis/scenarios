// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Lens distortion + a cheap procedural lens flare.

#ifndef POST_LENS_GLSL_
#define POST_LENS_GLSL_

#include "../core/math.glsl"

vec2 post_lens_distort(vec2 uv, float k) {
    vec2 c = uv - 0.5;
    float r2 = dot(c, c);
    return 0.5 + c * (1.0 + k * r2);
}
vec3 post_lens_flare(vec2 uv, vec2 sunUV, vec3 tint) {
    vec3 flare = vec3(0.0);
    for (int i = 1; i <= 4; ++i) {
        vec2 p = mix(uv, sunUV, 1.0 - float(i) * 0.35);
        float d = length(uv - p);
        flare += tint / float(i) * smoothstep(0.25, 0.0, d) * 0.15;
    }
    return flare;
}

#endif // POST_LENS_GLSL_
