// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// shapes/crystals.glsl — floating octahedron crystals

float mapCrystals(vec3 p, float t) {
    float dMin = FAR;
    for (int i = 0; i < 5; i++) {
        float fi = float(i);
        float angle = fi * PI * 0.4 + t * 0.3;
        float r = 3.2 + 0.3 * sin(t * 0.4 + fi);
        vec3 cp = p - vec3(cos(angle) * r, sin(t * 0.5 + fi) * 0.5, sin(angle) * r);
        cp.xz *= rot2(t + fi);
        dMin = min(dMin, sdOctahedron(cp, 0.35));
    }
    return dMin;
}

vec3 crystalsAlbedo(vec3 p, float t) {
    vec2 v = voronoi2(p.xy * 5.0);
    return vec3(0.5, 0.8, 1.0) * (0.5 + 0.5 * v.y);
}
