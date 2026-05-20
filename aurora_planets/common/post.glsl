// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef COMMON_POST_GLSL_
#define COMMON_POST_GLSL_

// Shared by all 4 planets. Editing this rebuilds 4/4 PSOs.
// Tonemap + gentle vignette.

vec3 post_tonemap(vec3 c) {
    // Reinhard with white-point clamp.
    c = c / (1.0 + c);
    return pow(c, vec3(1.0 / 2.2));
}

vec3 post_vignette(vec3 c, vec2 uv) {
    vec2 q = uv - 0.5;
    float v = smoothstep(0.85, 0.35, length(q));
    return c * mix(0.55, 1.0, v);
}

vec3 post_process(vec3 c, vec2 uv) {
    return post_vignette(post_tonemap(c), uv);
}

#endif
