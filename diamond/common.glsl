// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef DIAMOND_COMMON_GLSL
#define DIAMOND_COMMON_GLSL

// Shared by every diamond effect, the root frag, and the vert.
float diamond_common(float x) { return x * 2.0; }

// Cheap palette: index in [0..1] -> RGB. Used by every r{i} effect.
vec3 diamond_palette(float t) {
    return vec3(
        0.5 + 0.5 * cos(6.28318 * t + 0.0),
        0.5 + 0.5 * cos(6.28318 * t + 2.09439),
        0.5 + 0.5 * cos(6.28318 * t + 4.18879)
    );
}

#endif
