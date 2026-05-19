// Private micro-detail leaf — granite #251.

#ifndef MATERIALS_FAMILIES_GRANITE_M251_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GRANITE_M251_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for granite member 251. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_251.frag.
float granite_11_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GRANITE_M251_DETAIL_MICRO_GLSL_
