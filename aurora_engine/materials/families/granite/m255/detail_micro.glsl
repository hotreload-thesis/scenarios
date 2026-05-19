// Private micro-detail leaf — granite #255.

#ifndef MATERIALS_FAMILIES_GRANITE_M255_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_GRANITE_M255_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for granite member 255. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_255.frag.
float granite_15_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_GRANITE_M255_DETAIL_MICRO_GLSL_
