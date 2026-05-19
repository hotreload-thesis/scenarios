// Private micro-detail leaf — cobalt #117.

#ifndef MATERIALS_FAMILIES_COBALT_M117_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_COBALT_M117_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for cobalt member 117. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_117.frag.
float cobalt_5_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_COBALT_M117_DETAIL_MICRO_GLSL_
