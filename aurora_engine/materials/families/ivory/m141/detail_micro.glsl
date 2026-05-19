// Private micro-detail leaf — ivory #141.

#ifndef MATERIALS_FAMILIES_IVORY_M141_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_IVORY_M141_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for ivory member 141. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_141.frag.
float ivory_13_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_IVORY_M141_DETAIL_MICRO_GLSL_
