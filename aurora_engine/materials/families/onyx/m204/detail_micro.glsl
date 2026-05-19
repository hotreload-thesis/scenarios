// Private micro-detail leaf — onyx #204.

#ifndef MATERIALS_FAMILIES_ONYX_M204_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_ONYX_M204_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for onyx member 204. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_204.frag.
float onyx_12_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_ONYX_M204_DETAIL_MICRO_GLSL_
