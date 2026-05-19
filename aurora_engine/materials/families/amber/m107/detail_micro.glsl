// Private micro-detail leaf — amber #107.

#ifndef MATERIALS_FAMILIES_AMBER_M107_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_AMBER_M107_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for amber member 107. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_107.frag.
float amber_11_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_AMBER_M107_DETAIL_MICRO_GLSL_
