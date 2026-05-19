// Private micro-detail leaf — marble #31.

#ifndef MATERIALS_FAMILIES_MARBLE_M031_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_MARBLE_M031_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for marble member 31. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_031.frag.
float marble_15_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_MARBLE_M031_DETAIL_MICRO_GLSL_
