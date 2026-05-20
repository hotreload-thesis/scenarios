// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#ifndef COMMON_CAMERA_GLSL_
#define COMMON_CAMERA_GLSL_

// Shared by all 4 planets. Editing this rebuilds 4/4 PSOs.
// Orbital camera around the origin.

void cam_orbit(vec2 ndc, float t, out vec3 ro, out vec3 rd) {
    float r = 4.5;
    ro = vec3(r * cos(t), 1.2 * sin(0.5 * t), r * sin(t));
    vec3 fwd = normalize(-ro);
    vec3 up  = vec3(0.0, 1.0, 0.0);
    vec3 right = normalize(cross(fwd, up));
    up = cross(right, fwd);
    rd = normalize(fwd + ndc.x * right + ndc.y * up * 0.75);
}

#endif
