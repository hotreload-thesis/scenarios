// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Signed-distance primitives (IQ).

#ifndef SDF_PRIMITIVES_GLSL_
#define SDF_PRIMITIVES_GLSL_

#include "../core/math.glsl"

float sdf_sphere(vec3 p, float r)      { return length(p) - r; }
float sdf_box(vec3 p, vec3 b)          { vec3 q = abs(p) - b; return length(max(q, 0.0)) + min(core_max3(q), 0.0); }
float sdf_round_box(vec3 p, vec3 b, float r) { return sdf_box(p, b) - r; }
float sdf_torus(vec3 p, vec2 t)        { vec2 q = vec2(length(p.xz) - t.x, p.y); return length(q) - t.y; }
float sdf_capsule(vec3 p, vec3 a, vec3 b, float r) {
    vec3 pa = p - a, ba = b - a;
    float h = clamp(dot(pa, ba) / max(dot(ba, ba), CORE_EPS), 0.0, 1.0);
    return length(pa - ba * h) - r;
}
float sdf_plane(vec3 p, vec3 n, float h) { return dot(p, core_safe_normalize(n)) + h; }
float sdf_octahedron(vec3 p, float s)  { p = abs(p); return (p.x + p.y + p.z - s) * 0.57735027; }

#endif // SDF_PRIMITIVES_GLSL_
