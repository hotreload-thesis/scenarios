// Private micro-detail leaf — ivory #129.

#ifndef MATERIALS_FAMILIES_IVORY_M129_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_IVORY_M129_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for ivory member 129. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_129.frag.
float ivory_1_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_IVORY_M129_DETAIL_MICRO_GLSL_
