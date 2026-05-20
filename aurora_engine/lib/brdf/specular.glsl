// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Cook-Torrance specular (isotropic + anisotropic).

#ifndef BRDF_SPECULAR_GLSL_
#define BRDF_SPECULAR_GLSL_

#include "distribution.glsl"
#include "geometry.glsl"
#include "fresnel.glsl"

vec3 brdf_cook_torrance(vec3 f0, float nl, float nv, float nh, float vh, float rough) {
    float a = max(rough * rough, 1.0e-3);
    float D = brdf_d_ggx(nh, a);
    float V = brdf_v_smith_ggx_correlated(nl, nv, a);
    vec3  F = brdf_f_schlick(f0, vh);
    return D * V * F;
}
vec3 brdf_specular_aniso(vec3 f0, vec3 n, vec3 v, vec3 l, vec3 t, vec3 b, float ax, float ay) {
    vec3  h  = normalize(v + l);
    float nh = max(dot(n, h), 0.0), vh = max(dot(v, h), 0.0);
    float nl = max(dot(n, l), 0.0), nv = max(dot(n, v), 1.0e-4);
    float D  = brdf_d_ggx_aniso(nh, h, t, b, ax, ay);
    float V  = brdf_v_smith_ggx_correlated(nl, nv, 0.5 * (ax + ay));
    return D * V * brdf_f_schlick(f0, vh);
}

#endif // BRDF_SPECULAR_GLSL_
