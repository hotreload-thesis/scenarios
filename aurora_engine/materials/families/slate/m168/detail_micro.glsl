// Private micro-detail leaf — slate #168.

#ifndef MATERIALS_FAMILIES_SLATE_M168_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_SLATE_M168_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for slate member 168. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_168.frag.
float slate_8_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_SLATE_M168_DETAIL_MICRO_GLSL_
