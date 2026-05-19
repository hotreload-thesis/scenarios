// Private surface detail — obsidian #1.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M001_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M001_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for obsidian member 1: warps a noise field and
// folds in the micro-detail leaf.
float obsidian_1_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * obsidian_1_microdetail(q);
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M001_DETAIL_SURFACE_GLSL_
