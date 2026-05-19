// Private micro-detail leaf — onyx #200.

#ifndef MATERIALS_FAMILIES_ONYX_M200_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_ONYX_M200_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for onyx member 200. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_200.frag.
float onyx_8_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_ONYX_M200_DETAIL_MICRO_GLSL_
