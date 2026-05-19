// Private micro-detail leaf — slate #163.

#ifndef MATERIALS_FAMILIES_SLATE_M163_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_SLATE_M163_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for slate member 163. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_163.frag.
float slate_3_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_SLATE_M163_DETAIL_MICRO_GLSL_
