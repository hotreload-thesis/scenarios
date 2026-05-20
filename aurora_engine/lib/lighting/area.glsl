// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Representative-point area lights (sphere / tube).

#ifndef LIGHTING_AREA_GLSL_
#define LIGHTING_AREA_GLSL_

#include "../brdf/specular.glsl"
#include "../core/math.glsl"

vec3 lit_sphere_light(vec3 n, vec3 v, vec3 worldPos, vec3 lightPos, float lightRadius,
                      vec3 color, float rough, vec3 f0) {
    vec3 r           = reflect(-v, n);
    vec3 L           = lightPos - worldPos;
    vec3 centerToRay = dot(L, r) * r - L;
    vec3 closest     = L + centerToRay * core_saturate(lightRadius / max(length(centerToRay), CORE_EPS));
    vec3 l           = core_safe_normalize(closest);
    vec3 h           = normalize(v + l);
    float nl = max(dot(n, l), 0.0), nv = max(dot(n, v), 1.0e-4);
    float nh = max(dot(n, h), 0.0), vh = max(dot(v, h), 0.0);
    return brdf_cook_torrance(f0, nl, nv, nh, vh, rough) * color * nl;
}
vec3 lit_tube_light(vec3 n, vec3 v, vec3 worldPos, vec3 p0, vec3 p1, vec3 color, float rough, vec3 f0) {
    return lit_sphere_light(n, v, worldPos, mix(p0, p1, 0.5), 0.1, color, rough, f0);
}

#endif // LIGHTING_AREA_GLSL_
