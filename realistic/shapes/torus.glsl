// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// shapes/torus.glsl — double orbiting torus

float mapTorus(vec3 p, float t) {
    vec3 tp = p - vec3(0, 0.2, 0);
    tp.xz *= rot2(t * 0.6);
    tp.xy *= rot2(t * 0.3);
    float d1 = sdTorus(tp, vec2(2.0, 0.12));

    vec3 tp2 = p - vec3(0, 0.2, 0);
    tp2.xz *= rot2(t * 0.6 + PI * 0.5);
    tp2.yz *= rot2(t * 0.4);
    float d2 = sdTorus(tp2, vec2(2.2, 0.1));

    return min(d1, d2);
}

vec3 torusAlbedo(vec3 p, float t) {
    float s = sin(atan(p.x, p.z) * 15.0 + t * 4.0) * 0.5 + 0.5;
    return mix(vec3(0.8, 0.7, 0.1), vec3(0.95, 0.95, 1.0), s);
}
