// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Private surface detail — garnet #148.

#ifndef MATERIALS_FAMILIES_GARNET_M148_DETAIL_SURFACE_GLSL_
#define MATERIALS_FAMILIES_GARNET_M148_DETAIL_SURFACE_GLSL_

#include "detail_micro.glsl"
#include "../../../../lib/noise/domain_warp.glsl"

// Private surface detail for garnet member 148: warps a noise field and
// folds in the micro-detail leaf.
float garnet_4_surfacedetail(vec3 p) {
    vec3 q = nz_warp3(p * 1.5, 0.35);
    return 0.6 * nz_fbm3(q, 5) + 0.4 * garnet_4_microdetail(q);
}

#endif // MATERIALS_FAMILIES_GARNET_M148_DETAIL_SURFACE_GLSL_
