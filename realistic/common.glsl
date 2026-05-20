// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// ============================================================
//  common.glsl — constants, noise, utilities
// ============================================================

const float PI  = 3.14159265359;
const float TAU = 6.28318530718;
const float EPS = 0.002;
const float FAR = 30.0;

// --- Hash functions ---

float hash11(float p) {
    p = fract(p * 0.1031);
    p *= p + 33.33;
    p *= p + p;
    return fract(p);
}

float hash21(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

vec2 hash22(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xx + p3.yz) * p3.zy);
}

vec3 hash31(float p) {
    vec3 p3 = fract(vec3(p) * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.xxy + p3.yzz) * p3.zyx);
}

vec3 hash33(vec3 p3) {
    p3 = fract(p3 * vec3(0.1031, 0.1030, 0.0973));
    p3 += dot(p3, p3.yxz + 33.33);
    return fract((p3.xxy + p3.yxx) * p3.zyx);
}

// --- Value noise 3D ---

float vnoise(vec3 p) {
    vec3 i = floor(p);
    vec3 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    vec2 uv = i.xy + i.z * 137.0;
    float a = hash21(uv);
    float b = hash21(uv + vec2(1, 0));
    float c = hash21(uv + vec2(0, 1));
    float d = hash21(uv + vec2(1, 1));
    vec2 uv2 = uv + 137.0;
    float e = hash21(uv2);
    float g = hash21(uv2 + vec2(1, 0));
    float h = hash21(uv2 + vec2(0, 1));
    float k = hash21(uv2 + vec2(1, 1));

    return mix(mix(mix(a, b, f.x), mix(c, d, f.x), f.y),
               mix(mix(e, g, f.x), mix(h, k, f.x), f.y), f.z);
}

// --- Simplex-like gradient noise 3D ---

float gnoise(vec3 p) {
    vec3 i = floor(p);
    vec3 f = fract(p);
    vec3 u = f * f * (3.0 - 2.0 * f);

    return mix(mix(mix(dot(hash33(i + vec3(0,0,0)) - 0.5, f - vec3(0,0,0)),
                       dot(hash33(i + vec3(1,0,0)) - 0.5, f - vec3(1,0,0)), u.x),
                   mix(dot(hash33(i + vec3(0,1,0)) - 0.5, f - vec3(0,1,0)),
                       dot(hash33(i + vec3(1,1,0)) - 0.5, f - vec3(1,1,0)), u.x), u.y),
               mix(mix(dot(hash33(i + vec3(0,0,1)) - 0.5, f - vec3(0,0,1)),
                       dot(hash33(i + vec3(1,0,1)) - 0.5, f - vec3(1,0,1)), u.x),
                   mix(dot(hash33(i + vec3(0,1,1)) - 0.5, f - vec3(0,1,1)),
                       dot(hash33(i + vec3(1,1,1)) - 0.5, f - vec3(1,1,1)), u.x), u.y), u.z);
}

// --- FBM variants ---

float fbm4(vec3 p) {
    float v = 0.0, a = 0.5;
    mat2 m = mat2(0.8, 0.6, -0.6, 0.8);
    for (int i = 0; i < 4; i++) {
        v += a * vnoise(p); p = p * 2.1 + 0.3; p.xz *= m; a *= 0.5;
    }
    return v;
}

float fbm5(vec3 p) {
    float v = 0.0, a = 0.5;
    mat2 m = mat2(0.8, 0.6, -0.6, 0.8);
    for (int i = 0; i < 5; i++) {
        v += a * vnoise(p); p = p * 2.1 + 0.3; p.xz *= m; a *= 0.5;
    }
    return v;
}

float fbm6(vec3 p) {
    float v = 0.0, a = 0.5;
    mat2 m = mat2(0.8, 0.6, -0.6, 0.8);
    for (int i = 0; i < 6; i++) {
        v += a * vnoise(p); p = p * 2.1 + 0.3; p.xz *= m; a *= 0.5;
    }
    return v;
}

float gfbm4(vec3 p) {
    float v = 0.0, a = 0.5;
    mat2 m = mat2(0.8, 0.6, -0.6, 0.8);
    for (int i = 0; i < 4; i++) {
        v += a * gnoise(p); p = p * 2.0 + 0.5; p.xz *= m; a *= 0.5;
    }
    return v;
}

float gfbm6(vec3 p) {
    float v = 0.0, a = 0.5;
    mat2 m = mat2(0.8, 0.6, -0.6, 0.8);
    for (int i = 0; i < 6; i++) {
        v += a * gnoise(p); p = p * 2.0 + 0.5; p.xz *= m; a *= 0.5;
    }
    return v;
}

// --- Turbulence ---

float turbulence4(vec3 p) {
    float v = 0.0, a = 0.5;
    for (int i = 0; i < 4; i++) {
        v += a * abs(vnoise(p) * 2.0 - 1.0); p *= 2.1; a *= 0.5;
    }
    return v;
}

float turbulence6(vec3 p) {
    float v = 0.0, a = 0.5;
    for (int i = 0; i < 6; i++) {
        v += a * abs(vnoise(p) * 2.0 - 1.0); p *= 2.1; a *= 0.5;
    }
    return v;
}

// --- Voronoi ---

vec2 voronoi2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    float d1 = 10.0, d2 = 10.0;
    for (int x = -1; x <= 1; x++)
    for (int y = -1; y <= 1; y++) {
        vec2 b = vec2(float(x), float(y));
        vec2 r = b - f + hash22(i + b);
        float d = dot(r, r);
        if (d < d1) { d2 = d1; d1 = d; }
        else if (d < d2) { d2 = d; }
    }
    return vec2(sqrt(d1), sqrt(d2));
}

vec2 voronoi3(vec3 p) {
    vec3 i = floor(p);
    vec3 f = fract(p);
    float d1 = 10.0, d2 = 10.0;
    for (int x = -1; x <= 1; x++)
    for (int y = -1; y <= 1; y++)
    for (int z = -1; z <= 1; z++) {
        vec3 b = vec3(float(x), float(y), float(z));
        vec3 r = b - f + hash33(i + b);
        float d = dot(r, r);
        if (d < d1) { d2 = d1; d1 = d; }
        else if (d < d2) { d2 = d; }
    }
    return vec2(sqrt(d1), sqrt(d2));
}

// --- Rotation ---

mat2 rot2(float a) {
    float s = sin(a), c = cos(a);
    return mat2(c, -s, s, c);
}
