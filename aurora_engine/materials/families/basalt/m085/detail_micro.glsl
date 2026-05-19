// Private micro-detail leaf — basalt #85.

#ifndef MATERIALS_FAMILIES_BASALT_M085_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_BASALT_M085_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for basalt member 85. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_085.frag.
float basalt_5_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_BASALT_M085_DETAIL_MICRO_GLSL_
