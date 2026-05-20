// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Animated film grain.

#ifndef POST_GRAIN_GLSL_
#define POST_GRAIN_GLSL_

#include "../noise/hash.glsl"
#include "../color/dither.glsl"

vec3 post_film_grain(vec3 c, vec2 frag, float t, float amt) {
    float g = nz_hash21(frag + fract(t) * 311.7) - 0.5;
    return c + g * amt + col_dither_value(frag) * amt * 0.25;
}

#endif // POST_GRAIN_GLSL_
