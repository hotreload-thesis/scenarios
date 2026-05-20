// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// shapes/blobs.glsl — metaball cluster

float mapBlobs(vec3 p, float t) {
    float d = FAR;
    for (int i = 0; i < 5; i++) {
        float fi = float(i);
        vec3 bp = vec3(
            sin(t * 0.5 + fi * 1.3) * 1.5,
            cos(t * 0.7 + fi * 0.9) * 0.8 + 1.2,
            cos(t * 0.4 + fi * 1.6) * 1.5
        );
        d = opSmoothUnion(d, sdSphere(p - bp, 0.28), 0.4);
    }
    return d;
}

vec3 blobsAlbedo(vec3 p, float t) {
    float pulse = sin(t * 3.0 + length(p) * 2.0) * 0.5 + 0.5;
    return mix(vec3(0.1, 0.6, 0.9), vec3(0.9, 0.1, 0.5), pulse);
}
