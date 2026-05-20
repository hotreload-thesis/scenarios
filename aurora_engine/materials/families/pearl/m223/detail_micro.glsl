// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Private micro-detail leaf — pearl #223.

#ifndef MATERIALS_FAMILIES_PEARL_M223_DETAIL_MICRO_GLSL_
#define MATERIALS_FAMILIES_PEARL_M223_DETAIL_MICRO_GLSL_

#include "../../../../lib/noise/hash.glsl"

// Private micro-detail for pearl member 223. The leaf of this material's
// dependency chain: editing this file invalidates ONLY mat_223.frag.
float pearl_15_microdetail(vec3 p) {
    return nz_hash31(floor(p * 32.0)) * 2.0 - 1.0;
}

#endif // MATERIALS_FAMILIES_PEARL_M223_DETAIL_MICRO_GLSL_
