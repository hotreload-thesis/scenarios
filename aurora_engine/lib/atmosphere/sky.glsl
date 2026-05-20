// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Full sky model: scattering + a warm-tinted sun disc.

#ifndef ATMOSPHERE_SKY_GLSL_
#define ATMOSPHERE_SKY_GLSL_

#include "multiscatter.glsl"
#include "../color/blackbody.glsl"
#include "../color/spaces.glsl"

vec3 atm_sun_disc(vec3 rayDir, vec3 sunDir, float angularRadius) {
    float c = dot(rayDir, sunDir);
    float d = acos(clamp(c, -1.0, 1.0));
    float disc = smoothstep(angularRadius, angularRadius * 0.7, d);
    return disc * col_blackbody(5600.0) * 30.0;
}
vec3 atm_sky(vec3 rayDir, vec3 sunDir) {
    vec3 sky = atm_sky_radiance(rayDir, sunDir);
    sky += atm_sun_disc(rayDir, sunDir, 0.03);
    float horizon = exp(-max(rayDir.y, 0.0) * 6.0);
    sky = mix(sky, col_srgb_to_linear(vec3(0.55, 0.45, 0.40)), horizon * 0.3);
    return sky;
}

#endif // ATMOSPHERE_SKY_GLSL_
