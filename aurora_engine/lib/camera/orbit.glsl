// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Orbit camera: angle -> (ray origin, ray direction) for a screen point.

#ifndef CAMERA_ORBIT_GLSL_
#define CAMERA_ORBIT_GLSL_

#include "lens_model.glsl"

void cam_orbit(vec2 ndc, float angle, out vec3 ro, out vec3 rd) {
    float radius = 4.0, height = 1.4;
    ro = vec3(sin(angle) * radius, height, cos(angle) * radius);
    vec3 target = vec3(0.0, 0.0, 0.0);
    vec3 fwd    = core_safe_normalize(target - ro);
    vec3 right  = core_safe_normalize(cross(fwd, vec3(0.0, 1.0, 0.0)));
    vec3 up     = cross(right, fwd);
    rd = cam_pinhole_ray(ndc, fwd, right, up, 0.8);
}

#endif // CAMERA_ORBIT_GLSL_
