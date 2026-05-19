// Private micro-detail leaf — garnet #155.

#ifndef MATERIALS_FAMILIES_GARNET_M155_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GARNET_M155_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for garnet member 155. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_155.frag.
float garnet_11_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GARNET_M155_DETAIL_MICRO_GLSL_
