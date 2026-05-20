// SPDX-License-Identifier: MIT
// Copyright (c) 2026 mlesayan <qwert11223381@gmail.com>
//
// Licensed under the MIT License. You are free to use, copy, modify, and
// distribute this file. See the LICENSE file at the repository root.

// SDF deformers: noise displacement, twist, bend.

#ifndef SDF_DEFORM_GLSL_
#define SDF_DEFORM_GLSL_

#include "../noise/fbm.glsl"
#include "../core/quaternion.glsl"

float sdf_displace(float d, vec3 p, float amt, float freq) { return d + amt * nz_fbm3(p * freq, 4); }
vec3  sdf_twist(vec3 p, float k)   { float a = k * p.y; return core_quat_rotate(core_quat_axis_angle(vec3(0,1,0), a), p); }
vec3  sdf_bend(vec3 p, float k)    { float a = k * p.x; mat2 m = mat2(cos(a), -sin(a), sin(a), cos(a)); return vec3(m * p.xy, p.z); }

#endif // SDF_DEFORM_GLSL_
