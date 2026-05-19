// Private micro-detail leaf — copper #43.

#ifndef MATERIALS_FAMILIES_COPPER_M043_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_COPPER_M043_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for copper member 43. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_043.frag.
float copper_11_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_COPPER_M043_DETAIL_MICRO_GLSL_
