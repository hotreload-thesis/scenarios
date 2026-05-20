// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// The scene SDF + sphere tracer + normal / AO / soft shadow.

#ifndef SDF_RAYMARCH_GLSL_
#define SDF_RAYMARCH_GLSL_

#include "ops.glsl"
#include "repetition.glsl"
#include "deform.glsl"
#include "fractals.glsl"
#include "../core/coordinate.glsl"

float sdf_scene(vec3 p) {
    // a twisted, noise-displaced blob fused with a torus + a tiny fractal core
    vec3  q  = sdf_twist(p, 0.6);
    float a  = sdf_displace(sdf_sphere(q, 1.0), p, 0.06, 2.5);
    float b  = sdf_torus(sdf_bend(p, 0.15), vec2(1.6, 0.18));
    float c  = sdf_mandelbulb(p * 1.3, 8.0) / 1.3;
    return sdf_smin(sdf_smin(a, b, 0.25), c, 0.1);
}
vec3 sdf_normal(vec3 p) {
    const vec2 e = vec2(1.0, -1.0) * 5.0e-3;
    return core_safe_normalize(
        e.xyy * sdf_scene(p + e.xyy) + e.yyx * sdf_scene(p + e.yyx) +
        e.yxy * sdf_scene(p + e.yxy) + e.xxx * sdf_scene(p + e.xxx));
}
float sdf_ao(vec3 p, vec3 n) {
    float occ = 0.0, sca = 1.0;
    for (int i = 0; i < 5; ++i) {
        float h = 0.01 + 0.12 * float(i) / 4.0;
        occ += (h - sdf_scene(p + n * h)) * sca;
        sca *= 0.95;
    }
    return clamp(1.0 - 3.0 * occ, 0.0, 1.0);
}
float sdf_soft_shadow(vec3 ro, vec3 rd, float kSoft) {
    float res = 1.0, t = 0.02;
    for (int i = 0; i < 24; ++i) {
        float h = sdf_scene(ro + rd * t);
        res = min(res, kSoft * h / max(t, CORE_EPS));
        t  += clamp(h, 0.02, 0.3);
        if (res < 0.005 || t > 8.0) break;
    }
    return clamp(res, 0.0, 1.0);
}
bool sdf_raymarch(vec3 ro, vec3 rd, out float tHit, out vec3 pHit) {
    float t = 0.0;
    for (int i = 0; i < 96; ++i) {
        vec3  p = ro + rd * t;
        float d = sdf_scene(p);
        if (d < 1.0e-3) { tHit = t; pHit = p; return true; }
        t += d;
        if (t > 32.0) break;
    }
    tHit = t; pHit = ro + rd * t;
    return false;
}

#endif // SDF_RAYMARCH_GLSL_
