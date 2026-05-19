// Private micro-detail leaf — garnet #156.

#ifndef MATERIALS_FAMILIES_GARNET_M156_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GARNET_M156_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for garnet member 156. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_156.frag.
float garnet_12_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GARNET_M156_DETAIL_MICRO_GLSL_
