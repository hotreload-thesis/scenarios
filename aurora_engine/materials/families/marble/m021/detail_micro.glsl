// Private micro-detail leaf — marble #21.

#ifndef MATERIALS_FAMILIES_MARBLE_M021_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_MARBLE_M021_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for marble member 21. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_021.frag.
float marble_5_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_MARBLE_M021_DETAIL_MICRO_GLSL_
