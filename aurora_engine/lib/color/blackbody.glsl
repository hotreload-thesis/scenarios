// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Planckian-locus approximation: kelvin -> linear RGB.

#ifndef COLOR_BLACKBODY_GLSL_
#define COLOR_BLACKBODY_GLSL_

#include "spaces.glsl"
#include "../core/constants.glsl"

vec3 col_blackbody(float kelvin) {
    float t = clamp(kelvin, 1000.0, 15000.0) / 100.0;
    vec3 c;
    c.r = t <= 66.0 ? 1.0 : core_saturate(1.292936 * pow(t - 60.0, -0.1332047));
    c.g = t <= 66.0 ? core_saturate(0.3900816 * log(t)        - 0.6318414)
                    : core_saturate(1.1298909 * pow(t - 60.0, -0.0755148));
    c.b = t >= 66.0 ? 1.0
        : (t <= 19.0 ? 0.0 : core_saturate(0.5432068 * log(t - 10.0) - 1.196254));
    return col_srgb_to_linear(c);
}

#endif // COLOR_BLACKBODY_GLSL_
