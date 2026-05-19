// Private micro-detail leaf — jade #56.

#ifndef MATERIALS_FAMILIES_JADE_M056_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_JADE_M056_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for jade member 56. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_056.frag.
float jade_8_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_JADE_M056_DETAIL_MICRO_GLSL_
