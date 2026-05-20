// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Analytic environment IBL stand-in (no cubemap): split-sum approximation.

#ifndef LIGHTING_IBL_GLSL_
#define LIGHTING_IBL_GLSL_

#include "../brdf/specular.glsl"
#include "../color/spaces.glsl"
#include "../core/sampling.glsl"
#include "../core/coordinate.glsl"

vec3 lit_env_radiance(vec3 dir) {
    float t = core_saturate(dir.y * 0.5 + 0.5);
    vec3 horizon = vec3(0.70, 0.75, 0.85);
    vec3 zenith  = vec3(0.15, 0.25, 0.55);
    vec3 ground  = vec3(0.12, 0.10, 0.09);
    return dir.y > 0.0 ? mix(horizon, zenith, t) : mix(horizon, ground, -dir.y);
}
vec3 lit_ibl_diffuse(vec3 n, vec3 albedo) {
    vec3 irr = vec3(0.0);
    const int N = 8;
    for (int i = 0; i < N; ++i) {
        vec3 dir = core_cosine_hemisphere(core_hammersley(uint(i), uint(N)));
        irr += lit_env_radiance(core_safe_normalize(n + dir));
    }
    return irr / float(N) * albedo;
}
vec2 lit_env_brdf_approx(float nv, float rough) {
    const vec4 c0 = vec4(-1.0, -0.0275, -0.572,  0.022);
    const vec4 c1 = vec4( 1.0,  0.0425,  1.040, -0.040);
    vec4  r    = rough * c0 + c1;
    float a004 = min(r.x * r.x, exp2(-9.28 * nv)) * r.x + r.y;
    return vec2(-1.04, 1.04) * a004 + r.zw;
}
vec3 lit_ibl_specular(vec3 n, vec3 v, vec3 f0, float rough) {
    vec3  r          = reflect(-v, n);
    float nv         = max(dot(n, v), 1.0e-4);
    vec3  prefilter  = lit_env_radiance(r) * mix(1.0, 0.4, rough);
    vec2  ab         = lit_env_brdf_approx(nv, rough);
    return prefilter * (f0 * ab.x + ab.y);
}

#endif // LIGHTING_IBL_GLSL_
