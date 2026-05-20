// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Screen-space ambient occlusion stand-in driven by a procedural height field.

#ifndef LIGHTING_SSAO_GLSL_
#define LIGHTING_SSAO_GLSL_

#include "../noise/hash.glsl"
#include "../core/sampling.glsl"

float lit_ssao(vec3 worldPos, vec3 n, float radius) {
    float occ = 0.0;
    const int N = 8;
    for (int i = 0; i < N; ++i) {
        vec3  s          = worldPos + (core_cosine_hemisphere(core_hammersley(uint(i), uint(N))) * 2.0 - 1.0) * radius;
        float occluderH  = nz_hash31(floor(s * 2.0)) * radius;
        occ += step(s.y, occluderH) * 0.5;
    }
    return 1.0 - occ / float(N);
}
float lit_micro_ao(vec3 worldPos) { return mix(0.7, 1.0, nz_hash21(worldPos.xz * 7.0)); }

#endif // LIGHTING_SSAO_GLSL_
