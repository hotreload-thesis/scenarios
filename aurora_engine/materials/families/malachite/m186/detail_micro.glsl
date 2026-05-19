// Private micro-detail leaf — malachite #186.

#ifndef MATERIALS_FAMILIES_MALACHITE_M186_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_MALACHITE_M186_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for malachite member 186. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_186.frag.
float malachite_10_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_MALACHITE_M186_DETAIL_MICRO_GLSL_
