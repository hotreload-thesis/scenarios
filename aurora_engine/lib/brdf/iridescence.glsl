// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Cheap thin-film interference tint.

#ifndef BRDF_IRIDESCENCE_GLSL_
#define BRDF_IRIDESCENCE_GLSL_

#include "fresnel.glsl"
#include "../color/spaces.glsl"

vec3 brdf_iridescence(float vh, float thicknessNm, float ior) {
    float opd   = 2.0 * ior * thicknessNm * core_saturate(vh);
    vec3  phase = CORE_TAU * opd / vec3(680.0, 550.0, 440.0);
    return col_srgb_to_linear(0.5 + 0.5 * cos(phase));
}

#endif // BRDF_IRIDESCENCE_GLSL_
