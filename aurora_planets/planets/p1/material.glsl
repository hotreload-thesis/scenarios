// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET1_MATERIAL_GLSL_
#define PLANET1_MATERIAL_GLSL_

// Private to planet_1 only. Editing this rebuilds 1/4 PSOs.
// Pale gold body. The thin ring inherits the same surface descriptor.

#include "../../common/lighting.glsl"

Surface p1_material(vec3 pHit, vec3 nHit) {
    Surface s;
    s.albedo    = vec3(0.92, 0.78, 0.40);
    s.roughness = 0.35;
    s.metallic  = 0.65;
    s.emissive  = vec3(0.0);
    return s;
}

#endif
