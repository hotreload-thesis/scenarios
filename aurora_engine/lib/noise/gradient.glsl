// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Random gradient vectors for gradient noise.

#ifndef NOISE_GRADIENT_GLSL_
#define NOISE_GRADIENT_GLSL_

#include "hash.glsl"

vec2 nz_grad2(vec2 i) { return normalize(nz_hash22(i) * 2.0 - 1.0); }
vec3 nz_grad3(vec3 i) { return normalize(nz_hash33(i) * 2.0 - 1.0); }

#endif // NOISE_GRADIENT_GLSL_
