// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Output dithering (white-noise + 4x4 ordered Bayer).

#ifndef COLOR_DITHER_GLSL_
#define COLOR_DITHER_GLSL_

#include "../noise/hash.glsl"

float col_dither_value(vec2 frag) { return nz_hash21(frag) - 0.5; }
vec3  col_apply_dither(vec3 c, vec2 frag, float amt) { return c + col_dither_value(frag) * amt; }
float col_bayer4(vec2 frag) {
    int bayer[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
    ivec2 q = ivec2(mod(frag, 4.0));
    return float(bayer[q.x + q.y * 4]) / 16.0 - 0.5;
}

#endif // COLOR_DITHER_GLSL_
