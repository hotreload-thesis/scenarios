// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Diffuse lobes (Lambert / Burley / Oren-Nayar).

#ifndef BRDF_DIFFUSE_GLSL_
#define BRDF_DIFFUSE_GLSL_

#include "fresnel.glsl"
#include "../core/constants.glsl"

vec3 brdf_lambert(vec3 albedo) { return albedo * CORE_INV_PI; }
vec3 brdf_burley(vec3 albedo, float nl, float nv, float lh, float rough) {
    float f90 = 0.5 + 2.0 * rough * lh * lh;
    float l   = brdf_f_schlick90(1.0, f90, nl);
    float v   = brdf_f_schlick90(1.0, f90, nv);
    return albedo * CORE_INV_PI * l * v;
}
vec3 brdf_oren_nayar(vec3 albedo, float nl, float nv, float lv, float rough) {
    float s = rough * rough;
    float a = 1.0 - 0.5 * s / (s + 0.33);
    float b = 0.45 * s / (s + 0.09);
    float c = max(0.0, lv - nl * nv);
    return albedo * CORE_INV_PI * (a + b * c / max(max(nl, nv), CORE_EPS)) * nl;
}

#endif // BRDF_DIFFUSE_GLSL_
