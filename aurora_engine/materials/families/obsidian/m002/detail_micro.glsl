// Private micro-detail leaf — obsidian #2.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M002_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M002_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for obsidian member 2. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_002.frag.
float obsidian_2_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M002_DETAIL_MICRO_GLSL_
