// Private micro-detail leaf — topaz #234.

#ifndef MATERIALS_FAMILIES_TOPAZ_M234_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_TOPAZ_M234_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for topaz member 234. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_234.frag.
float topaz_10_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_TOPAZ_M234_DETAIL_MICRO_GLSL_
