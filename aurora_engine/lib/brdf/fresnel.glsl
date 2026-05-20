// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// Fresnel terms.

#ifndef BRDF_FRESNEL_GLSL_
#define BRDF_FRESNEL_GLSL_

#include "../core/constants.glsl"
#include "../core/math.glsl"

vec3  brdf_f_schlick(vec3 f0, float vh)       { return f0 + (1.0 - f0) * core_pow5(1.0 - core_saturate(vh)); }
vec3  brdf_f_schlick_rough(vec3 f0, float nv, float r) { return f0 + (max(vec3(1.0 - r), f0) - f0) * core_pow5(1.0 - core_saturate(nv)); }
float brdf_f_schlick90(float f0, float f90, float vh) { return f0 + (f90 - f0) * core_pow5(1.0 - core_saturate(vh)); }
float brdf_ior_to_f0(float ior) { float r = (ior - 1.0) / (ior + 1.0); return r * r; }

#endif // BRDF_FRESNEL_GLSL_
