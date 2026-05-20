// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Light falloff: inverse-square with windowing, spot cone.

#ifndef LIGHTING_ATTENUATION_GLSL_
#define LIGHTING_ATTENUATION_GLSL_

#include "../core/math.glsl"

float lit_distance_attenuation(float dist, float range) {
    float n = dist / max(range, CORE_EPS);
    float w = core_saturate(1.0 - n * n * n * n);
    return w * w / max(dist * dist, CORE_EPS);
}
float lit_spot_attenuation(vec3 l, vec3 spotDir, float cosInner, float cosOuter) {
    float c = dot(-l, core_safe_normalize(spotDir));
    return core_saturate((c - cosOuter) / max(cosInner - cosOuter, CORE_EPS));
}

#endif // LIGHTING_ATTENUATION_GLSL_
