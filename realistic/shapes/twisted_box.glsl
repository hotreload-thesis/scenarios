// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// shapes/twisted_box.glsl — twisted box tower

float mapTwistedBox(vec3 p, float t) {
    vec3 bp = p - vec3(-3.5, 0.0, 0.0);
    float c = cos(0.5 * bp.y + t * 0.4);
    float s = sin(0.5 * bp.y + t * 0.4);
    bp.xz *= mat2(c, -s, s, c);
    return sdBox(bp, vec3(0.5, 2.0, 0.5)) - 0.05;
}

vec3 twistedBoxAlbedo(vec3 p, float t) {
    return mix(vec3(0.2, 0.8, 0.3), vec3(0.8, 0.2, 0.6), fbm5(p * 2.0));
}
