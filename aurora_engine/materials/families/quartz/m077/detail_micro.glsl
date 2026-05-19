// Private micro-detail leaf — quartz #77.

#ifndef MATERIALS_FAMILIES_QUARTZ_M077_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_QUARTZ_M077_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for quartz member 77. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_077.frag.
float quartz_13_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_QUARTZ_M077_DETAIL_MICRO_GLSL_
