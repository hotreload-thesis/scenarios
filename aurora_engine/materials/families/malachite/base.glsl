// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Family base for the "malachite" material set.

#ifndef MATERIALS_FAMILIES_MALACHITE_BASE_GLSL_
#define MATERIALS_FAMILIES_MALACHITE_BASE_GLSL_

#include "../../../lib/brdf/material.glsl"
#include "../../../lib/noise/fbm.glsl"
#include "../../../lib/noise/domain_warp.glsl"
#include "../../../lib/color/palette.glsl"
#include "../../../lib/color/spaces.glsl"

// Family base for "malachite" materials. Concrete members inherit this and add a
// private detail chain on top.
vec3 malachite_base_albedo(vec3 p) {
    float n = nz_fbm3(p * 1.7 + 31.0, 5);
    return col_srgb_to_linear(col_palette_default(0.736 + 0.12 * n));
}
BrdfSurface malachite_base_surface(vec3 p, vec3 n) {
    BrdfSurface s = brdf_default_surface();
    s.albedo    = malachite_base_albedo(p);
    s.roughness = clamp(0.45 + 0.25 * nz_fbm3(nz_warp3(p, 0.3), 4), 0.06, 0.95);
    s.metallic  = 0.0;
    return s;
}

#endif // MATERIALS_FAMILIES_MALACHITE_BASE_GLSL_
