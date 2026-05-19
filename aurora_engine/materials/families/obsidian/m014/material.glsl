// Concrete material — obsidian #14.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M014_MATERIAL_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M014_MATERIAL_GLSL_

#include "../base.glsl"
#include "detail_surface.glsl"

// Concrete material: obsidian #14. Inherits the family base surface and
// perturbs it with this member's private detail chain.
BrdfSurface obsidian_14_material(vec3 p, vec3 n) {
    BrdfSurface s = obsidian_base_surface(p, n);
    float d = obsidian_14_surfacedetail(p);
    s.albedo    *= 0.85 + 0.3 * (d * 0.5 + 0.5);
    s.roughness  = clamp(s.roughness + 0.15 * d, 0.04, 0.98);
    s.clearcoat  = max(s.clearcoat, 0.2 * core_saturate(d));
    return s;
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M014_MATERIAL_GLSL_
