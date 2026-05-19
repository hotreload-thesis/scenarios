// Private micro-detail leaf — basalt #87.

#ifndef MATERIALS_FAMILIES_BASALT_M087_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_BASALT_M087_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for basalt member 87. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_087.frag.
float basalt_7_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_BASALT_M087_DETAIL_MICRO_GLSL_
