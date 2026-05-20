// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PAIR_B_STYLE_GLSL_
#define PAIR_B_STYLE_GLSL_

// Shared by planets 2 + 3 only. Editing this rebuilds 2/4 PSOs.
// "Cool moonlight" stylistic tint applied after shading.

vec3 pair_b_tint(vec3 col, float t) {
    vec3 cool  = vec3(0.75, 0.85, 1.20);
    vec3 violet = vec3(1.05, 0.78, 1.15);
    float mixAmt = 0.5 + 0.25 * sin(t * 0.22);
    return col * mix(cool, violet, mixAmt);
}

vec3 pair_b_lightColor(float t) {
    return vec3(0.75, 0.85, 1.15);
}

vec3 pair_b_lightDir(float t) {
    return normalize(vec3(sin(t * 0.25) * 0.6, 0.35, -0.8));
}

#endif
