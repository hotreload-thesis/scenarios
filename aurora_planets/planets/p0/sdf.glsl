// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET0_SDF_GLSL_
#define PLANET0_SDF_GLSL_

// Private to planet_0 only. Editing this rebuilds 1/4 PSOs.
// "Rocky planet" — sphere displaced by FBM, rotating around Y axis.

#include "../../common/noise.glsl"

float p0_terrain(vec3 p) {
    return 0.18 * (n_fbm(p * 1.8) - 0.5) + 0.06 * (n_value3(p * 6.0) - 0.5);
}

float p0_sdf(vec3 p, float t) {
    float c = cos(t * 0.5), s = sin(t * 0.5);
    p.xz = mat2(c, -s, s, c) * p.xz;
    float r = 1.25 + p0_terrain(p);
    return length(p) - r;
}

#endif
