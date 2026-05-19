// Concrete material — granite #253.

#ifndef MATERIALS_FAMILIES_GRANITE_M253_MATERIAL_GLSL_
#define MATERIALS_FAMILIES_GRANITE_M253_MATERIAL_GLSL_

#include "../base.glsl"
#include "detail_surface.glsl"

// Concrete material: granite #253. Inherits the family base surface and
// perturbs it with this member's private detail chain.
BrdfSurface granite_13_material(vec3 p, vec3 n) {
    BrdfSurface s = granite_base_surface(p, n);
    float d = granite_13_surfacedetail(p);
    s.albedo    *= 0.85 + 0.3 * (d * 0.5 + 0.5);
    s.roughness  = clamp(s.roughness + 0.15 * d, 0.04, 0.98);
    s.clearcoat  = max(s.clearcoat, 0.2 * core_saturate(d));
    return s;
}

#endif // MATERIALS_FAMILIES_GRANITE_M253_MATERIAL_GLSL_
