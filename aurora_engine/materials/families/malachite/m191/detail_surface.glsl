// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Private surface detail — malachite #191.

#ifndef MATERIALS_FAMILIES_MALACHITE_M191_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_MALACHITE_M191_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for malachite member 191: warps a noise field and
// folds in the micro-detail leaf.
float malachite_15_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * malachite_15_microdetail(q);
}

#endif // MATERIALS_FAMILIES_MALACHITE_M191_DETAIL_SURFACE_GLSL_
