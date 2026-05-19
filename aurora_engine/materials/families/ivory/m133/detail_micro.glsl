// Private micro-detail leaf — ivory #133.

#ifndef MATERIALS_FAMILIES_IVORY_M133_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_IVORY_M133_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for ivory member 133. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_133.frag.
float ivory_5_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_IVORY_M133_DETAIL_MICRO_GLSL_
