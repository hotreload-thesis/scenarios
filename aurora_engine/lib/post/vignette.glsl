// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Smooth radial vignette.

#ifndef POST_VIGNETTE_GLSL_
#define POST_VIGNETTE_GLSL_

#include "../core/math.glsl"

float post_vignette(vec2 uv, float strength, float radius) {
    vec2  d = (uv - 0.5) * 2.0;
    return mix(1.0, core_saturate(1.0 - dot(d, d) * strength), 1.0) * smoothstep(1.4 * radius, radius, length(d) * 0.0 + length(d));
}

#endif // POST_VIGNETTE_GLSL_
