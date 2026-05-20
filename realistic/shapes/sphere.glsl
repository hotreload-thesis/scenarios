// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// shapes/sphere.glsl — central animated sphere

float mapMainSphere(vec3 p, float t) {
    vec3 sp = p - vec3(0.1, sin(t * 0.8) * 0.4, 0.0);
    return sdSphere(sp, 1.0)
           + 0.04 * sin(sp.x * 10.0 + t) * sin(sp.y * 10.0) * sin(sp.z * 10.0 + t * 0.5);
}

vec3 sphereAlbedo(vec3 p, float t) {
    float n = fbm5(p * 3.0 + t * 0.3);
    return mix(vec3(0.1, 0.3, 0.9), vec3(0.9, 0.2, 0.1), n);
}
