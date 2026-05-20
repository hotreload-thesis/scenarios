// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Gerstner-style traveling waves for the vertex stage.

#ifndef GEOMETRY_WAVE_GLSL_
#define GEOMETRY_WAVE_GLSL_

#include "../core/constants.glsl"
#include "transforms.glsl"

vec3 geo_gerstner(vec3 p, vec2 dir, float amp, float wavelength, float speed, float t) {
    float k = CORE_TAU / max(wavelength, CORE_EPS);
    float f = k * (dot(normalize(dir), p.xz)) - speed * t;
    return p + vec3(dir.x * amp * cos(f), amp * sin(f), dir.y * amp * cos(f));
}

#endif // GEOMETRY_WAVE_GLSL_
