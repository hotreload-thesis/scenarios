// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET1_SDF_GLSL_
#define PLANET1_SDF_GLSL_

// Private to planet_1 only. Editing this rebuilds 1/4 PSOs.
// "Ringed planet" — small sphere smoothly fused with an inclined torus ring.

float p1_torus(vec3 p, vec2 r) {
    vec2 q = vec2(length(p.xz) - r.x, p.y);
    return length(q) - r.y;
}

float p1_smin(float a, float b, float k) {
    float h = clamp(0.5 + 0.5 * (b - a) / k, 0.0, 1.0);
    return mix(b, a, h) - k * h * (1.0 - h);
}

float p1_sdf(vec3 p, float t) {
    float c = cos(t * 0.35), s = sin(t * 0.35);
    p.xz = mat2(c, -s, s, c) * p.xz;
    // tilt the ring plane
    float ct = cos(0.32), st = sin(0.32);
    vec3 q = vec3(p.x, ct * p.y - st * p.z, st * p.y + ct * p.z);

    float sphere = length(p) - 0.95;
    float ring   = p1_torus(q, vec2(1.55, 0.05));
    return p1_smin(sphere, ring, 0.08);
}

#endif
