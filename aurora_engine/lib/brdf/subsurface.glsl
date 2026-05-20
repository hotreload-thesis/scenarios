// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Approximate subsurface scattering (wrap + thickness fbm).

#ifndef BRDF_SUBSURFACE_GLSL_
#define BRDF_SUBSURFACE_GLSL_

#include "diffuse.glsl"
#include "../noise/fbm.glsl"

vec3 brdf_sss_wrap(vec3 albedo, float nl, float wrap) {
    float d = max(0.0, (nl + wrap) / (1.0 + wrap));
    return brdf_lambert(albedo) * d;
}
vec3 brdf_sss_thickness(vec3 albedo, vec3 pos, float baseThick) {
    float t = max(baseThick + 0.25 * nz_fbm3(pos * 4.0, 4), 0.0);
    return albedo * exp(-vec3(1.0, 2.2, 3.4) * t);
}

#endif // BRDF_SUBSURFACE_GLSL_
