// Private surface detail — copper #34.

#ifndef MATERIALS_FAMILIES_COPPER_M034_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_COPPER_M034_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for copper member 34: warps a noise field and
// folds in the micro-detail leaf.
float copper_2_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * copper_2_microdetail(q);
}

#endif // MATERIALS_FAMILIES_COPPER_M034_DETAIL_SURFACE_GLSL_
