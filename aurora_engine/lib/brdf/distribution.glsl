// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Microfacet normal-distribution functions.

#ifndef BRDF_DISTRIBUTION_GLSL_
#define BRDF_DISTRIBUTION_GLSL_

#include "../core/math.glsl"
#include "../core/constants.glsl"

float brdf_d_ggx(float nh, float a) {
    float a2 = a * a;
    float d  = (nh * a2 - nh) * nh + 1.0;
    return a2 / max(CORE_PI * d * d, CORE_EPS);
}
float brdf_d_beckmann(float nh, float a) {
    float a2 = a * a, nh2 = max(nh * nh, CORE_EPS);
    return exp((nh2 - 1.0) / (a2 * nh2)) / max(CORE_PI * a2 * nh2 * nh2, CORE_EPS);
}
float brdf_d_ggx_aniso(float nh, vec3 h, vec3 t, vec3 b, float at, float ab) {
    float th = dot(t, h), bh = dot(b, h);
    float d  = th * th / max(at * at, CORE_EPS) + bh * bh / max(ab * ab, CORE_EPS) + nh * nh;
    return 1.0 / max(CORE_PI * at * ab * d * d, CORE_EPS);
}

#endif // BRDF_DISTRIBUTION_GLSL_
