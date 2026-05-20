// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Shade a surface point: direct + IBL + GI + AO, with a soft-shadowed sun.

#ifndef SCENE_LIGHTING_PASS_GLSL_
#define SCENE_LIGHTING_PASS_GLSL_

#include "../lighting/punctual.glsl"
#include "../lighting/ibl.glsl"
#include "../lighting/area.glsl"
#include "../lighting/ssao.glsl"
#include "../lighting/ssr.glsl"
#include "../lighting/gi.glsl"
#include "../sdf/raymarch.glsl"
#include "material_library.glsl"

vec3 scene_shade(BrdfSurface s, vec3 pHit, vec3 nHit, vec3 v, float t) {
    vec3 sunDir   = core_safe_normalize(vec3(cos(t * 0.2) * 0.6, 0.35 + 0.2 * sin(t * 0.13), sin(t * 0.2) * 0.6));
    vec3 sunCol   = col_srgb_to_linear(vec3(1.0, 0.96, 0.9)) * 3.0;

    float shadow  = sdf_soft_shadow(pHit + nHit * 2.0e-3, sunDir, 12.0);
    float ao      = sdf_ao(pHit, nHit) * lit_ssao(pHit, nHit, 0.3) * lit_micro_ao(pHit);

    vec3 f0       = mix(s.f0, s.albedo, s.metallic);

    vec3 direct   = lit_directional(s, nHit, v, -sunDir, sunCol) * shadow;
    direct       += lit_point(s, nHit, v, pHit, vec3(2.0, 3.0, -1.0), vec3(1.0, 0.4, 0.2) * 4.0, 8.0);
    direct       += lit_sphere_light(nHit, v, pHit, vec3(-3.0, 2.5, 2.0), 0.6, vec3(0.3, 0.5, 1.0) * 2.0, s.roughness, f0);

    vec3 ambient  = lit_ibl_diffuse(nHit, s.albedo * (1.0 - s.metallic))
                  + lit_ibl_specular(nHit, v, f0, s.roughness)
                  + lit_gi_irradiance(pHit, nHit) * s.albedo * 0.5;

    vec3 color    = direct + ambient * ao;
    color         = lit_ssr(nHit, v, color, s.roughness);
    return color;
}

#endif // SCENE_LIGHTING_PASS_GLSL_
