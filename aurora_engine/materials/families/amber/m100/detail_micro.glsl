// Private micro-detail leaf — amber #100.

#ifndef MATERIALS_FAMILIES_AMBER_M100_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_AMBER_M100_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for amber member 100. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_100.frag.
float amber_4_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_AMBER_M100_DETAIL_MICRO_GLSL_
