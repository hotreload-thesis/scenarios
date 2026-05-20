// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef COMMON_SKY_GLSL_
#define COMMON_SKY_GLSL_

// Shared by all 4 planets. Editing this rebuilds 4/4 PSOs.
// Procedural starfield + dim nebula tint for the background.

#include "noise.glsl"

vec3 sky_color(vec3 rd, float t) {
    float y = clamp(rd.y * 0.5 + 0.5, 0.0, 1.0);
    vec3 horizon = vec3(0.03, 0.04, 0.07);
    vec3 zenith  = vec3(0.005, 0.01, 0.025);
    vec3 col     = mix(horizon, zenith, y);

    // Faint stars: sparse high-frequency noise threshold.
    float stars = pow(n_value3(rd * 220.0), 18.0) * 1.4;
    col += vec3(stars);

    // Soft nebula glow.
    float neb = n_fbm(rd * 1.7 + vec3(0.0, 0.0, t * 0.02));
    col += vec3(0.08, 0.06, 0.12) * smoothstep(0.45, 0.7, neb) * 0.25;
    return col;
}

#endif
