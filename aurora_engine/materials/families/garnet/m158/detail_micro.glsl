// Private micro-detail leaf — garnet #158.

#ifndef MATERIALS_FAMILIES_GARNET_M158_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GARNET_M158_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for garnet member 158. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_158.frag.
float garnet_14_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GARNET_M158_DETAIL_MICRO_GLSL_
