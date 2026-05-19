// Private micro-detail leaf — quartz #79.

#ifndef MATERIALS_FAMILIES_QUARTZ_M079_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_QUARTZ_M079_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for quartz member 79. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_079.frag.
float quartz_15_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_QUARTZ_M079_DETAIL_MICRO_GLSL_
