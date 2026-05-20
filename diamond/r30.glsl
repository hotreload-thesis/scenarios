// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#include "common.glsl"

vec3 effect_r30(vec2 uv, float t) {
    float k = diamond_common(float(30) / 100.0);
    vec2  c = vec2(0.5 + 0.4 * cos(t + k * 6.28318),
                   0.5 + 0.4 * sin(t * 1.3 + k * 6.28318));
    float d = distance(uv, c);
    float i = max(0.0, 1.0 - d * 12.0);
    return i * diamond_palette(k);
}
