// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// BrdfSurface struct + the full BRDF evaluation that ties the lobes together.

#ifndef BRDF_MATERIAL_GLSL_
#define BRDF_MATERIAL_GLSL_

#include "specular.glsl"
#include "diffuse.glsl"
#include "sheen.glsl"
#include "clearcoat.glsl"
#include "iridescence.glsl"
#include "subsurface.glsl"

struct BrdfSurface {
    vec3  albedo;
    vec3  f0;
    float roughness;
    float metallic;
    float clearcoat;
    float clearcoatRoughness;
    vec3  sheenColor;
    float sheenRoughness;
    float subsurface;
    float iridescence;
    float iridescenceThicknessNm;
};
BrdfSurface brdf_default_surface() {
    BrdfSurface s;
    s.albedo = vec3(0.8); s.f0 = vec3(0.04); s.roughness = 0.5; s.metallic = 0.0;
    s.clearcoat = 0.0; s.clearcoatRoughness = 0.1;
    s.sheenColor = vec3(0.0); s.sheenRoughness = 0.3;
    s.subsurface = 0.0; s.iridescence = 0.0; s.iridescenceThicknessNm = 400.0;
    return s;
}
vec3 brdf_evaluate(BrdfSurface s, vec3 n, vec3 v, vec3 l) {
    vec3  h  = normalize(v + l);
    float nl = max(dot(n, l), 0.0);
    float nv = max(dot(n, v), 1.0e-4);
    float nh = max(dot(n, h), 0.0);
    float vh = max(dot(v, h), 0.0);
    float lh = max(dot(l, h), 0.0);
    if (nl <= 0.0) return vec3(0.0);

    vec3 diffColor = s.albedo * (1.0 - s.metallic);
    vec3 f0        = mix(s.f0, s.albedo, s.metallic);

    vec3 diffuse  = brdf_burley(diffColor, nl, nv, lh, s.roughness);
    vec3 spec     = brdf_cook_torrance(f0, nl, nv, nh, vh, s.roughness);
    vec3 result   = (diffuse + spec) * nl;

    if (s.clearcoat > 0.0)
        result += vec3(brdf_clearcoat(nl, nv, nh, vh, s.clearcoatRoughness)) * s.clearcoat * nl;
    if (dot(s.sheenColor, s.sheenColor) > 0.0)
        result += brdf_sheen(s.sheenColor, nl, nv, nh, s.sheenRoughness) * nl;
    if (s.subsurface > 0.0)
        result += brdf_sss_wrap(diffColor, dot(n, l), 0.5) * s.subsurface;
    if (s.iridescence > 0.0)
        result += brdf_iridescence(vh, s.iridescenceThicknessNm, 1.3) * s.iridescence * spec;
    return result;
}

#endif // BRDF_MATERIAL_GLSL_
