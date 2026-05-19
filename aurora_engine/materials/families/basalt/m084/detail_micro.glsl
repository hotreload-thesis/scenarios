// Private micro-detail leaf — basalt #84.

#ifndef MATERIALS_FAMILIES_BASALT_M084_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_BASALT_M084_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for basalt member 84. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_084.frag.
float basalt_4_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_BASALT_M084_DETAIL_MICRO_GLSL_
