// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Crude irradiance-probe stand-in (a few jittered env samples).

#ifndef LIGHTING_GI_GLSL_
#define LIGHTING_GI_GLSL_

#include "ibl.glsl"
#include "../core/sampling.glsl"
#include "../noise/hash.glsl"

vec3 lit_gi_irradiance(vec3 worldPos, vec3 n) {
    vec3 sum = vec3(0.0);
    const int N = 6;
    for (int i = 0; i < N; ++i) {
        vec3 d = core_cosine_hemisphere(core_hammersley(uint(i), uint(N)));
        sum += lit_env_radiance(core_safe_normalize(n + d * 0.6)) * (0.8 + 0.2 * nz_hash31(worldPos + d));
    }
    return sum / float(N);
}

#endif // LIGHTING_GI_GLSL_
