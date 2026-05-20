// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Private surface detail — copper #43.

#ifndef MATERIALS_FAMILIES_COPPER_M043_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_COPPER_M043_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for copper member 43: warps a noise field and
// folds in the micro-detail leaf.
float copper_11_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * copper_11_microdetail(q);
}

#endif // MATERIALS_FAMILIES_COPPER_M043_DETAIL_SURFACE_GLSL_
