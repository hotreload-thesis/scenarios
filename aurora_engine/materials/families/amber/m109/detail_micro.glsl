// Private micro-detail leaf — amber #109.

#ifndef MATERIALS_FAMILIES_AMBER_M109_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_AMBER_M109_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for amber member 109. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_109.frag.
float amber_13_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_AMBER_M109_DETAIL_MICRO_GLSL_
