// Private micro-detail leaf — obsidian #11.

#ifndef MATERIALS_FAMILIES_OBSIDIAN_M011_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_OBSIDIAN_M011_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for obsidian member 11. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_011.frag.
float obsidian_11_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_OBSIDIAN_M011_DETAIL_MICRO_GLSL_
