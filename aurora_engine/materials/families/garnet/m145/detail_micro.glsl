// Private micro-detail leaf — garnet #145.

#ifndef MATERIALS_FAMILIES_GARNET_M145_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GARNET_M145_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for garnet member 145. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_145.frag.
float garnet_1_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GARNET_M145_DETAIL_MICRO_GLSL_
