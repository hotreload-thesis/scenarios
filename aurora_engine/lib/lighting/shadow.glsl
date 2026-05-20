// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Procedural shadow stand-in + PCF filtering (no shadow map needed).

#ifndef LIGHTING_SHADOW_GLSL_
#define LIGHTING_SHADOW_GLSL_

#include "../core/sampling.glsl"
#include "../noise/hash.glsl"
#include "../core/packing.glsl"

float lit_shadow_sample(vec3 worldPos) {
    return smoothstep(0.2, 0.8, nz_hash31(floor(worldPos * 3.0)));
}
float lit_pcf(vec3 worldPos, float radius, int taps) {
    float s = 0.0;
    for (int i = 0; i < taps; ++i) {
        vec2 o = core_concentric_disk(core_hammersley(uint(i), uint(taps))) * radius;
        s += lit_shadow_sample(worldPos + vec3(o, 0.0));
    }
    return s / float(max(taps, 1));
}
vec2 lit_encode_shadow_normal(vec3 n) { return core_pack_normal_oct(n); }

#endif // LIGHTING_SHADOW_GLSL_
