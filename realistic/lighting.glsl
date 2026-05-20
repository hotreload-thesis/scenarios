// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// ============================================================
//  lighting.glsl — shadows, AO, shading
// ============================================================

// Forward declaration — implemented in main
float map(vec3 p);

// --- Normal (tetrahedron, 4 samples) ---

vec3 calcNormal(vec3 p) {
    const vec2 e = vec2(0.002, -0.002);
    return normalize(
        e.xyy * map(p + e.xyy) +
        e.yyx * map(p + e.yyx) +
        e.yxy * map(p + e.yxy) +
        e.xxx * map(p + e.xxx)
    );
}

// --- Soft shadow (24 steps, adaptive) ---

float softShadow(vec3 ro, vec3 rd, float maxT) {
    float res = 1.0;
    float td = 0.05;
    for (int i = 0; i < 24; i++) {
        float h = map(ro + rd * td);
        if (h < 0.001) return 0.0;
        res = min(res, 8.0 * h / td);
        td += clamp(h, 0.02, 0.5);
        if (td > maxT) break;
    }
    return clamp(res, 0.0, 1.0);
}

// --- Ambient Occlusion ---

float calcAO(vec3 p, vec3 n) {
    float occ = 0.0, sca = 1.0;
    for (int i = 1; i <= 4; i++) {
        float h = 0.12 * float(i);
        float d = map(p + n * h);
        occ += (h - d) * sca;
        sca *= 0.75;
    }
    return clamp(1.0 - 2.0 * occ, 0.0, 1.0);
}

// --- Fresnel (Schlick approximation) ---

float fresnelSchlick(float cosTheta, float f0) {
    return f0 + (1.0 - f0) * pow(1.0 - cosTheta, 5.0);
}

// --- GGX distribution ---

float distributionGGX(vec3 N, vec3 H, float roughness) {
    float a  = roughness * roughness;
    float a2 = a * a;
    float NdotH = max(dot(N, H), 0.0);
    float denom = NdotH * NdotH * (a2 - 1.0) + 1.0;
    return a2 / (PI * denom * denom + 1e-7);
}

// --- Smith geometry ---

float geometrySmith(float NdotV, float NdotL, float roughness) {
    float r = roughness + 1.0;
    float k = (r * r) / 8.0;
    float g1 = NdotV / (NdotV * (1.0 - k) + k);
    float g2 = NdotL / (NdotL * (1.0 - k) + k);
    return g1 * g2;
}

// --- Full shading ---

vec3 shade(vec3 p, vec3 n, vec3 rd, vec3 albedo, float emissive, float t) {
    // Key light (orbiting)
    vec3 l1pos = vec3(4.0 * sin(t * 0.4), 5.0, 4.0 * cos(t * 0.4));
    vec3 l1dir = normalize(l1pos - p);
    vec3 l2dir = normalize(vec3(-3.0, 3.0, -3.0) - p);

    float diff1 = max(dot(n, l1dir), 0.0);
    float diff2 = max(dot(n, l2dir), 0.0);

    float sh1 = softShadow(p + n * 0.02, l1dir, 8.0);

    vec3 V = -rd;
    vec3 h1 = normalize(l1dir + V);
    vec3 h2 = normalize(l2dir + V);

    float NdotV = max(dot(n, V), 0.0);
    float spec1 = distributionGGX(n, h1, 0.3) * geometrySmith(NdotV, diff1, 0.3);
    float spec2 = pow(max(dot(n, h2), 0.0), 32.0);

    float fres = fresnelSchlick(NdotV, 0.04);

    float occ = calcAO(p, n);

    vec3 col = vec3(0.03) * albedo * occ;
    col += albedo * diff1 * sh1 * vec3(1.0, 0.95, 0.9) * 1.5;
    col += albedo * diff2 * vec3(0.4, 0.5, 0.8) * 0.6;
    col += mix(vec3(0.4), albedo, fres) * spec1 * sh1 * 0.5;
    col += vec3(0.15, 0.2, 0.35) * spec2 * 0.3;
    col += albedo * emissive;

    return col;
}
