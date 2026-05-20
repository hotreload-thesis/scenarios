// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef COMMON_LIGHTING_GLSL_
#define COMMON_LIGHTING_GLSL_

// Shared by all 4 planets. Editing this rebuilds 4/4 PSOs.
// Simple Lambert + Blinn-Phong + rim, parametrized by a surface descriptor.

struct Surface {
    vec3  albedo;
    float roughness;
    float metallic;
    vec3  emissive;
};

vec3 light_shade(Surface s, vec3 n, vec3 v, vec3 lDir, vec3 lColor) {
    float ndl = max(dot(n, lDir), 0.0);
    vec3  h   = normalize(lDir + v);
    float ndh = max(dot(n, h), 0.0);

    float gloss   = mix(8.0, 96.0, 1.0 - s.roughness);
    float specMag = pow(ndh, gloss) * mix(0.08, 1.0, s.metallic);

    vec3 diffuse  = s.albedo * (1.0 - s.metallic) * ndl;
    vec3 specular = mix(vec3(0.04), s.albedo, s.metallic) * specMag;

    // Rim light to make silhouettes pop against the dark sky.
    float rim = pow(1.0 - max(dot(n, v), 0.0), 3.0);
    vec3  rimC = mix(vec3(0.2, 0.35, 0.6), s.albedo, 0.3) * rim * 0.6;

    return (diffuse + specular) * lColor + rimC + s.emissive;
}

#endif
