// Private micro-detail leaf — granite #252.

#ifndef MATERIALS_FAMILIES_GRANITE_M252_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GRANITE_M252_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for granite member 252. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_252.frag.
float granite_12_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GRANITE_M252_DETAIL_MICRO_GLSL_
