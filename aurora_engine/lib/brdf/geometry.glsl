// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Microfacet geometry / visibility terms (Smith).

#ifndef BRDF_GEOMETRY_GLSL_
#define BRDF_GEOMETRY_GLSL_

#include "distribution.glsl"
#include "../core/math.glsl"

float brdf_g1_smith_ggx(float nx, float a) {
    float a2 = a * a;
    return 2.0 * nx / max(nx + sqrt(a2 + (1.0 - a2) * nx * nx), CORE_EPS);
}
float brdf_g_smith(float nl, float nv, float a) {
    return brdf_g1_smith_ggx(nl, a) * brdf_g1_smith_ggx(nv, a);
}
float brdf_v_smith_ggx_correlated(float nl, float nv, float a) {
    float a2 = a * a;
    float gv = nl * sqrt(nv * nv * (1.0 - a2) + a2);
    float gl = nv * sqrt(nl * nl * (1.0 - a2) + a2);
    return 0.5 / max(gv + gl, CORE_EPS);
}

#endif // BRDF_GEOMETRY_GLSL_
