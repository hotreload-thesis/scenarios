// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PAIR_A_STYLE_GLSL_
#define PAIR_A_STYLE_GLSL_

// Shared by planets 0 + 1 only. Editing this rebuilds 2/4 PSOs.
// "Warm sunrise" stylistic tint applied after shading.

vec3 pair_a_tint(vec3 col, float t) {
    vec3 warm = vec3(1, 1, 1);//vec3(3.10, 3.92, 3.78);
    vec3 cool = vec3(1, 1, 1);;//vec3(0.85, 0.95, 1.10);
    float mixAmt = 1;//0.55 + 0.15 * sin(t * 0.3);
    return col * mix(cool, warm, mixAmt);
}

vec3 pair_a_lightColor(float t) {
    return vec3(1.5, 1.25, 0.95);
}

vec3 pair_a_lightDir(float t) {
    return normalize(vec3(sin(t * 0.4) * 0.7, 0.55, cos(t * 0.4) * 0.7));
}

#endif
