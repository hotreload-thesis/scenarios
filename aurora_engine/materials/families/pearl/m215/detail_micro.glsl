// Private micro-detail leaf — pearl #215.

#ifndef MATERIALS_FAMILIES_PEARL_M215_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_PEARL_M215_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for pearl member 215. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_215.frag.
float pearl_7_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_PEARL_M215_DETAIL_MICRO_GLSL_
