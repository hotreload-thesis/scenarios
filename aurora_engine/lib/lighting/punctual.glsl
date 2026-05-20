// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Directional / point / spot lights evaluated against a BrdfSurface.

#ifndef LIGHTING_PUNCTUAL_GLSL_
#define LIGHTING_PUNCTUAL_GLSL_

#include "attenuation.glsl"
#include "shadow.glsl"
#include "../brdf/material.glsl"

vec3 lit_directional(BrdfSurface s, vec3 n, vec3 v, vec3 lightDir, vec3 radiance) {
    vec3 l = core_safe_normalize(-lightDir);
    return brdf_evaluate(s, n, v, l) * radiance;
}
vec3 lit_point(BrdfSurface s, vec3 n, vec3 v, vec3 worldPos, vec3 lightPos, vec3 color, float range) {
    vec3  d    = lightPos - worldPos;
    float dist = length(d);
    vec3  l    = d / max(dist, CORE_EPS);
    float a    = lit_distance_attenuation(dist, range);
    float sh   = lit_pcf(worldPos, 0.02, 4);
    return brdf_evaluate(s, n, v, l) * color * a * sh;
}
vec3 lit_spot(BrdfSurface s, vec3 n, vec3 v, vec3 worldPos, vec3 lightPos, vec3 spotDir,
              vec3 color, float range, float inner, float outer) {
    vec3  d    = lightPos - worldPos;
    float dist = length(d);
    vec3  l    = d / max(dist, CORE_EPS);
    float a    = lit_distance_attenuation(dist, range)
               * lit_spot_attenuation(l, spotDir, cos(inner), cos(outer));
    return brdf_evaluate(s, n, v, l) * color * a;
}

#endif // LIGHTING_PUNCTUAL_GLSL_
