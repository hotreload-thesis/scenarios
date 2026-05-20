#version 450
// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

#extension GL_GOOGLE_include_directive : require

layout(location = 0) in vec2 fragUV;
layout(location = 0) out vec4 outColor;

layout(push_constant) uniform PushConstants {
    float time;
} pc;

// ============================================================
//  Includes
// ============================================================

#include "common.glsl"
#include "sdf.glsl"
#include "shapes/ground.glsl"
#include "shapes/sphere.glsl"
#include "shapes/torus.glsl"
#include "shapes/crystals.glsl"
#include "shapes/blobs.glsl"
#include "shapes/twisted_box.glsl"
#include "lighting.glsl"
#include "shapes/ground_2.glsl"

// ============================================================
//  Scene
// ============================================================

const int MAX_STEPS = 80;

int gMatId;

float map(vec3 p) {
    float t = pc.time;

    float dMin = mapGround(p);
    gMatId = 1;

    float d;

    d = mapMainSphere(p, t);
    if (d < dMin) { dMin = d; gMatId = 2; }

    d = mapTorus(p, t);
    if (d < dMin) { dMin = d; gMatId = 3; }

    d = mapCrystals(p, t);
    if (d < dMin) { dMin = d; gMatId = 4; }

    d = mapBlobs(p, t);
    if (d < dMin) { dMin = d; gMatId = 5; }

    d = mapTwistedBox(p, t);
    if (d < dMin) { dMin = d; gMatId = 6; }

    return dMin;
}

// ============================================================
//  Material dispatch
// ============================================================

vec3 getAlbedo(int id, vec3 p, float t) {
    if (id == 1) return groundAlbedo(p, t);
    if (id == 2) return sphereAlbedo(p, t);
    if (id == 3) return torusAlbedo(p, t);
    if (id == 4) return crystalsAlbedo(p, t);
    if (id == 5) return blobsAlbedo(p, t);
    if (id == 6) return twistedBoxAlbedo(p, t);
    return vec3(0.5);
}

float getEmissive(int id) {
    if (id == 4) return 0.2;
    if (id == 5) return 0.3;
    return 0.0;
}

// ============================================================
//  Main
// ============================================================

void main() {
    float t = pc.time;

    // Camera
    float camAngle = t * 0.15;
    vec3 ro = vec3(cos(camAngle) * 7.0, 2.5 + sin(t * 0.2), sin(camAngle) * 7.0);
    vec3 target = vec3(0.0);

    vec3 fwd = normalize(target - ro);
    vec3 right = normalize(cross(fwd, vec3(0, 1, 0)));
    vec3 up = cross(right, fwd);

    vec2 uv = fragUV * 2.0 - 1.0;
    uv.x *= 800.0 / 600.0;
    vec3 rd = normalize(fwd + right * uv.x + up * uv.y);

    // Raymarch
    float td = 0.0;
    int matId = 0;
    for (int i = 0; i < MAX_STEPS; i++) {
        vec3 p = ro + rd * td;
        float d = map(p);
        matId = gMatId;
        if (d < EPS) break;
        td += d;
        if (td > FAR) { matId = 0; break; }
    }

    vec3 col;
    if (matId == 0) {
        float sky = 0.5 + 0.5 * rd.y;
        col = mix(vec3(0.15, 0.1, 0.2), vec3(0.3, 0.5, 0.9), sky);
        vec3 sunDir = normalize(vec3(sin(t * 0.2), 0.3, cos(t * 0.2)));
        col += vec3(1.0, 0.7, 0.3) * pow(max(dot(rd, sunDir), 0.0), 64.0);
    } else {
        vec3 p = ro + rd * td;
        vec3 n = calcNormal(p);
        vec3 albedo = getAlbedo(matId, p, t);
        float emissive = getEmissive(matId);
        col = shade(p, n, rd, albedo, emissive, t);

        float fog = 1.0 - exp(-td * 0.05);
        col = mix(col, vec3(0.15, 0.1, 0.2), fog);
    }

    // Tone map + gamma
    col = col / (col + 1.0);
    col = pow(col, vec3(1.0 / 2.2));

    outColor = vec4(col, 1.0);
}
