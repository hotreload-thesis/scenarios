// Private surface detail — quartz #77.

#ifndef MATERIALS_FAMILIES_QUARTZ_M077_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_QUARTZ_M077_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for quartz member 77: warps a noise field and
// folds in the micro-detail leaf.
float quartz_13_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * quartz_13_microdetail(q);
}

#endif // MATERIALS_FAMILIES_QUARTZ_M077_DETAIL_SURFACE_GLSL_
