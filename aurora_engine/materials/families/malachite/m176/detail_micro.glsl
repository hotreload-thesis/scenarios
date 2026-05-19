// Private micro-detail leaf — malachite #176.

#ifndef MATERIALS_FAMILIES_MALACHITE_M176_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_MALACHITE_M176_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for malachite member 176. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_176.frag.
float malachite_0_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_MALACHITE_M176_DETAIL_MICRO_GLSL_
