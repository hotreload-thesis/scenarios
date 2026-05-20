// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Charlie sheen lobe (cloth).

#ifndef BRDF_SHEEN_GLSL_
#define BRDF_SHEEN_GLSL_

#include "../core/constants.glsl"
#include "../core/math.glsl"

float brdf_d_charlie(float nh, float rough) {
    float inv = 1.0 / max(rough, CORE_EPS);
    float c   = 1.0 - nh * nh;
    return (2.0 + inv) * pow(c, inv * 0.5) / CORE_TAU;
}
vec3 brdf_sheen(vec3 sheenColor, float nl, float nv, float nh, float rough) {
    float D = brdf_d_charlie(nh, rough);
    float V = 1.0 / max(4.0 * (nl + nv - nl * nv), CORE_EPS);
    return sheenColor * D * V;
}

#endif // BRDF_SHEEN_GLSL_
