// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef PLANET2_SDF_GLSL_
#define PLANET2_SDF_GLSL_

// Private to planet_2 only. Editing this rebuilds 1/4 PSOs.
// "Twisted blob" — twisted ellipsoid with pinch.

float p2_sdf(vec3 p, float t) {
    float c = cos(t * 0.45), s = sin(t * 0.45);
    p.xz = mat2(c, -s, s, c) * p.xz;

    // twist around Y
    float k = 1.4;
    float ct = cos(k * p.y), st = sin(k * p.y);
    vec3 q = vec3(ct * p.x - st * p.z, p.y, st * p.x + ct * p.z);

    // pinched ellipsoid
    vec3 r = vec3(1.05, 1.35, 1.05);
    float pinch = 0.85 + 0.15 * cos(2.0 * p.y);
    return length(q / (r * pinch)) - 1.0;
}

#endif
