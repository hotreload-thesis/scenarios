// Private micro-detail leaf — jade #58.

#ifndef MATERIALS_FAMILIES_JADE_M058_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_JADE_M058_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for jade member 58. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_058.frag.
float jade_10_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_JADE_M058_DETAIL_MICRO_GLSL_
