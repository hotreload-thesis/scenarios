// Private micro-detail leaf — obsidian #13.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M013_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M013_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for obsidian member 13. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_013.frag.
float obsidian_13_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M013_DETAIL_MICRO_GLSL_
