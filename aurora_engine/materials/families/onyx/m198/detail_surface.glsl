// Private surface detail — onyx #198.

#ifndef MATERIALS_FAMILIES_ONYX_M198_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_ONYX_M198_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for onyx member 198: warps a noise field and
// folds in the micro-detail leaf.
float onyx_6_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * onyx_6_microdetail(q);
}

#endif // MATERIALS_FAMILIES_ONYX_M198_DETAIL_SURFACE_GLSL_
