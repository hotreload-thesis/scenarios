// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Inigo Quilez cosine palettes.

#ifndef COLOR_PALETTE_GLSL_
#define COLOR_PALETTE_GLSL_

#include "spaces.glsl"
#include "../core/constants.glsl"

vec3 col_cosine_palette(float t, vec3 a, vec3 b, vec3 c, vec3 d) {
    return a + b * cos(CORE_TAU * (c * t + d));
}
vec3 col_palette_default(float t) {
    return col_cosine_palette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.0, 0.33, 0.67));
}
vec3 col_palette_fire(float t) {
    return col_cosine_palette(t, vec3(0.5, 0.2, 0.1), vec3(0.5, 0.3, 0.1),
                                 vec3(1.0, 1.0, 0.5), vec3(0.0, 0.15, 0.20));
}
vec3 col_palette_ice(float t) {
    return col_cosine_palette(t, vec3(0.6, 0.7, 0.8), vec3(0.3, 0.3, 0.4),
                                 vec3(1.0), vec3(0.0, 0.10, 0.20));
}

#endif // COLOR_PALETTE_GLSL_
