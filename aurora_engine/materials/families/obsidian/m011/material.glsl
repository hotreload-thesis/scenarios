// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Concrete material — obsidian #11.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M011_MATERIAL_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M011_MATERIAL_GLSL_

#include "../base.glsl"
#include "detail_surface.glsl"

// Concrete material: obsidian #11. Inherits the family base surface and
// perturbs it with this member's private detail chain.
BrdfSurface obsidian_11_material(vec3 p, vec3 n) {
    BrdfSurface s = obsidian_base_surface(p, n);
    float d = obsidian_11_surfacedetail(p);
    s.albedo    *= 0.85 + 0.3 * (d * 0.5 + 0.5);
    s.roughness  = clamp(s.roughness + 0.15 * d, 0.04, 0.98);
    s.clearcoat  = max(s.clearcoat, 0.2 * core_saturate(d));
    return s;
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M011_MATERIAL_GLSL_
