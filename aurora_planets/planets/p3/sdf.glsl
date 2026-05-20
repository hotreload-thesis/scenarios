// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET3_SDF_GLSL_
#define PLANET3_SDF_GLSL_

// Private to planet_3 only. Editing this rebuilds 1/4 PSOs.
// "Crystal cluster" — three smin'd spheres of different radii orbiting.

float p3_smin(float a, float b, float k) {
    float h = clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);
    return mix(b, a, h) - k * h * (1.0 - h);
}

float p3_sdf(vec3 p, float t) {
    float c = cos(t * 0.55), s = sin(t * 0.55);
    p.xz = mat2(c, -s, s, c) * p.xz;

    vec3 c0 = vec3( 0.55 * cos(t * 0.8),  0.0,  0.55 * sin(t * 0.8));
    vec3 c1 = vec3(-0.55 * cos(t * 0.8),  0.4, -0.55 * sin(t * 0.8));
    vec3 c2 = vec3( 0.0,                 -0.45, 0.0);

    float s0 = length(p - c0) - 0.75;
    float s1 = length(p - c1) - 0.55;
    float s2 = length(p - c2) - 0.65;
    return p3_smin(p3_smin(s0, s1, 0.30), s2, 0.30);
}

#endif
