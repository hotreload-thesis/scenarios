// Private micro-detail leaf — quartz #78.

#ifndef MATERIALS_FAMILIES_QUARTZ_M078_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_QUARTZ_M078_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for quartz member 78. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_078.frag.
float quartz_14_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_QUARTZ_M078_DETAIL_MICRO_GLSL_
