// Private surface detail — slate #161.

#ifndef MATERIALS_FAMILIES_SLATE_M161_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_SLATE_M161_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for slate member 161: warps a noise field and
// folds in the micro-detail leaf.
float slate_1_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * slate_1_microdetail(q);
}

#endif // MATERIALS_FAMILIES_SLATE_M161_DETAIL_SURFACE_GLSL_
