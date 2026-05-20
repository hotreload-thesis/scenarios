// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET3_MATERIAL_GLSL_
#define PLANET3_MATERIAL_GLSL_

// Private to planet_3 only. Editing this rebuilds 1/4 PSOs.
// Lavender-amethyst, low roughness — looks crystalline.

#include "../../common/lighting.glsl"

Surface p3_material(vec3 pHit, vec3 nHit) {
    Surface s;
    s.albedo    = vec3(0.62, 0.50, 0.85);
    s.roughness = 0.18;
    s.metallic  = 0.20;
    s.emissive  = vec3(0.05, 0.03, 0.10);
    return s;
}

#endif
