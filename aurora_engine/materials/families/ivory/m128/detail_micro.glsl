// Private micro-detail leaf — ivory #128.

#ifndef MATERIALS_FAMILIES_IVORY_M128_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_IVORY_M128_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for ivory member 128. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_128.frag.
float ivory_0_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_IVORY_M128_DETAIL_MICRO_GLSL_
