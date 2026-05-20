// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// A small library of concrete procedural materials built on the BRDF lobes.

#ifndef SCENE_MATERIAL_LIBRARY_GLSL_
#define SCENE_MATERIAL_LIBRARY_GLSL_

#include "../brdf/material.glsl"
#include "../noise/fbm.glsl"
#include "../noise/domain_warp.glsl"
#include "../color/palette.glsl"
#include "../color/spaces.glsl"

BrdfSurface scene_mat_rock(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    float n = nz_fbm3(p * 2.0, 5);
    s.albedo    = col_srgb_to_linear(mix(vec3(0.32, 0.28, 0.24), vec3(0.55, 0.5, 0.45), n * 0.5 + 0.5));
    s.roughness = clamp(0.6 + 0.3 * n, 0.2, 0.95);
    s.metallic  = 0.0;
    return s;
}
BrdfSurface scene_mat_metal(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    s.albedo    = col_palette_default(0.15 + 0.1 * nz_fbm3(p, 3));
    s.metallic  = 1.0;
    s.roughness = clamp(0.15 + 0.2 * nz_fbm3(p * 6.0, 4), 0.05, 0.6);
    s.clearcoat = 0.4;
    return s;
}
BrdfSurface scene_mat_ice(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    s.albedo      = col_palette_ice(0.4 + 0.2 * nz_fbm3(nz_warp3(p, 0.3), 4));
    s.roughness   = 0.12;
    s.subsurface  = 0.6;
    s.iridescence = 0.3;
    return s;
}
BrdfSurface scene_mat_lava(vec3 p) {
    BrdfSurface s = brdf_default_surface();
    float heat = core_saturate(0.5 + 0.5 * nz_fbm3(p * 3.0, 5));
    s.albedo    = col_palette_fire(heat) * (0.5 + heat);
    s.roughness = 0.5;
    return s;
}
BrdfSurface scene_blend_material(vec3 p, vec3 n) {
    float w = core_saturate(0.5 + 0.5 * nz_fbm3(p * 1.3, 4));
    BrdfSurface a = (n.y > 0.3) ? scene_mat_rock(p) : scene_mat_metal(p);
    BrdfSurface b = (p.y > 0.0) ? scene_mat_ice(p)  : scene_mat_lava(p);
    BrdfSurface s = a;
    s.albedo    = mix(a.albedo, b.albedo, w * 0.4);
    s.roughness = mix(a.roughness, b.roughness, w * 0.4);
    s.metallic  = mix(a.metallic, b.metallic, w * 0.4);
    return s;
}

#endif // SCENE_MATERIAL_LIBRARY_GLSL_
