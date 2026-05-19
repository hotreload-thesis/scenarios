// Private micro-detail leaf — obsidian #15.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M015_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M015_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for obsidian member 15. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_015.frag.
float obsidian_15_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M015_DETAIL_MICRO_GLSL_
